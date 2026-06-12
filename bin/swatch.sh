#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd -- "${script_dir}/.." && pwd)"
# shellcheck source=../bash/colors.sh
source "${repo_root}/bash/colors.sh"

usage() {
  cat <<'EOF'
Usage: swatch.sh [ansi|ui|accents|all]

Render color blocks for the palette in colors.toml.
EOF
}

print_block() {
  local label="$1"
  local hex="$2"
  printf '%s  %-14s %s\n' "$(terminal_colors_bg "$hex")" "$label" "$(terminal_colors_reset)"
}

print_ui() {
  printf '\nUI\n'
  local name
  for name in "${TERM_COLORS_UI_ORDER[@]}"; do
    print_block "$name" "${TERM_COLORS_UI[$name]}"
  done
}

print_ansi() {
  printf '\nANSI\n'
  local name
  for name in "${TERM_COLORS_ANSI_ORDER[@]}"; do
    print_block "$name" "${TERM_COLORS_ANSI[$name]}"
  done
}

print_accents() {
  printf '\nAccents\n'
  local name
  for name in "${TERM_COLORS_ACCENT_ORDER[@]}"; do
    print_block "$name" "${TERM_COLORS_ACCENTS[$name]}"
  done
}

if [[ $# -gt 1 ]]; then
  usage >&2
  exit 2
fi

mode="${1:-all}"
case "$mode" in
  all)
    print_ui
    print_ansi
    print_accents
    ;;
  ui)
    print_ui
    ;;
  ansi)
    print_ansi
    ;;
  accents)
    print_accents
    ;;
  -h|--help)
    usage
    ;;
  *)
    printf 'unknown mode: %s\n' "$mode" >&2
    usage >&2
    exit 2
    ;;
esac
