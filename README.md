# alecrdan/tap

Homebrew casks by [@alecrdan](https://github.com/alecrdan).

## Agent Island

A status island in your Mac's notch for the Claude Code chats running on your computer. It shows a
running clock while Claude works. A chat waiting on you becomes an orange dot on its ring, and each
finished chat you haven't read becomes a green one.

```bash
brew install --cask alecrdan/tap/agent-island
```

It installs into `/Applications`, opens, and connects itself to Claude Code. It needs macOS 14 or
later. Remove it with `brew uninstall --cask --zap agent-island`, which also takes its hook back
out of `~/.claude/settings.json`.

The app is ad-hoc signed rather than notarised by Apple, so the cask clears the download
quarantine after installing it. The release zips for each version are attached to this repository's
[releases](https://github.com/alecrdan/homebrew-tap/releases).
