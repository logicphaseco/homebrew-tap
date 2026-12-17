cask "agent-activity-monitor" do
  version "1.11.0"
  sha256 "12f211441e8a272b41fdd99b0daa2afc3deffcd9f8b9bf6e359d5f80270c85c2"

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
