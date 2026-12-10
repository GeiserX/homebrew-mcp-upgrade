# CLAUDE.md — homebrew-tap

Homebrew tap for GeiserX apps (`brew tap geiserx/tap`).

- `Casks/cashpilotclub.rb`: CashPilotClub Desktop from GeiserX/CashPilot-Desktop releases. The token is `cashpilotclub`, not `cashpilot-desktop`: `brew audit --strict` refuses a token that ends in "desktop". The app bundle name `cashpilot-desktop.app`, the bundle ids and the helper label `cloud.cashpilot.desktop.helper` are kept on purpose: changing them breaks installs.
- The cask's version and sha256 come from the release's `SHA256SUMS`; update them by hand for now. `packaging/render.sh` in GeiserX/CashPilot-Desktop renders its own copy, `packaging/homebrew/cashpilot-desktop.rb` (token `cashpilot-desktop`, one sha256 per Mac chip), which must be renamed to `cashpilotclub` before you copy it here. That copy also has `uninstall launchctl:` and `delete:` for the helper: drop them, because brew runs `uninstall` on every upgrade and would remove the user's helper. Keep the helper in `zap` only, as this cask does. `render.sh` exits 1 for a release without `CashPilot-Desktop-darwin-amd64.zip`, so it cannot render v2.3.0.
- CI: `.github/workflows/tests.yml` runs `brew test-bot` (style, audit `--online`, plus `--strict` for a newly added cask only, install, uninstall). It passes `--skip-new` because `audit --new` checks homebrew/cask's notability bar, which does not apply to a tap.
- Before you merge a cask change, run `brew style --cask` and `brew audit --cask --online --strict` on it. CI does not run `--strict` on a change to an existing cask.
- **License:** GPL-3.0-or-later
