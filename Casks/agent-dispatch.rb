cask "agent-dispatch" do
  version "1.0.0"
  sha256 "d81cab0c92e6fdfaf86fc26ec0ecf767975c9bb907e0712a4dfba02d8bad8e91"

  url "https://github.com/logicphaseco/agent-dispatch-releases/releases/download/v#{version}/AgentDispatch-#{version}-arm64.dmg"
  name "Agent Dispatch"
  desc "Native macOS mission control for background AI coding agents and process security auditing"
  homepage "https://github.com/logicphaseco/agent-dispatch-releases"

  livecheck do
    url "https://github.com/logicphaseco/agent-dispatch-releases/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "AgentDispatch.app"

  zap trash: [
    "~/Library/Application Support/AgentDispatch",
    "~/Library/Caches/com.logicphase.AgentDispatch",
    "~/Library/Preferences/com.logicphase.AgentDispatch.plist",
  ]
end
