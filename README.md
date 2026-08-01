# homebrew-caude-oc

Homebrew tap for [Caude o'clock](https://github.com/KarlinskyS/caude-o-clock)
(formula name: `coc`).

```bash
brew install KarlinskyS/caude-oc/coc
brew services start coc
```

Source is pulled from the `caude-o-clock` repo over `git` (SSH), so your
machine needs working SSH access to that private repo — same credentials
`git clone` already uses.

Logs land in `$(brew --prefix)/var/log/coc.log` and `coc.err.log`.
