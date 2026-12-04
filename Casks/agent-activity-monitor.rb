cask "agent-activity-monitor" do
  version "1.7.0"
  sha256 "780f8b7092a645ebb85b46324e95f318b2557577219306de7b930aa28f398965"

  url "https://github.com/logicphaseco/agent-activity-monitor-releases/releases/download/v#{version}/AgentActivityMonitor-#{version}-arm64.dmg"
  name "Agent Activity Monitor"
  desc "Native macOS activity monitor for background AI coding agents and process security auditing"
  homepage "https://github.com/logicphaseco/agent-activity-monitor-releases"

  livecheck do
    url "https://github.com/logicphaseco/agent-activity-monitor-releases/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Agent Activity Monitor.app"

  zap trash: [
    "~/Library/Application Support/AgentActivityMonitor",
    "~/Library/Caches/com.logicphase.AgentActivityMonitor",
    "~/Library/Preferences/com.logicphase.AgentActivityMonitor.plist",
  ]
end
