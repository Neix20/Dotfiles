clear

# If not running interactively, don't do anything
[[ "$-" != *i* ]] && return

#####################
# Default Variables #
#####################

export NICKNAME="Neix"
export HOMEBREW_NO_AUTO_UPDATE=1

# Load my modules
for file in $HOME/.config/zsh/*.zsh; do
  source $file
done
