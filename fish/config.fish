if status is-interactive
    # Commands to run in interactive sessions can go here
end

alias oz="ssh -XY jbalzan@nt.swin.edu.au"
alias cira="ssh -XY joel@134.7.50.144"

alias xo="xdg-open"

alias ga="git add"
alias gc="git commit -m"
alias gp="git push"

set -U fish_greeting # Disable greeting
set -gx TERM xterm-256color # 256 colors support
set -gx EDITOR nvim # Default editor
set -gx VISUAL nvim # Visual editor
#zoxide
zoxide init fish | source

set -gx SSH_AUTH_SOCK $XDG_RUNTIME_DIR/ssh-agent.socket
