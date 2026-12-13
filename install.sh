#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME_SRC="${SCRIPT_DIR}/theme/breeze-transparent"
DATA_DIR="${XDG_DATA_HOME:-${HOME}/.local/share}/plasma/desktoptheme"
THEME_DST="${DATA_DIR}/breeze-transparent"
CACHE_FILE="${XDG_CACHE_HOME:-${HOME}/.cache}/plasma_theme_breeze-transparent.kcache"

if [[ ! -d "${THEME_SRC}" ]]; then
    echo "Error: no se encuentra el directorio del tema en ${THEME_SRC}" >&2
    exit 1
fi

mkdir -p "${DATA_DIR}"
rm -rf "${THEME_DST}"
cp -a "${THEME_SRC}" "${THEME_DST}"

kwriteconfig6 --file plasmarc --group Theme --key name breeze-transparent
rm -f "${CACHE_FILE}"

systemctl --user restart plasma-plasmashell.service
echo "Tema 'breeze-transparent' instalado y aplicado."
