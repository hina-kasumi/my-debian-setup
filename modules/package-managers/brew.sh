#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

install_brew_for_user() {
  local user="$1"
  local home

  if ! id "$user" &> /dev/null; then
    warn "User '$user' does not exist, skipping."
    return
  fi

  home=$(getent passwd "$user" | cut -d: -f6)

  log "Checking Homebrew installation for $user..."

  if sudo -u "$user" command -v brew &> /dev/null; then
    log "Homebrew is already installed for $user."
  else
    log "Installing Homebrew for $user..."
    sudo -u "$user" -H /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    sudo -u "$user" bash -c "echo 'eval \"\$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)\"' >> '$home/.zshrc'"
    log "Homebrew installation completed for $user."
  fi
}

install_brew_for_self() {
  log "Checking Homebrew installation..."

  if command_exists brew; then
    log "Homebrew is already installed."
  else
    log "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    echo 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' >> ~/.zshrc
    log "Homebrew installation completed."
  fi
}

if is_root; then
  if [ "${#BREW_USERS[@]}" -eq 0 ]; then
    error "Running as root. Set BREW_USERS in config.sh to the target username(s)."
  fi

  for user in "${BREW_USERS[@]}"; do
    install_brew_for_user "$user"
  done
else
  install_brew_for_self
fi
