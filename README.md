# DAEX Homebrew Tap

Official Homebrew tap for [DAEX](https://github.com/arul28/DAEX) (formerly ADE).

## Install

```bash
brew install --cask arul28/daex/daex
```

This installs the same signed and notarized DMG published on
[GitHub Releases](https://github.com/arul28/DAEX/releases/latest) and puts the
app in `/Applications`, like a manual DMG install. DAEX keeps itself current
afterwards through its built-in auto-updater.

## Upgrade / uninstall

```bash
brew upgrade --cask daex          # pick up a newer cask version
brew uninstall --cask daex        # remove the app
brew uninstall --cask daex --zap  # remove the app plus local DAEX state
```

Installed it as `ade` from `arul28/ade`? `brew upgrade` moves it to `daex` by
itself (`cask_renames.json`).

The cask version is bumped automatically as part of the DAEX release flow.
