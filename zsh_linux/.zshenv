typeset -U PATH path
path=("$HOME/.local/bin" "$path[@]")
path=("$HOME/bin" "$path[@]")
path=("$HOME/.cargo/bin" "$path[@]") # rust
path=("$HOME/go/bin" "$path[@]") # go
path=("$HOME/s" "$path[@]") # my scripts
export PATH

export EDITOR=nvim
export VISUAL=nvim
# export TERM=tmux-256color
# export TERM=xterm-256color
export XCOMPOSEFILE=/tmp/compose
export CLICOLOR=1
export BAT_THEME="GitHub"
# gh cli style for light theme
export GLAMOUR_STYLE=light
export CLAUDE_BASH_MAINTAIN_PROJECT_WORKING_DIR=1
. "$HOME/.cargo/env"
