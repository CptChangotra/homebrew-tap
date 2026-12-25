# CptChangotra's Homebrew Tap

Homebrew casks for my macOS apps.

| Cask | What it is | Needs | Source |
| --- | --- | --- | --- |
| `camp` | **CAMP**: limits and live sessions of your coding agents, in the menu bar and the terminal | macOS 12 or newer | [CAMP](https://github.com/CptChangotra/CAMP) |
| `previewplusplus` | **Preview++**: a native, minimalist workspace for PDFs, Markdown notes, EPUBs and images | macOS 26 (Tahoe) or newer | [PreviewPlusPlus](https://github.com/CptChangotra/PreviewPlusPlus) |

Both run on Apple Silicon and Intel. You need [Homebrew](https://brew.sh).

## Install

### CAMP

```zsh
brew trust --cask cptchangotra/tap/camp
brew install --cask cptchangotra/tap/camp
```

You get `/Applications/CAMP.app`, the `camp` command, and its completions for zsh, bash and fish.

### Preview++

```zsh
brew trust --cask cptchangotra/tap/previewplusplus
brew install --cask cptchangotra/tap/previewplusplus
```

You get `/Applications/Preview++.app`, the `ppp` command, and the Finder service **Right-Click PDF / `.md` → Services → Open in Preview++**.

> **Unsigned builds:** both apps are ad-hoc signed, without a paid Apple Developer certificate. The casks clear the macOS quarantine attribute (`com.apple.quarantine`) during installation, so they open normally.

## Upgrade

```zsh
brew update
brew upgrade --cask camp
brew upgrade --cask previewplusplus
```

## Uninstall

Keep your settings and data:

```zsh
brew uninstall --cask camp
brew uninstall --cask previewplusplus
```

Remove them as well with `--zap`, for example `brew uninstall --cask --zap camp`. If you connected CAMP to a tool, disconnect it first, for example with `camp setup claude --remove`.
