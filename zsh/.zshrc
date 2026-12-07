# =====================================================================
# ~/.zshrc — interactive shell: history, completion, prompt, aliases
# Order matters: plugins are loaded LAST.
# =====================================================================

# ---------- Options ---------------------------------------------------
setopt INTERACTIVE_COMMENTS   # allow "# comments" when pasting commands
setopt AUTO_CD                # type a folder name to cd into it
setopt NO_BEEP

# ---------- History ---------------------------------------------------
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000                # lines kept in memory
SAVEHIST=50000                # lines saved to disk
setopt SHARE_HISTORY          # all windows share one history
setopt EXTENDED_HISTORY       # save timestamps
setopt HIST_IGNORE_ALL_DUPS   # no duplicate entries
setopt HIST_IGNORE_SPACE      # a command starting with a space is NOT saved
setopt HIST_REDUCE_BLANKS

# ---------- Completion (Tab) -----------------------------------------
typeset -U fpath
fpath=(/opt/homebrew/share/zsh/site-functions $fpath)   # brew/git/gh completions
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'  # case-insensitive
zstyle ':completion:*' menu select                       # arrow-key menu

# ---------- Tools -----------------------------------------------------
eval "$(starship init zsh)"   # prompt
eval "$(zoxide init zsh)"     # z <part-of-folder-name>
source <(fzf --zsh)           # Ctrl+R history, Ctrl+T files, Alt+C folders

# ---------- Aliases ---------------------------------------------------
alias ls='eza --group-directories-first'
alias ll='eza -lah --git --group-directories-first'   # long list + git status
alias lt='eza --tree --level=2 --git-ignore'          # tree view
alias ..='cd ..'
alias ...='cd ../..'
alias reload='exec zsh'                               # reload this config
alias path='echo $PATH | tr ":" "\n"'                 # PATH, one per line
alias brewup='brew update && brew upgrade && brew cleanup'

# ---------- Functions -------------------------------------------------
mkcd() { mkdir -p "$1" && cd "$1"; }   # make a folder and enter it

# ---------- Plugins (keep at the very end) ---------------------------
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
