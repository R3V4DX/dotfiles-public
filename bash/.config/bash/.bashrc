tmp="$HOME/.config/shell/xdg"
[ -r "$tmp" ] && source "$tmp"

# Aliases and utility functions
tmp="$HOME/.config/shell/aliases"
[ -r "$tmp" ] && source "$tmp"

# Prompt
prompt_n="" # oh-my-posh | starship (def.)
tmp="$HOME/.config/shell/prompt"
[ -r "$tmp" ] && source "$tmp"

add_to_path "$HOME/.local/bin"
export PATH
export EDITOR="nvim"
export TERMUX_ROOT="/data/data/com.termux"

# XDG Compliant Paths
export HISTFILE="$XDG_STATE_HOME"/bash/bash_history
export CARGO_HOME="$XDG_DATA_HOME"/cargo
export GOPATH="$XDG_DATA_HOME"/go
export PYTHONSTARTUP="$XDG_CONFIG_HOME"/python/pythonrc
