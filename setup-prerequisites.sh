#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/lib/common.sh"
source "$SCRIPT_DIR/config.sh"

require_root

bash "$SCRIPT_DIR/modules/00-system.sh" "${SUDO_USERS[@]}"
bash "$SCRIPT_DIR/modules/01-shell.sh"
bash "$SCRIPT_DIR/modules/02-package-managers.sh"

if confirm "Setup complete. Reboot now?"; then
  log "Rebooting..."
  reboot
else
  log "Please reboot later to apply all changes."
fi
