#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"

log "Checking Homebrew installation..."

package_name="brew"

if command_exists "$package_name"; then
  log "Homebrew is already installed."
else
  log "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' >> ~/.zshrc
  log "Homebrew installation completed."
fi