# Homebrew Tap: oliverjessner/tap

```sh
brew tap oliverjessner/tap
```

## Installable Packages

| Name | Type | Description | Installation |
| --- | --- | --- | --- |
| `clipspin` | Formula | Temporary second paste queue for macOS | `brew install oliverjessner/tap/clipspin` |
| `fetchary` | Formula | Watch web pages for changes and archive exact response versions | `brew install oliverjessner/tap/fetchary` |
| `itworksbut` | Formula | Static CI scanner for JavaScript vibe-coding project risks | `brew install oliverjessner/tap/itworksbut` |
| `redaction-research` | Formula | Find and review potentially incomplete PDF redactions locally | `brew install oliverjessner/tap/redaction-research` |
| `skipthevoice` | Formula | Read WhatsApp voice messages as text with local Whisper | `brew install oliverjessner/tap/skipthevoice` |
| `sqlite-hub` | Formula | SQLite-only local management app backend and SPA shell | `brew install oliverjessner/tap/sqlite-hub` |
| `bulkpixel` | Cask | Local-first batch image converter | `brew install --cask oliverjessner/tap/bulkpixel` |
| `pinefetch` | Cask | Local-first yt-dlp desktop client | `brew install --cask oliverjessner/tap/pinefetch` |
| `no-bullshit-rss` | Cask | Local-first RSS reader with clustered digests | `brew install --cask oliverjessner/tap/no-bullshit-rss` |
| `pitchary` | Cask | A lightweight CRM for services, clients and deals. | `brew install --cask oliverjessner/tap/pitchary` |
| `cloutdock` | Cask | Social audience counts in your menu bar | `brew install --cask oliverjessner/tap/cloutdock` |

After tapping the repository, packages can also be installed with short names:

```sh
brew install clipspin
brew install fetchary
brew install itworksbut
brew install redaction-research
brew install skipthevoice
brew install sqlite-hub
brew install --cask bulkpixel
brew install --cask pinefetch
brew install --cask no-bullshit-rss
brew install --cask pitchary
brew install --cask cloutdock
```

## BulkPixel Cask

BulkPixel is installed as a macOS cask:

```sh
brew tap oliverjessner/tap
brew install --cask oliverjessner/tap/bulkpixel
```

The app is currently not signed with an Apple Developer ID or notarized.
macOS may block the first launch.

To open it the first time:

1. Open Finder and go to `/Applications`.
2. Right-click or Control-click `BulkPixel.app`.
3. Select `Open` and confirm the dialog.

If macOS still blocks the app, go to `System Settings` >
`Privacy & Security` and select `Open Anyway` for BulkPixel.

## PineFetch Cask

PineFetch is installed as a macOS cask:

```sh
brew tap oliverjessner/tap
brew install --cask oliverjessner/tap/pinefetch
```

## NO BULLSHIT RSS Cask

Requires macOS 13 (Ventura) or newer on Apple Silicon. Homebrew installs the desktop app and links its bundled `no-bullshit-rss` CLI automatically; no separate Node.js installation is required.

```sh
brew install --cask oliverjessner/tap/no-bullshit-rss
no-bullshit-rss --help
```

## CloutDock Cask

Requires macOS 14 (Sonoma) or newer on Apple Silicon. Installs `CloutDock.app` with its bundled runtime; no separate Node.js installation is required.

```sh
brew install --cask oliverjessner/tap/cloutdock
```

Uninstalling preserves local accounts, measurements and sessions. The optional `brew uninstall --zap --cask cloutdock` also removes this app's local data and preferences.
