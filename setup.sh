#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/lib/common.sh"
source "$SCRIPT_DIR/config.sh"

bash "$SCRIPT_DIR/modules/package-managers/brew.sh"
bash "$SCRIPT_DIR/modules/03-languages.sh"
bash "$SCRIPT_DIR/modules/04-devtools.sh"
sudo bash "$SCRIPT_DIR/modules/05-gui-apps.sh"
