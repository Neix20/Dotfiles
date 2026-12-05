function list_all() {
  arr=(
    "list_all"
    "title"
    "fortune_xe"
    "compare"
  )
  for item in "${arr[@]}"; do
    echo $item
  done
}

function title() {
  echo -ne "\033]0;"$*"\007"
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
