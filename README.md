# Homebrew Tap for Preview++

Official Homebrew tap for [**Preview++**](https://github.com/CptChangotra/PreviewPlusPlus) — a native, minimalist, independent-first macOS document workspace for PDFs, Markdown notes, EPUBs, and images.

## Requirements

- **macOS 15.0 (Sequoia)** or newer (Universal binary for Apple Silicon & Intel)
- [Homebrew](https://brew.sh)

## Install

Install in a single command:

```zsh
brew install --cask cptchangotra/tap/previewplusplus
```

Or tap first, then install:

```zsh
brew tap cptchangotra/tap
brew install --cask previewplusplus
```

### What Gets Installed

- `/Applications/Preview++.app`
- `ppp` CLI companion binary linked into your Homebrew `bin` directory (`ppp --help`)
- Finder context service: **Right-Click PDF / `.md` → Services → Open in Preview++**

> **Unsigned Build / Quarantine Note:** Preview++ is distributed ad-hoc signed without a paid Apple Developer certificate. The Cask automatically clears macOS Gatekeeper quarantine attributes (`com.apple.quarantine`) during installation so it opens smoothly.

## Upgrade

```zsh
brew update
brew upgrade --cask previewplusplus
```

## Uninstall

Keep preferences and workspace database:

```zsh
brew uninstall --cask previewplusplus
```

Remove app, preferences, and local Application Support data:

```zsh
brew uninstall --cask --zap previewplusplus
```

## Available Casks

| Cask | Description | Source |
| --- | --- | --- |
| `previewplusplus` | Minimal, independent-first macOS PDF editor, Markdown workspace, EPUB & image viewer | [PreviewPlusPlus](https://github.com/CptChangotra/PreviewPlusPlus) |