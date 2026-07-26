#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"

require_root

log "Checking sudo package..."

# Check if sudo is installed, if not, install it
if command_exists sudo; then
  log "sudo is already installed."
else
  install_packages sudo
fi


if [ "$#" -eq 0 ]; then
  error "Usage: $0 <username> [username...]"
fi

for user in "$@"; do
  if ! id "$user" &> /dev/null; then
    warn "User '$user' does not exist, skipping."
    continue
  fi

  if id -nG "$user" | grep -qw sudo; then
    log "$user is already in the sudo group."
  else
    log "Adding $user to the sudo group..."
    usermod -aG sudo "$user"
  fi
done

log "Done. Affected users need to log out and back in for group changes to take effect."
