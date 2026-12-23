<p align="center"><img src=".github/readme/banner.webp" alt="brew tap: my apps for macOS" width="100%"></p>

# Homebrew tap

My apps for macOS, installed with [Homebrew](https://brew.sh).

```bash
brew install --cask itsskyt/tap/xdrives
```

```bash
brew install --cask itsskyt/tap/oxytone
```

| App | What it is | Mac |
|---|---|---|
| [xDrives](https://github.com/ItsSKYT/xDrives) | Remote servers and cloud storage as regular drives | Apple Silicon, Intel |
| [Oxytone](https://github.com/ItsSKYT/Oxytone) | A lightweight Spotify client, formerly Rustify | Apple Silicon |

To update: `brew upgrade --cask xdrives oxytone`.

Until Oxytone 0.3.0 is out, the cask installs 0.2.0, which still shows up as **Rustify** in Applications.

The apps are not notarized. If macOS blocks the first launch, allow the app in **System Settings → Privacy & Security**.
