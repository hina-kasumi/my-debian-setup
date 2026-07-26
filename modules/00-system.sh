#!/bin/bash

set -e

source "$(dirname "$0")/../lib/common.sh"

require_root

SYSTEMS_DIR="$(dirname "$0")/systems"

SUDO_TARGET_USERS=("$@")

if [ "${#SUDO_TARGET_USERS[@]}" -eq 0 ]; then
  if [ -z "$SUDO_USER" ]; then
    error "No users specified. Pass usernames as arguments or run with: sudo $0"
  fi
  SUDO_TARGET_USERS=("$SUDO_USER")
fi

bash "$SYSTEMS_DIR/configure_apt_sources.sh"
bash "$SYSTEMS_DIR/install_bootstrap_packages.sh"
bash "$SYSTEMS_DIR/setup_sudo.sh" "${SUDO_TARGET_USERS[@]}"

