function list_all() {
  arr=(
    "list_all"
    "conNet"
    "title"
    "fortune_xe"
    "compare"
    "cowsay_color"
    "nvims"
  )
  for item in "${arr[@]}"; do
    echo $item
  done
}

function title() {
  echo -ne "\033]0;"$*"\007"
}

function cowsay_color() {
  local CYAN=$(printf '\033[1;36m')
  local RESET=$(printf '\033[0m')

  cowsay "$@" | sed "s/^/${CYAN}/; s/$/${RESET}/"
}

function compare() {
  grep -Fxvf $1 $2
}

function fortune_xe() {
  local file="${FORTUNE_FILE:-$HOME/.cache/fortune.json}"
  local url="https://raw.githubusercontent.com/Neix20/Dotfiles/main/config/fortune/data.json"

  # -s is false for missing or empty files; temp file keeps a failed download out of the cache
  if [[ ! -s $file ]]; then
    mkdir -p "${file:h}"
    curl -fsSL --max-time 10 "$url" -o "$file.tmp" && mv "$file.tmp" "$file" || {
      rm -f "$file.tmp"
      print -u2 "fortune_xe: download failed"
      return 1
    }
  fi

  python - "$file" <<'PY'
import json, random, sys

with open(sys.argv[1], encoding="utf-8") as f:
    item = random.choice(json.load(f))
print(f"\033[1;36m{item['quote']}\033[0m\n\t\033[1;35m{item['author']}\033[0m")
PY
}

#################
# NVIM Function #
#################

alias nvim-lazy="NVIM_APPNAME=LazyVim nvim"
alias nvim-snack="NVIM_APPNAME=SnaxVim nvim"

function nvims() {
  items=("default" "SnaxVim" "LazyVim")
  config=$(printf "%s\n" "${items[@]}" | fzf --prompt=" Neovim Config  " --height=~50% --layout=reverse --border --exit-0)
  if [[ -z $config ]]; then
    echo "Nothing selected"
    return 0
  elif [[ $config == "default" ]]; then
    config=""
  fi
  NVIM_APPNAME=$config nvim $@
}

#################
# Wifi Function #
#################

alias showNet='/System/Library/PrivateFrameworks/Apple80211.framework/Versions/Current/Resources/airport -s'

function conNet() {
  networksetup -setairportnetwork en0 "$1" "$2"
}
