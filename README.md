<h1 align="center">GeiserX Homebrew tap</h1>

Homebrew casks for GeiserX apps. Today it holds one: CashPilotClub Desktop (formerly CashPilot Desktop).

## Install

```sh
brew tap geiserx/mcp-upgrade
brew trust --cask geiserx/mcp-upgrade/cashpilotclub
brew install --cask geiserx/mcp-upgrade/cashpilotclub
```

Homebrew does not load a cask from a third-party tap until you trust it, and `--cask` limits the trust to this one app. The last command installs `cashpilot-desktop.app` into `/Applications`. The app is signed with a Developer ID and notarized by Apple.

| Cask | App | Macs | Source |
|---|---|---|---|
| `cashpilotclub` | CashPilotClub Desktop | Apple silicon and Intel | [GeiserX/CashPilot](https://github.com/GeiserX/CashPilot) |

CashPilotClub Desktop runs earners in Docker or Podman, so one of them must be installed; the app's setup wizard helps if neither is. See [cashpilot.club](https://cashpilot.club/).

## Update and remove

Quit the app before you update it. A window that stays open keeps running the old version.

```sh
brew update
brew trust --cask geiserx/mcp-upgrade/cashpilotclub
brew upgrade --cask cashpilotclub
```

You need the trust line once if you installed the app as `geiserx/tap/cashpilotclub`, or before Homebrew asked for trust. Without it, `brew upgrade` alone skips the app and shows no message.

To remove the app, use one of these commands:

```sh
brew uninstall --cask cashpilotclub        # keeps your data
brew uninstall --cask --zap cashpilotclub  # also removes the app's data folder and settings
```

Before a plain uninstall, turn off **Earning in the background** at the end of the app's Settings. Otherwise the background helper keeps running without the app, and its launchd entry stays behind. `--zap` stops the helper and removes the entry. An uninstall also removes the trust, so you need the trust line again when you reinstall.

Zap moves the app's data to the Trash, where it stays until you empty the Trash. Zap does not remove the logins and keys the app keeps in your keychain, or the containers and volumes it started in Docker or Podman. It also leaves the Secure VM's system files in `/Library`. If you set up the Secure VM, remove it on the app's Security page before you uninstall.

## Why a tap

The official homebrew/cask repository normally asks a self-submitted app to reach a notability bar first (at least 90 forks, 90 watchers or 225 stars). A tap has no such bar.

## History

From April 2026 this repository was the tap for [mcp-upgrade](https://github.com/GeiserX/mcp-upgrade), which is now archived. That tap never held a formula. The last mcp-upgrade binaries, v0.1.2, are on its [releases page](https://github.com/GeiserX/mcp-upgrade/releases).

## Useful tools & discounts

If you are setting up macOS tools or self-hosted apps alongside this tap, these tools and discounts pair well with it:

- **[Raycast](https://raycast.com/?via=sergio-fernandez)** — a fast macOS launcher and workflow tool for developers.
- **[Railway](https://railway.com?referralCode=QfZlHJ)** — deploy Docker containers and web services without managing a server; **$20 credit** when you upgrade to a paid plan.
- **[CashPilot](https://github.com/GeiserX/CashPilot)** — another project by the same author: a self-hosted dashboard that puts idle homelab hardware to work.
- More tools and discounts across GeiserX projects: **[geiserx.github.io/referrals](https://geiserx.github.io/referrals/)**.

<sub>Some links above may be affiliate links — if you use them, the author may earn a small commission at no extra cost to you, which helps keep this project maintained. Direct support: [GitHub Sponsors](https://github.com/sponsors/geiserx) · [Buy Me a Coffee](https://www.buymeacoffee.com/geiser).</sub>

## License

[GPL-3.0-or-later](LICENSE)
