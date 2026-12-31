#!/usr/bin/env bash
set -euo pipefail

command -v noctalia >/dev/null 2>&1 || exit 0

if [ "${1:-}" = "--wait" ]; then
  for _ in $(seq 1 40); do
    noctalia msg status >/dev/null 2>&1 && break
    sleep 0.25
  done
fi

raw_slug="${TINTY_SCHEME_SLUG:-}"
if [ -z "$raw_slug" ] && command -v tinty >/dev/null 2>&1; then
  raw_slug="$(tinty current 2>/dev/null || true)"
fi

slug="$(printf '%s' "$raw_slug" | tr '[:upper:]' '[:lower:]')"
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
