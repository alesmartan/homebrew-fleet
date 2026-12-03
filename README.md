# Fleet for Homebrew

[Fleet](https://getfleet.cloud) keeps one setup of skills, MCP servers and rules for Claude Code, Codex, OpenCode, Pi and Grok, the same on every machine.

```sh
brew install --cask alesmartan/fleet/fleetcloud
```

Fleet updates itself, so `brew upgrade` leaves it alone. `brew uninstall --zap fleetcloud` also removes Fleet's caches and settings, and keeps your setup in `~/.fleet`.

The cask was called `fleet` until Fleet 0.1.4. If you installed it under that name, nothing changes: it still installs the same Fleet, which keeps itself up to date, and `brew uninstall --zap fleet` removes it.

This repository holds only the casks. Each release updates them.
