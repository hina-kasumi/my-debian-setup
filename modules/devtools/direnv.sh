#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

if ! command_exists direnv; then
    brew install direnv
    echo 'eval "$(direnv hook zsh)"' >> ~/.zshrc
    log "direnv configured for ZSH."
else
    log "direnv is already installed."
fi
