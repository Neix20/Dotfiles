
###################
# Editor Function #
###################

# Enable Ctrl-x-e to edit command line
autoload -U edit-command-line
# Emacs style
zle -N edit-command-line

bindkey '^x^e' edit-command-line

export EDITOR="nvim"

# FZF
source <(fzf --zsh)

# Run Starship
eval "$(starship init zsh)"

export STARSHIP_CONFIG=$HOME/.config/starship/starship.toml
