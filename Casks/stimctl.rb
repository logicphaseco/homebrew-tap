cask "stimctl" do
  version "1.0.0"
  sha256 "b81bdc47944663b7e2ded95b7e5fcf82b2469206b22d6faf168e4db34d84e16f"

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
