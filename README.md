# sth2258/homebrew-tap

A [Homebrew](https://brew.sh) tap for my apps.

## AnyList

Unofficial native macOS app for managing [AnyList](https://www.anylist.com/) —
see [sth2258/anylist-desktop](https://github.com/sth2258/anylist-desktop).

```bash
brew install --cask sth2258/tap/anylist
```

On Homebrew 7+, if you see "Refusing to load cask ... from untrusted tap":

```bash
brew tap sth2258/tap
brew trust sth2258/tap
brew install --cask anylist
```

The app is unsigned / not notarized, so the cask removes the macOS quarantine
flag after install so Gatekeeper allows it to run. Apple Silicon only.

### Upgrade

```bash
brew upgrade --cask sth2258/tap/anylist
```
