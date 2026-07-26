#!/bin/bash

set -e

source "$(dirname "$0")/../lib/common.sh"

require_root

GUI_APPS_DIR="$(dirname "$0")/gui-apps"

bash "$GUI_APPS_DIR/time-shift.sh"
bash "$GUI_APPS_DIR/vscode.sh"
bash "$GUI_APPS_DIR/apps_from_flatpak.sh"
bash "$GUI_APPS_DIR/fcitx5.sh"
bash "$GUI_APPS_DIR/virt-manager.sh"

