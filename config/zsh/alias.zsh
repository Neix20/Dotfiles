# Interactive operation...
alias grep='grep --color'

# Some shortcuts for different directory listings
alias ls='lsd'
alias cat='bat'
alias z='zoxide'

alias cls="clear"

alias tf='terraform'
alias k='kubectl'

# Override vi
alias vi="nvim"

# Custom Location
alias gitCC='git-conventional-commits'

alias tailscale='/Applications/Tailscale.app/Contents/MacOS/Tailscale'
alias ts='/Applications/Tailscale.app/Contents/MacOS/Tailscale'

alias python="python3"
alias pip="pip3"

# Render Images
alias icat="kitten icat"

# Code for Quick Override
alias refresh-source="source ~/.zshrc"

##############
# Navigation #
##############

alias devLogs="cd ~/Documents/custom-programs/dev-logs/"
alias zshHome="cd ~/.config/zsh/"
alias nvimHome="cd ~/.config/nvim/"

################
# Colors Alias #
################

# PROD - RED (dark bg, light text)
alias tcred='printf "\033]10;#ffb3b3\007\033]11;#3b0000\007"'

# STAGING - YELLOW
alias tcyellow='printf "\033]10;#fff4b3\007\033]11;#3b3b00\007"'

# DEV - GREEN
alias tcgreen='printf "\033]10;#b9ffb9\007\033]11;#003b00\007"'

# QA - BLUE
alias tcblue='printf "\033]10;#b3ecff\007\033]11;#001f3b\007"'

alias tcreset='printf "\033]110\007\033]111\007"'

