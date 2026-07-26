#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

require_root

log "Installing packages..."
install_packages git curl zsh

if [ "${#USERS_USE_ZSH[@]}" -eq 0 ]; then
  warn "No users configured for ZSH. Set USERS_USE_ZSH in config.sh."
  exit 0
fi

zsh_path="$(command -v zsh)"

setup_zsh_for_user() {
  local user="$1"
  local home

  if ! id "$user" &> /dev/null; then
    warn "User '$user' does not exist, skipping."
    return
  fi

  home=$(getent passwd "$user" | cut -d: -f6)

  log "Setting up ZSH for $user..."

  if [ ! -d "$home/.oh-my-zsh" ]; then
    log "Installing Oh My ZSH for $user..."
    sudo -u "$user" -H env RUNZSH=no CHSH=no sh -c \
      "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  fi

  local zsh_custom="$home/.oh-my-zsh/custom"

  local plugins=(
    "zsh-users/zsh-autosuggestions"
    "zsh-users/zsh-syntax-highlighting"
    "zdharma-continuum/fast-syntax-highlighting"
    "marlonrichert/zsh-autocomplete"
  )

  for plugin in "${plugins[@]}"; do
    local name
    name=$(basename "$plugin")

    if [ ! -d "$zsh_custom/plugins/$name" ]; then
      log "Installing $name for $user..."
      sudo -u "$user" git clone "https://github.com/$plugin.git" "$zsh_custom/plugins/$name"
    fi
  done

  sudo -u "$user" sed -i '/^plugins=/c\plugins=(git zsh-autosuggestions zsh-syntax-highlighting fast-syntax-highlighting zsh-autocomplete)' "$home/.zshrc"
  sudo -u "$user" sed -i "s/^ZSH_THEME=.*/ZSH_THEME=\"$ZSH_THEME\"/" "$home/.zshrc"

  local current_shell
  current_shell=$(getent passwd "$user" | cut -d: -f7)

  if [ "$current_shell" = "$zsh_path" ]; then
    log "$user is already using zsh."
  else
    log "Setting default shell to zsh for $user..."
    chsh -s "$zsh_path" "$user"
  fi

  log "ZSH setup complete for $user."
}

for user in "${USERS_USE_ZSH[@]}"; do
  setup_zsh_for_user "$user"
done

log "Done!"
log "Affected users should restart terminal or run: exec zsh"
