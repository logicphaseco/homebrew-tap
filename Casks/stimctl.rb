cask "stimctl" do
  version "1.1.0"
  sha256 "4e8cadb05ba6e31628bc684bca58d9e4f211b5f9b09ba20fc3005d9b2272ce0b"

  url "https://github.com/logicphaseco/stimctl-releases/releases/download/v#{version}/StimCtl-#{version}-arm64.dmg"
  name "StimCtl"
  desc "Menu bar keep-awake guard, countdown alerts, and session deep-linking for AI coding agents"
  homepage "https://agentactivity.app/stimctl/"

  livecheck do
    url "https://github.com/logicphaseco/stimctl-releases/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "StimCtl.app"

  zap trash: [
    "~/Library/Caches/com.logicphase.StimCtl",
    "~/Library/Logs/StimCtl",
    "~/Library/Preferences/com.logicphase.StimCtl.plist",
  ]
end
