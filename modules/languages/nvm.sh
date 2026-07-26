#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

install_nvm() {
  if [ -d "$HOME/.nvm" ]; then
    log "NVM is already installed."
  else
    log "Installing NVM..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/${NVM_VERSION}/install.sh | bash
    log "NVM installation completed."
  fi

  \. "$HOME/.nvm/nvm.sh"
}

install_node() {
  if command_exists node; then
    log "Node.js is already installed."
  else
    log "Installing Node.js..."
    nvm install ${NODE_VERSION}
    nvm use ${NODE_VERSION}
    log "Node.js installation completed."
    log "Installed Node.js version: $(node -v)"
    log "Installed npm version: $(npm -v)"
  fi
}

install_nvm
install_node