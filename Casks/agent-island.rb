cask "agent-island" do
  version "1.0.0"
  sha256 "563d09df1cef18de7d47041de23326d3b8e6bb337240801eaeaa9b6f5fe80c99"

  url "https://github.com/alecrdan/homebrew-tap/releases/download/agent-island-v#{version}/AgentIsland-#{version}.zip"
  name "Agent Island"
  desc "Notch status island for your Claude Code chats"
  homepage "https://github.com/alecrdan/homebrew-tap"

  depends_on macos: ">= :sonoma"

  app "Agent Island.app"
  binary "#{appdir}/Agent Island.app/Contents/MacOS/AgentIsland", target: "agent-island"

  postflight do
    # The app is not notarised, so clear the download quarantine that would make Gatekeeper refuse
    # to open it. Then start it: on its first run it connects Claude Code and opens at login.
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Agent Island.app"]
    system_command "/usr/bin/open", args: ["#{appdir}/Agent Island.app"]
  end

  uninstall_preflight do
    # Take the island's hooks back out of ~/.claude/settings.json and stop it opening at login.
    island = "#{appdir}/Agent Island.app/Contents/MacOS/AgentIsland"
    system_command island, args: ["uninstall"] if File.exist?(island)
  end

  uninstall signal: [["TERM", "com.alecrdan.agentisland"]]

  zap trash: "~/.agent-island"
end
