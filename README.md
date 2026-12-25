# walnutgeek/tap

Homebrew casks for [Shoji](https://github.com/walnutgeek/shoji).

```sh
brew install --cask walnutgeek/tap/shoji
```

It installs the Developer ID signed and notarized `Shoji.app`, for Apple Silicon or Intel, on macOS 12 or later. `brew upgrade --cask shoji` moves to a newer release.

`Casks/shoji.rb` is updated by shoji's release workflow (`scripts/bump-cask.sh`) for every release that isn't a prerelease. Edit it by hand only for what that script doesn't touch: it rewrites only the `version` line and the two `sha256` lines.

`brew uninstall --zap --cask shoji` also removes Shoji's settings (`~/.config/shoji`, `~/Library/Application Support/Shoji`). It leaves the `shoji` CLI, `show` and hc in `~/.local/bin`: running gateways and your boxes use them.
