#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

install_tools_from_uv() {
  if ! command_exists uv; then
    warn "uv is not installed, skipping tools installation."
    return
  fi

  if [ "${#TOOLS_TO_INSTALL_FROM_UV[@]}" -eq 0 ]; then
    return
  fi

  for tool in "${TOOLS_TO_INSTALL_FROM_UV[@]}"; do
    local tool_name="${tool%%\[*}"

    if uv tool list | grep -qw "$tool_name"; then
      log "$tool_name is already installed via uv."
    else
      log "Installing $tool via uv..."
      uv tool install "$tool"
    fi
  done
}

install_tools_from_uv
