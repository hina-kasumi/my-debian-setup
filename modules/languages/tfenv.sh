#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

install_tfenv() {
    if command_exists tfenv; then
        log "tfenv is already installed."
    else
        log "Installing tfenv..."
        brew install tfenv
        echo 'export PATH="$HOME/.tfenv/bin:$PATH"' >> ~/.zshrc
        log "tfenv installation completed."  
    fi
}

install_terraform() {
    if command_exists terraform; then
        log "Terraform is already installed."
    else
        log "Installing Terraform..."
        tfenv install latest
        tfenv use latest
        terraform -install-autocomplete
        log "Terraform installation completed."
    fi
}

install_tfenv
install_terraform