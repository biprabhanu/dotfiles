# dotfiles

Configuration for my MacBook Air M1 (macOS 27), managed with GNU Stow.
Each folder is a Stow package; its files are symlinked into `$HOME`.

| Package    | What it configures                                         |
|------------|------------------------------------------------------------|
| `zsh`      | `.zprofile` (PATH, env), `.zshrc` (shell, aliases, prompt) |
| `git`      | `.gitconfig`, global ignore, SSH commit signing            |
| `ghostty`  | Ghostty terminal config                                    |
| `uv`       | uv settings (only uv-managed Python)                       |
| `vscode`   | VS Code settings + `extensions.txt`                        |
| `claude`   | Claude Code settings + global `CLAUDE.md`                  |
| `scripts`  | `mlproj` (new ML project), `macmaint` (monthly upkeep)     |
| `macos`    | `defaults.sh`: Finder, Dock, keyboard, trackpad settings   |
| `Brewfile` | Every Homebrew tool, app and VS Code extension             |

## Restore on a new Mac
```sh
# 1. Install Command Line Tools + Homebrew (https://brew.sh),
#    create an SSH key and add it to GitHub.
# 2. Tools, apps and configs
git clone git@github.com:biprabhanu/dotfiles.git ~/dotfiles
cd ~/dotfiles
brew bundle --file=Brewfile
mkdir -p ~/.config ~/.claude "$HOME/Library/Application Support/Code/User"
stow --no-folding --target="$HOME" zsh git ghostty uv vscode claude scripts
zsh macos/defaults.sh
# 3. Python and Claude Code
uv python install 3.14 --default
curl -fsSL https://claude.ai/install.sh | bash -s stable
```

## Maintenance
Run `macmaint` monthly, then commit any changes it reports.

## Not managed here
- Google Chrome: installed manually, updates itself.
- Private: SSH keys, `~/.ssh/config`, `.env` files (never committed).
