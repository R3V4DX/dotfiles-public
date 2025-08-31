# Plugin manager - zinit, oh-my-zsh

# My aliases
tmp="$HOME/.config/shell/aliases"
[ -r "$tmp" ] && source "$tmp"

# Prompt - oh-my-zsh, powerlevel-10k, starship, oh-my-posh
# prompt_n="" # starship (def) | oh-my-posh
tmp="$XDG_CONFIG_HOME/shell/prompt"
[ -r "$tmp" ] && source "$tmp"

# Shell autocomplete 
#
# install on Termux, Debian, Arch - also a package:
ZSH_COMPDUMP="$XDG_STATE_HOME/zsh/zcompdump"
autoload -U compinit && compinit -d "$ZSH_COMPDUMP"

export ZSH_AUTOSUGGEST_STRATEGY=(history completion)
export ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=50
tmp="$XDG_DATA_HOME/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"
[ -r "$tmp" ] && source "$tmp"

# Shell suggestions - from oh-my-zsh?
tmp="$XDG_DATA_HOME/zsh/plugins/zsh-completions/zsh-completions.plugin.zsh"
[ -r "$tmp" ] && source "$tmp"

# Shell syntax highlighting - fast-syntax-highlighting
tmp="$XDG_DATA_HOME/zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh"
[ -r "$tmp" ] && source "$tmp"
unset tmp

add_to_path "$HOME/.local/bin"
export PATH

# History
setopt HIST_SAVE_NO_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY

HISTFILE="$XDG_STATE_HOME/zsh/zsh_history"
HISTSIZE=10000            
SAVEHIST="$HISTSIZE"           

# XDG-compliant paths
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export GOPATH="$XDG_DATA_HOME/go"
export PYTHONSTARTUP="$XDG_CONFIG_HOME/python/pythonrc"

command -v zoxide &>/dev/null && eval "$( zoxide init zsh )"
