#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

require_root

if [ "${#APPS_TO_INSTALL_FROM_FLATPAK[@]}" -eq 0 ]; then
  log "No Flatpak apps configured to install."
  exit 0
fi

for app in "${APPS_TO_INSTALL_FROM_FLATPAK[@]}"; do
  if flatpak info "$app" &> /dev/null; then
    log "$app is already installed."
  else
    log "Installing $app from Flathub..."
    flatpak install -y flathub "$app"
  fi
done

log "Done installing Flatpak apps."
