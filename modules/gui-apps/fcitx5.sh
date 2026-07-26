#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

require_root

log "Installing Fcitx5..."
install_packages "fcitx5-bamboo"

log "Fcitx5 installed successfully."