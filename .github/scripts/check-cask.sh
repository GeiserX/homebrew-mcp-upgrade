#!/usr/bin/env bash
# Check one cask as a user runs it: audit, install, open and uninstall it, then install it
# again and remove it with --zap. Each removal must leave nothing new on the Mac.
#
#   check-cask.sh OWNER/TAP/TOKEN
#
# It installs and deletes files in the user's folders, so it is for a disposable CI runner.
set -euo pipefail
[ "${CI:-}" = true ] || { echo "run it on a disposable CI runner only" >&2; exit 2; }
cask=${1:?pass the full name of the cask}
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT

fail() { echo "::error::$*" >&2; exit 1; }

entries() {
	local dir
	for dir in "$@"; do
		[ -e "$dir" ] || [ -L "$dir" ] || continue
		find -H "$dir" -mindepth 1 -maxdepth 1 || return
	done
}

# What a removal must take back: applications, packages and launch jobs.
# macOS starts and stops jobs of its own, and gives each open application a job that ends in a number.
system_state() {
	entries /Applications "$HOME/Applications" | sed 's/^/application: /'
	pkgutil --pkgs | sed 's/^/package: /'
	entries /Library/LaunchAgents /Library/LaunchDaemons "$HOME/Library/LaunchAgents" | sed 's/^/launch job file: /'
	{ launchctl list; sudo launchctl list; } | awk -F'\t' '$3 != "Label" && $3 !~ /^com\.apple\./ && $3 !~ /\.[0-9]+$/ { print "launch job: " $3 }'
}

# What --zap must take back too: top-level entries in the standard user Library folders.
# Scope is intentionally limited to direct children of these seven folders (no recursion
# across all of ~/Library, and omitting locations like Containers) to avoid false positives
# from macOS background churn; nested files inside pre-existing folders or files in other
# Library locations are not tracked.
user_files() {
	local folder
	for folder in "Application Support" Caches HTTPStorages Logs Preferences "Saved Application State" WebKit; do
		entries "$HOME/Library/$folder" || return
	done | awk '!/\/(com\.apple\.[^\/]*|Homebrew)$/ { print "file: " $0 }'
}

# Fail when $1 lists something that is not in the state before the install.
nothing_new() {
	local new
	new=$(comm -13 <(sort -u "$scratch/before") <(sort -u "$1"))
	[ -z "$new" ] || fail "$2 left something behind: ${new//$'\n'/, }"
	echo "$2 left nothing behind"
}

open_application() {
	local app pid
	app="/Applications/$(brew info --cask --json=v2 "$cask" | jq -er '[.casks[0].artifacts[].app // empty][0][0]')"
	codesign --verify --deep --strict "$app"
	spctl --assess --type execute --verbose=2 "$app"
	"$app/Contents/MacOS/$(plutil -extract CFBundleExecutable raw "$app/Contents/Info.plist")" &
	pid=$!
	sleep 20
	kill -0 "$pid" 2> /dev/null || fail "the application did not stay open for 20 seconds"
	kill "$pid"
	wait "$pid" || true
}

brew audit --cask --online --strict "$cask"
{ system_state; user_files; } > "$scratch/before"

brew install --cask "$cask"
open_application
brew uninstall --cask "$cask"
system_state > "$scratch/uninstalled"
nothing_new "$scratch/uninstalled" "brew uninstall"

brew install --cask "$cask"
brew uninstall --cask --zap "$cask"
{ system_state; user_files; } > "$scratch/zapped"
nothing_new "$scratch/zapped" "brew uninstall --zap"
