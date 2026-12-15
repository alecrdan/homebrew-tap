cask "agent-island" do
  version "1.0.2"
  sha256 "4437e7b275e4f4fe8b74dd15057e7efc7fe66ba22e6bda39fe5ece810b0f1c4f"

  url "https://github.com/alecrdan/homebrew-tap/releases/download/agent-island-v#{version}/AgentIsland-#{version}.zip"
  name "Agent Island"
  desc "Notch status island for your Claude Code chats"
  homepage "https://github.com/alecrdan/homebrew-tap"

  depends_on macos: :sonoma

  app "Agent Island.app"
  binary "#{appdir}/Agent Island.app/Contents/MacOS/AgentIsland", target: "agent-island"

  preflight_steps do
    # A copy of the app that Homebrew didn't install (copied in by hand, or left by an install that
    # didn't finish) would stop the install, since Homebrew won't overwrite it. Replace it.
    terminate_process "AgentIsland"
    if_path_exists "Agent Island.app", base: :appdir do
      remove "Agent Island.app", base: :appdir, recursive: true
    end
  end

  postflight_steps do
    # The app is not notarised, so clear the download quarantine that would stop macOS opening it.
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Agent Island.app"], must_succeed: false
    # Connect Claude Code's hooks. The island then starts by itself at the next Claude Code step.
    run "Agent Island.app/Contents/MacOS/AgentIsland",
        args:           ["install"],
        base:           :appdir,
        writable_paths: [".claude", ".agent-island"],
        writable_base:  :home,
        must_succeed:   false
  end

  # Takes the hooks back out of ~/.claude/settings.json, stops the island and its login item.
  # Homebrew also runs this before an upgrade; the new version reconnects itself.
  uninstall script: {
    executable: "/bin/sh",
    args:       ["-c", "'#{appdir}/Agent Island.app/Contents/MacOS/AgentIsland' uninstall 2>/dev/null || true"],
  }

  zap trash: "~/.agent-island"

  caveats <<~EOS
    Agent Island starts by itself the next time a Claude Code chat does anything.
    To start it now: open -a "Agent Island"
  EOS
end
