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
  # Parameters
  file_path="/Users/justin/Documents/fortune.json"
  url="https://raw.githubusercontent.com/Neix20/Dotfiles/master/fortunes/data.json"

  # Check if fortune file exists
  if [ ! -f "$file_path" ]; then
    curl -s $url -o $file_path
  fi

  # Return in format "${quote}; ${author}"
  fortune_data=$(cat $file_path | python -c 'import sys, json, random; data = json.load(sys.stdin); id = random.randint(0, len(data)); print(data[id]["quote"] + ";;; " + data[id]["author"])')

  # Generate Quote and Author
  quote=$(echo "$fortune_data" | awk -F';;; ' '{ print $1 }')
  author=$(echo "$fortune_data" | awk -F';;; ' '{ print $2 }')

  # Color Coding
  NC="\033[1;m"

  quote="\033[1;36m$quote$NC"
  author="\033[1;35m$author$NC"

  output="$quote\\n\\t$author\x1b[0m"

  echo -e $output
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