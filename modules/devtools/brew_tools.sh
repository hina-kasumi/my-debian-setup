#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

install_tools_from_brew() {
    if ! command_exists brew; then
        warn "brew is not installed, skipping tools installation."
        return
    fi
    
    if [ "${#TOOLS_TO_INSTALL_FROM_BREW[@]}" -eq 0 ]; then
        return
    fi
    
    for tool in "${TOOLS_TO_INSTALL_FROM_BREW[@]}"; do
        local tool_name="${tool##*/}"

        if brew list --formula | grep -qw "$tool_name"; then
            log "$tool_name is already installed via brew."
        else
            log "Installing $tool via brew..."
            brew install "$tool"
        fi
    done
}

install_tools_from_brew