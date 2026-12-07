# =====================================================================
# ~/.zprofile — login shell: environment variables & PATH
# Runs once per terminal window. Keep it small and fast.
# =====================================================================

# Homebrew: sets PATH, MANPATH, HOMEBREW_PREFIX, etc.
eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# PATH order = search order. First match wins.
#   1. ~/.local/bin  -> your own scripts + tools installed by uv (Stage 5)
#   2. Homebrew      -> newer tools win over old macOS copies (/usr/bin/jq, git)
#   3. everything else macOS already had
typeset -U path          # zsh: drop duplicate entries automatically
path=("$HOME/.local/bin" /opt/homebrew/bin /opt/homebrew/sbin $path)
export PATH

export EDITOR="code --wait"   # VS Code; --wait = block until the tab is closed
export LANG="en_US.UTF-8"

# Python safety: pip refuses to install unless a virtual environment is active.
# Prevents accidentally polluting a global Python. Use uv instead.
export PIP_REQUIRE_VIRTUALENV=true
