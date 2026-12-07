# dotfiles

Configuration for my MacBook Air M1 (macOS 27), managed with GNU Stow.

| Package   | What it configures                          |
|-----------|---------------------------------------------|
| `zsh`     | `.zprofile` (PATH, env), `.zshrc` (shell)   |
| `git`     | `.gitconfig`, global ignore, SSH signing    |
| `ghostty` | Ghostty terminal config                     |
| `macos`   | `defaults.sh` — Finder, Dock, keyboard, ... |

## Install on a new Mac
```sh
brew install stow
git clone git@github.com:biprabhanu/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow --no-folding --target="$HOME" zsh git ghostty
zsh macos/defaults.sh
```
