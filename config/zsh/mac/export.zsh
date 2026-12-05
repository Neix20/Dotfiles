export PATH=/opt/homebrew/bin:/usr/local/bin:/System/Cryptexes/App/usr/bin:/usr/bin:/bin:/usr/sbin:/sbin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin
export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH=$PATH:/Users/justin/WebDriver/geckodriver

# https://stackoverflow.com/questions/65612411/forcing-docker-to-use-linux-amd64-platform-by-default-on-macos
# export DOCKER_DEFAULT_PLATFORM="linux/amd64"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/justin/.lmstudio/bin"
# End of LM Studio CLI section

export PATH="/Users/justin/.local/bin:$PATH"

# opencode
export PATH="/Users/justin/.opencode/bin:$PATH"

# Add GO
export PATH="$HOME/go/bin:$PATH"

# Don't allow Homebrew to Auto Update
export HOMEBREW_NO_AUTO_UPDATE=1

##########
# Custom #
##########

eval export PATH="/Users/justin/.jenv/shims:${PATH}"

export JENV_SHELL=zsh
export JENV_LOADED=1

unset JAVA_HOME
unset JDK_HOME

jenv rehash 2>/dev/null
jenv refresh-plugins
jenv() {
  type typeset &> /dev/null && typeset command
  command="$1"
  if [ "$#" -gt 0 ]; then
    shift
  fi

  case "$command" in
  enable-plugin|rehash|shell|shell-options)
    eval `jenv "sh-$command" "$@"`;;
  *)
    command jenv "$command" "$@";;
  esac
}
export PATH="$HOME/.jenv/bin:$PATH"
eval "$(jenv init -)"

export M2_HOME="/Users/justin/Documents/programs/apache-maven-3.9.8"
export PATH="${M2_HOME}/bin:${PATH}"

export PATH="$HOME/.npm-global/bin:$PATH"

# sdkman - Control Java Version
# fnm - Control Node Js Version
FNM_PATH="/opt/homebrew/opt/fnm/bin"
if [ -d "$FNM_PATH" ]; then
  eval "$(fnm env --shell zsh)"
fi

# Rust
. "$HOME/.cargo/env"

##############
# Navigation #
##############

export devHome="$HOME/Documents/custom-programs"
export devLog="$devHome/dev-logs"

export configHome="$HOME/.config"

export zshHome="$configHome/zsh"
export nvimHome="$configHome/nvim"

