# CLAUDE.md — homebrew-tap

Homebrew tap for GeiserX apps (`brew tap geiserx/tap`).

- `Casks/cashpilotclub.rb`: CashPilotClub Desktop from GeiserX/CashPilot releases, for Apple silicon and Intel. The token is `cashpilotclub`, not `cashpilot-desktop`: `brew audit --strict` refuses a token that ends in "desktop". The app bundle name `cashpilot-desktop.app`, the bundle ids and the helper label `cloud.cashpilot.desktop.helper` are kept on purpose: changing them breaks installs.
- The Desktop publishing run in GeiserX/CashPilot fills the cask and keeps it as the artifact `desktop-homebrew-cask`. The template is `rust/packaging/desktop/manifests/homebrew/cashpilotclub.rb` there. Copy the artifact to `Casks/`, remove its first comment line ("Template."), and keep `homepage "https://cashpilot.club/"`. Check both sha256 values against the release's `CashPilot-Desktop-SHA256SUMS`.
- Keep the background helper in `zap` only. brew runs `uninstall` on every upgrade, so a stanza there would remove the user's helper.
- Keep `preflight`. It runs the new app's upgrade check, which reads the user's data and stops the upgrade when the new version lacks a feature that the user has in use. `preflight_steps` runs with a home folder of its own, so the check would find no data and let every upgrade through. Homebrew's `Cask/InstallSteps` rule asks for `preflight_steps`, and Homebrew does not allow `rubocop:disable` in a cask, so the style commands here pass `--except-cops=Cask/InstallSteps`.
- CI: `.github/workflows/tests.yml` runs style, `readall` and `audit` on the tap. For a changed cask it then runs `.github/scripts/check-cask.sh`: `audit --online --strict`, install, open, uninstall, install again and `uninstall --zap`. It fails when a removal leaves a new application, package or launch job, or when `--zap` leaves a new top-level entry in the standard user Library folders (`Application Support`, `Caches`, `HTTPStorages`, `Logs`, `Preferences`, `Saved Application State`, `WebKit`). It does not use `brew test-bot --only-casks`: test-bot forces `HOMEBREW_DEVELOPER`, where the deprecated `preflight` call is an error. A user gets a warning and the install goes on. CI leaves out `audit --new`, because that checks homebrew/cask's notability bar, which does not apply to a tap.
- Before you merge a cask change, check that cask by name, not the whole library. From the checkout, commit the change, then:
  ```sh
  brew untap geiserx/tap 2>/dev/null; brew tap geiserx/tap "$PWD"   # the tap clones this checkout's committed HEAD
  brew style --except-cops=Cask/InstallSteps --cask geiserx/tap/cashpilotclub
  brew audit --cask --online --strict geiserx/tap/cashpilotclub
  ```
- **License:** GPL-3.0-or-later
