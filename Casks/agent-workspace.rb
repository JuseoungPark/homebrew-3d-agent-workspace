cask "agent-workspace" do
  version "0.1.0"
  sha256 "82979af8df5d8a7269a1fa951300e9f83a8b12e40d5831535ba024b488619527"

  url "https://github.com/JuseoungPark/3d-agent-workspace/releases/download/v#{version}/agent-workspace-#{version}-arm64.dmg"
  name "Agent Workspace"
  desc "3D LEGO-style Claude Code agent visualizer"
  homepage "https://github.com/JuseoungPark/3d-agent-workspace"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "agent-workspace.app"

  zap trash: [
    "~/Library/Application Support/agent-workspace",
    "~/Library/Logs/agent-workspace",
    "~/Library/Preferences/com.electron.agent-workspace.plist",
  ]
end
