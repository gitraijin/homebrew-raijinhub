# homebrew-raijinhub

Homebrew tap for the RaijinHub desktop apps.

## Kinko (command line)

```sh
brew install gitraijin/raijinhub/kinko
```

A Nostr signer for the terminal, macOS and Linux
([source](https://github.com/gitraijin/Kinko-Desktop)). On a new release: set the
version, the four addresses and the four sums (from its `SHA256SUMS`) in `Formula/kinko.rb`.

## Fujin Air (desktop)

```sh
brew tap gitraijin/raijinhub
brew install --cask fujin-air
```

The cask installs `Fujin Air.app` from the [GitHub releases](https://github.com/gitraijin/Fujin-Air-Desktop/releases)
and declares GStreamer as a formula dependency — the app links it for the
player, and without it the app does not start. Fujin Air is for Apple
Silicon Macs only; there is no Intel build.

The app carries no Apple certificate (ad-hoc signed): macOS asks once —
right-click the app, choose Open. Updates: `brew upgrade --cask fujin-air`
(the app also points at new versions by itself, once a day).

## Maintaining the cask

On a new Fujin Air Desktop release:

```sh
gh release download v<version> --repo gitraijin/Fujin-Air-Desktop --pattern "*macos*.dmg" --dir /tmp
shasum -a 256 /tmp/fujin-air-desktop-<version>-macos-*.dmg
```

Set `version` and the `sha256 arm:` value in
`Casks/fujin-air.rb`, then commit and push.
