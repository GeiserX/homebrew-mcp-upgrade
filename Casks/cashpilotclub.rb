cask "cashpilotclub" do
  version "2.3.0"
  sha256 "f68233b79f7a51c6fa8a1262cda24aa39f3992e54b929487a634f4c34eb491dd"

  url "https://github.com/GeiserX/CashPilot-Desktop/releases/download/v#{version}/CashPilot-Desktop-darwin-arm64.zip"
  name "CashPilotClub"
  name "CashPilot Desktop"
  desc "Deploy and monitor bandwidth-sharing and DePIN earning apps"
  homepage "https://cashpilot.club/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "cashpilot-desktop.app"

  zap launchctl: "cloud.cashpilot.desktop.helper",
      trash:     [
        "~/.tart/vms/CashPilot-VM",
        "~/Library/Application Support/com.cashpilot.desktop",
        "~/Library/Caches/CashPilot",
        "~/Library/Caches/com.wails.cashpilot-desktop",
        "~/Library/HTTPStorages/com.wails.cashpilot-desktop",
        "~/Library/Preferences/com.wails.cashpilot-desktop.plist",
        "~/Library/Saved Application State/com.wails.cashpilot-desktop.savedState",
        "~/Library/WebKit/com.wails.cashpilot-desktop",
      ]

  caveats <<~EOS
    If you turned on the background helper, turn it off in Settings before you
    uninstall, or uninstall with --zap.

    If you set up the Secure VM from the app's Security page, remove it there
    before you uninstall. Its system files in /Library stay until you do.
  EOS
end
