cask "cashpilotclub" do
  version "2.3.0"
  sha256 "f68233b79f7a51c6fa8a1262cda24aa39f3992e54b929487a634f4c34eb491dd"

  url "https://github.com/GeiserX/CashPilot-Desktop/releases/download/v#{version}/CashPilot-Desktop-darwin-arm64.zip"
  name "CashPilotClub Desktop"
  desc "Deploy and monitor bandwidth-sharing and DePIN earning apps"
  homepage "https://cashpilot.club/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "cashpilot-desktop.app"

  uninstall launchctl: "cloud.cashpilot.desktop.helper",
            delete:    "~/Library/LaunchAgents/cloud.cashpilot.desktop.helper.plist"

  zap trash: [
    "~/Library/Application Support/com.cashpilot.desktop",
    "~/Library/Preferences/com.wails.cashpilot-desktop.plist",
    "~/Library/WebKit/com.wails.cashpilot-desktop",
  ]
end
