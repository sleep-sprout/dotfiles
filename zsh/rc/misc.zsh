setopt hist_ignore_all_dups inc_append_history hist_fcntl_lock
setopt no_beep
setopt no_flow_control

# Use emacs keybindings even if our EDITOR is set to vi
bindkey -e

# Keep 10000 lines of history within the shell and save it to ~/.zsh_history:
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
