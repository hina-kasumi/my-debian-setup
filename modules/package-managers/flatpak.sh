#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"

require_root

log "Checking Flatpak installation..."

install_packages flatpak

log "Adding Flathub remote..."

if flatpak remote-list | grep -qw flathub; then
  log "Flathub remote is already added."
else
  flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
  log "Flathub remote added."
fi

log "Which desktop environment are you using?"
echo "  1) GNOME (installs gnome-software-plugin-flatpak)"
echo "  2) KDE Plasma (installs plasma-discover-backend-flatpak)"
echo "  3) Both"
echo "  4) None / skip"
read -r -p "Select [1-4]: " de_choice

case "$de_choice" in
  1)
    install_packages gnome-software-plugin-flatpak
    ;;
  2)
    install_packages plasma-discover-backend-flatpak
    ;;
  3)
    install_packages gnome-software-plugin-flatpak plasma-discover-backend-flatpak
    ;;
  4)
    log "Skipping desktop store plugin installation."
    ;;
  *)
    warn "Invalid choice, skipping desktop store plugin installation."
    ;;
esac
