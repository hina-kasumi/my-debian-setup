#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/log.sh"
source "$(dirname "${BASH_SOURCE[0]}")/check.sh"

require_root() {
  if ! is_root; then
    error "This script must be run as root. Try: sudo $0"
  fi
}

install_packages() {
  local to_install=()

  for pkg in "$@"; do
    if package_installed "$pkg"; then
      log "$pkg is already installed, skipping."
    else
      to_install+=("$pkg")
    fi
  done

  if [ "${#to_install[@]}" -eq 0 ]; then
    return 0
  fi

  log "Installing packages: ${to_install[*]}"
  apt update
  apt install -y "${to_install[@]}"
}

backup_file() {
  local file="$1"
  local backup="${file}.bak"

  if [ -f "$backup" ]; then
    warn "Backup already exists at $backup, skipping."
    return 0
  fi

  log "Backing up $file to $backup"
  cp "$file" "$backup"
}

confirm() {
  local prompt="${1:-Continue?} [y/N] "
  local answer

  read -r -p "$prompt" answer
  [[ "$answer" =~ ^[Yy]$ ]]
}
