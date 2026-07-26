#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

require_root

log "Installing Virt-Manager..."
# Install virt-manager
install_packages "virt-manager"

log "Virt-Manager installed successfully."