# Fleet for Homebrew

[Fleet](https://getfleet.cloud) keeps one setup of skills, MCP servers and rules for Claude Code, Codex, OpenCode, Pi and Grok, the same on every machine.

```sh
brew install --cask alesmartan/fleet/fleet
```

Fleet updates itself, so `brew upgrade` leaves it alone. `brew uninstall --zap fleet` also removes Fleet's caches and settings, and keeps your setup in `~/.fleet`.

This repository holds only the cask. Each Stable release updates it.
