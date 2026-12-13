#!/usr/bin/env bash
set -euo pipefail

THEME_DST="${XDG_DATA_HOME:-${HOME}/.local/share}/plasma/desktoptheme/breeze-transparent"
CACHE_FILE="${XDG_CACHE_HOME:-${HOME}/.cache}/plasma_theme_breeze-transparent.kcache"

kwriteconfig6 --file plasmarc --group Theme --key name default
rm -rf "${THEME_DST}"
rm -f "${CACHE_FILE}"

systemctl --user restart plasma-plasmashell.service
echo "Tema 'breeze-transparent' desinstalado; restaurado el tema Breeze por defecto."
