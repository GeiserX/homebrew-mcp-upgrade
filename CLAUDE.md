# CLAUDE.md — homebrew-tap

Homebrew tap for GeiserX apps (`brew tap geiserx/tap`).

- `Casks/cashpilotclub.rb`: CashPilotClub Desktop from GeiserX/CashPilot-Desktop releases. The token is `cashpilotclub`, not `cashpilot-desktop`: `brew audit --strict` refuses a token that ends in "desktop". The app bundle name `cashpilot-desktop.app`, the bundle ids and the helper label `cloud.cashpilot.desktop.helper` are kept on purpose: changing them breaks installs.
- The cask's version and sha256 come from the release's `SHA256SUMS`. `packaging/render.sh` in GeiserX/CashPilot-Desktop can write them only after it learns the `cashpilotclub` token, and only for a release that ships both Mac zips (it exits 1 without `darwin-amd64.zip`).
- CI: `.github/workflows/tests.yml` runs `brew test-bot` (style, audit `--online --strict`, install, uninstall). It passes `--skip-new` because `audit --new` checks homebrew/cask's notability bar, which does not apply to a tap.
- Before you merge a cask change, run `brew style --cask` and `brew audit --cask --online --strict` on it.
- **License:** GPL-3.0-or-later
