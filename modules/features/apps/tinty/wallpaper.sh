#!/usr/bin/env bash
set -euo pipefail

command -v noctalia >/dev/null 2>&1 || exit 0

slug="$(printf '%s' "${TINTY_SCHEME_SLUG:-}" | tr '[:upper:]' '[:lower:]')"
[ -n "$slug" ] || exit 0

assets_dir="${XDG_CONFIG_HOME:-$HOME/.config}/tinted-theming/tinty/assets"
for dir in "$assets_dir"/*; do
  [ -d "$dir" ] || continue
  family="$(basename "$dir" | tr '[:upper:]' '[:lower:]')"
  case "$slug" in
    *"$family"*)
      for img in "$dir"/default.*; do
        if [ -f "$img" ]; then
          noctalia msg wallpaper-set "$img" >/dev/null 2>&1 || true
          exit 0
        fi
      done
      ;;
  esac
done
