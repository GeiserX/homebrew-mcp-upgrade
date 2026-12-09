<h1 align="center">GeiserX Homebrew tap</h1>

Homebrew casks for GeiserX apps. Today it holds one: CashPilotClub Desktop (formerly CashPilot Desktop).

## Install

```sh
brew install --cask geiserx/tap/cashpilotclub
```

This taps `geiserx/tap` and installs `cashpilot-desktop.app` into `/Applications`. The app is signed with a Developer ID and notarized by Apple.

| Cask | App | Macs | Source |
|---|---|---|---|
| `cashpilotclub` | CashPilotClub Desktop | Apple silicon (Intel arrives with the next Desktop release) | [GeiserX/CashPilot-Desktop](https://github.com/GeiserX/CashPilot-Desktop) |

CashPilotClub Desktop needs Docker Desktop or Podman. See [cashpilot.club](https://cashpilot.club/).

## Update and remove

```sh
brew upgrade --cask cashpilotclub
brew uninstall --cask cashpilotclub        # keeps your data
brew uninstall --cask --zap cashpilotclub  # also removes the app's data and settings
```

## Why a tap

The official homebrew/cask repository accepts a self-submitted app only above a notability bar (90 forks, 90 watchers or 225 stars). This tap needs no bar.

## History

Until 2026 this repository was the tap for mcp-upgrade, which is archived. That tap never held a formula.

## License

[GPL-3.0-or-later](LICENSE)
