#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

install_uv() {
  if command_exists uv; then
    log "uv is already installed."
  else
    log "Installing uv..."
    brew install uv
    log "uv installation completed."
  fi
}

auto_autocompletion_uv() {
  local zshrc="$HOME/.zshrc"

  if [ ! -f "$zshrc" ]; then
    warn "$zshrc not found, skipping uv autocompletion setup."
    return
  fi

  if grep -q "uv generate-shell-completion" "$zshrc"; then
    log "uv autocompletion already configured."
    return
  fi

  log "Adding uv autocompletion to $zshrc..."
  {
    echo ''
    echo '# uv shell completion'
    echo 'eval "$(uv generate-shell-completion zsh)"'
    echo 'eval "$(uvx --generate-shell-completion zsh)"'
  } >> "$zshrc"
}

install_uv
auto_autocompletion_uv
