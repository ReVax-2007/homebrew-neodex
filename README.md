# homebrew-neodex

Homebrew tap for [neoDEX](https://github.com/ReVax-2007/neodex), a sci-fi terminal and system monitor for macOS.

```bash
brew install --cask revax-2007/neodex/neodex
```

Needs an Apple silicon Mac with macOS 13 or newer. It installs `/Applications/neoDEX.app` and links two commands: `neodex [DIR]` (or `neo`) opens neoDEX with a tab in a folder, and `neodexd` manages workspaces.

The app is signed ad hoc, not notarized by Apple, so the cask removes the download quarantine flag after installing.

Update with `brew upgrade --cask neodex`, then run `neodexd stop` once so the new background service starts.

neoDEX is source-available software; see its [LICENSE](https://github.com/ReVax-2007/neodex/blob/main/LICENSE).
