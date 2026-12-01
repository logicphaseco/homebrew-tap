cask "agent-dispatch" do
  version "1.1.0"
  sha256 "84b360d8d08faae3b63363a8e4c4e8ecaa6f36c6a0cd5d06ccbb6d0c63dceef3"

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
