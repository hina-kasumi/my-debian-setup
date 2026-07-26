#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

log "Configuring Git global settings..."

git config --global init.defaultBranch main
git config --global user.name "$GIT_USER_NAME"
git config --global user.email "$GIT_USER_EMAIL"

#Check if ssh key exists, if not generate one
generate_ssh_key() {
    local keygen_algorithm="$1"
    local file_path="$HOME/.ssh/id_$keygen_algorithm"

    if [ ! -f "$file_path" ]; then
        log "SSH key not found. Generating a new SSH key..."
        ssh-keygen -t $keygen_algorithm -C "$GIT_USER_EMAIL"
        
        log "SSH key generated. Please add the following public key to your GitHub, GitLab account:"
        cat "$file_path.pub"
    else
        log "SSH key already exists."
    fi
}

generate_ssh_key "ed25519"
