function list_all() {
  arr=(
    "list_all"
    "title"
    "fortune_xe"
    "compare"
    "cowsay_color"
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
