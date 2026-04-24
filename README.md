# homebrew-moor

Homebrew tap for [Moor](https://github.com/seapancakes1/sftp-finder) — a native macOS app that makes SFTP and FTP servers appear as folders in Finder.

## Install

```sh
brew install --cask seapancakes1/moor/moor
```

This taps `seapancakes1/homebrew-moor` and installs the latest `Moor.app` into `/Applications`. The DMG is Developer ID–signed and notarized by Apple.

## Update

The app auto-updates in place via [Sparkle](https://sparkle-project.org) — Homebrew won't get in the way. If you'd rather let `brew upgrade` manage updates too, `brew upgrade --cask moor` will also pick up new releases from this tap.

## Uninstall

```sh
brew uninstall --cask --zap moor
```

`--zap` also removes Moor's Keychain items, container, and cached enumeration state. Leave `--zap` off to keep your saved connections and re-install later without re-entering credentials.
