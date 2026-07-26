#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

require_root

log "Installing VS Code..."

echo "code code/add-microsoft-repo boolean true" | debconf-set-selections
install_packages wget gpg

wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor -o /usr/share/keyrings/microsoft.gpg

bash -c 'cat > /etc/apt/sources.list.d/vscode.sources <<EOF
Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64,arm64,armhf
Signed-By: /usr/share/keyrings/microsoft.gpg
EOF'

install_packages "code"
log "Visual Studio Code installed successfully."