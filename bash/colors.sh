# shellcheck shell=bash
# Palette data and helpers shared by scripts in this repository.

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  printf '%s\n' "source bash/colors.sh from a bash shell" >&2
  exit 1
fi

declare -A TERM_COLORS_UI=(
  [foreground]="#d8dee9"
  [background]="#1f2430"
  [cursor]="#9fe6c3"
  [selection]="#33415c"
)

declare -A TERM_COLORS_ANSI=(
  [black]="#232833"
  [red]="#e06c75"
  [green]="#9fe6c3"
  [yellow]="#e5c07b"
  [blue]="#7aa2f7"
  [magenta]="#c099ff"
  [cyan]="#7dd3c7"
  [white]="#d8dee9"
  [bright_black]="#4b5263"
  [bright_red]="#ef7f88"
  [bright_green]="#b8f2d8"
  [bright_yellow]="#f0d49b"
  [bright_blue]="#94b8ff"
  [bright_magenta]="#d4b0ff"
  [bright_cyan]="#9ae6dc"
  [bright_white]="#f3f6fb"
)

declare -A TERM_COLORS_ACCENTS=(
  [warm]="#e5c07b"
  [cool]="#7aa2f7"
  [mint]="#9fe6c3"
  [alert]="#e06c75"
)

TERM_COLORS_UI_ORDER=(foreground background cursor selection)
TERM_COLORS_ANSI_ORDER=(black red green yellow blue magenta cyan white bright_black bright_red bright_green bright_yellow bright_blue bright_magenta bright_cyan bright_white)
TERM_COLORS_ACCENT_ORDER=(warm cool mint alert)

terminal_colors_rgb() {
  local hex="$1"
  if [[ "${hex:0:1}" == "#" ]]; then
    hex="${hex:1}"
  fi
  if [[ ! "$hex" =~ ^[0-9a-fA-F]{6}$ ]]; then
    return 1
  fi
  local r=$((16#${hex:0:2}))
  local g=$((16#${hex:2:2}))
  local b=$((16#${hex:4:2}))
  printf '%d;%d;%d' "$r" "$g" "$b"
}

terminal_colors_bg() {
  local rgb
  rgb="$(terminal_colors_rgb "$1")" || return 1
  printf '\033[48;2;%sm' "$rgb"
}

terminal_colors_fg() {
  local rgb
  rgb="$(terminal_colors_rgb "$1")" || return 1
  printf '\033[38;2;%sm' "$rgb"
}

terminal_colors_reset() {
  printf '\033[0m'
}
