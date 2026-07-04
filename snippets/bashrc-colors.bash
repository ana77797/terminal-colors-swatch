# shellcheck shell=bash
# Optional entry for ~/.bashrc. Adjust the path after cloning the repo.

TERMINAL_COLORS_HOME="${TERMINAL_COLORS_HOME:-$HOME/.config/terminal-colors}"

if [[ -r "${TERMINAL_COLORS_HOME}/bash/colors.sh" ]]; then
  # shellcheck source=/dev/null
  source "${TERMINAL_COLORS_HOME}/bash/colors.sh"
fi

swatch() {
  "${TERMINAL_COLORS_HOME}/bin/swatch.sh" "$@"
}
