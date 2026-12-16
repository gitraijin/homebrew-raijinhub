# homebrew-raijinhub

Homebrew tap for the RaijinHub desktop apps.

## Fujin Air (desktop)

```sh
brew tap gitraijin/raijinhub
brew install --cask fujin-air
```

The cask installs `Fujin Air.app` from the [GitHub releases](https://github.com/gitraijin/Fujin-Air-Desktop/releases)
and declares GStreamer as a formula dependency — the app links it for the
player, and without it the app does not start. On Apple Silicon Homebrew
installs it from bottles; on Intel Macs Homebrew builds it from source
(Tier 3 since 2026, that takes a while).

The app carries no Apple certificate (ad-hoc signed): macOS asks once —
right-click the app, choose Open. Updates: `brew upgrade --cask fujin-air`
(the app also points at new versions by itself, once a day).

## Maintaining the cask

On a new Fujin Air Desktop release:

```sh
gh release download v<version> --repo gitraijin/Fujin-Air-Desktop --pattern "*macos*.dmg" --dir /tmp
shasum -a 256 /tmp/fujin-air-desktop-<version>-macos-*.dmg
```

Set `version` and both `sha256` values (`arm:` and `intel:`) in
`Casks/fujin-air.rb`, then commit and push.
