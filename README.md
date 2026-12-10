# Logic Phase Homebrew Tap

Official Homebrew Cask tap for macOS apps by **[Logic Phase LLC](https://logicphase.com)**.

## [Agent Activity Monitor](https://agentactivity.app/)

Native macOS activity monitor and wayfinder for AI coding agents on Apple Silicon (`macOS 14.0+`). Monitor Claude Code, Codex, Antigravity, Gemini CLI, and Cursor sessions with true rolled-up memory totals and 1-click pane jumping across Rex, Herdr, Ghostty, iTerm2, Warp, tmux, and desktop apps.

- Website: [agentactivity.app](https://agentactivity.app/)
- Free vs. Pro: [agentactivity.app/pricing/](https://agentactivity.app/pricing/)
- Setup & FAQ: [agentactivity.app/support/](https://agentactivity.app/support/) · [agentactivity.app/faq/](https://agentactivity.app/faq/)
- Releases & Issues: [logicphaseco/agent-activity-monitor-releases](https://github.com/logicphaseco/agent-activity-monitor-releases)

### Install
```sh
brew install --cask logicphaseco/tap/agent-activity-monitor
```

### Upgrade
```sh
brew update && brew upgrade --cask logicphaseco/tap/agent-activity-monitor
```

### Uninstall
```sh
brew uninstall --cask agent-activity-monitor
```

To also remove local preferences and snapshots:
```sh
brew uninstall --zap --cask agent-activity-monitor
```
