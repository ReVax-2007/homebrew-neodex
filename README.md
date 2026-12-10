# homebrew-neodex

Homebrew tap for [neoDEX](https://github.com/ReVax-2007/neodex), a sci-fi terminal and system monitor for macOS.

```bash
brew install --cask revax-2007/neodex/neodex
```

Needs an Apple silicon Mac with macOS 13 or newer. It installs `/Applications/neoDEX.app` and links the `neodexd` command.

The app is signed ad hoc, not notarized by Apple, so the cask removes the download quarantine flag after installing.

Update with `brew upgrade --cask neodex`, then run `neodexd stop` once so the new background service starts.
