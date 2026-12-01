cask "agent-dispatch" do
  version "1.2.0"
  sha256 "800b8ca57c931213e78a573cfa927b4d1ecf532638de98579a43d0603a019132"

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

  app "Agent Dispatch.app"

  zap trash: [
    "~/Library/Application Support/AgentDispatch",
    "~/Library/Caches/com.logicphase.AgentDispatch",
    "~/Library/Preferences/com.logicphase.AgentDispatch.plist",
  ]
end
