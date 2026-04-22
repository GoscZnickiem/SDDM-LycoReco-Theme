#!/bin/bash

set -euo pipefail

readonly THEME_NAME="sddm-lycoreco-theme"
readonly THEMES_DIR="/usr/share/sddm/themes"
readonly DST="$THEMES_DIR/$THEME_NAME"

spin() {
    local title="$1"; shift
    if command -v gum &>/dev/null; then
        gum spin --spinner="dot" --title="$title" -- "$@"
    else
        echo "$title"; "$@"
    fi
}

[[ -d "$DST" ]] && sudo rm -rf "$DST"
sudo mkdir -p "$DST"
spin "Installing theme files..." sudo cp -r . "$DST"/
