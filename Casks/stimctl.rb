cask "stimctl" do
  version "1.1.1"
  sha256 "4e2d3739ac5e6a1bdccd6e34109f72a93004eb52c26bd4143715a21cf2465a4a"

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
