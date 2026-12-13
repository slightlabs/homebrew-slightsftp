# Homebrew tap for SLightSFTP

[SLightSFTP](https://slightsftp.download/) is a free, open-source SFTP, FTPS and WebDAV server
with a point-and-click GUI.

```bash
brew install --cask slightlabs/slightsftp/slightsftp
```

Upgrade with `brew upgrade --cask slightsftp`. The cask is updated automatically by each
[SLightSFTP release](https://github.com/slightlabs/slightsftp/releases).

The app is not notarized by Apple yet. If macOS says it cannot be opened, open it once, then click
**Open Anyway** in *System Settings → Privacy & Security*, or run
`xattr -dr com.apple.quarantine /Applications/SLightSFTP.app`.

Issues and questions: [slightlabs/slightsftp](https://github.com/slightlabs/slightsftp/issues).
