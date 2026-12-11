# MakeForge Homebrew Tap

Official Homebrew tap for [MakeForge](https://github.com/MakeForge) applications.

## Clapi

[Clapi](https://github.com/MakeForge/Clapi-Desktop) is an open-source multi-protocol (HTTP, GraphQL, WebSocket, gRPC, RabbitMQ, MCP, SSE) desktop API client.

### Install (macOS Apple Silicon `arm64`)

```bash
brew install --cask makeforge/tap/clapi
```

### Upgrade

```bash
brew upgrade --cask clapi
```

### First Launch Note (macOS Gatekeeper)

Clapi is distributed without a paid Apple Developer certificate, so macOS Gatekeeper will block the first launch. To allow it, either:

- Run in Terminal:
  ```bash
  xattr -dr com.apple.quarantine /Applications/Clapi.app
  ```
- Or attempt to launch Clapi once, then go to **System Settings → Privacy & Security → Open Anyway**.

### Uninstall

```bash
brew uninstall --cask clapi
```

To also remove local configuration and saved state (`~/.clapi`, preferences, and saved application state):

```bash
brew uninstall --cask --zap clapi
```
