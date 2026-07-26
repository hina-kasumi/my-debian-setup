#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"

require_root

CODENAME="trixie"
SOURCES_FILE="/etc/apt/sources.list"

ACTUAL_CODENAME="$(. /etc/os-release && echo "$VERSION_CODENAME")"

if [ "$ACTUAL_CODENAME" != "$CODENAME" ]; then
  warn "Detected Debian codename '$ACTUAL_CODENAME', but this script targets '$CODENAME'."
  if ! confirm "Continue and overwrite sources.list with '$CODENAME' repositories anyway?"; then
    error "Aborted: OS codename mismatch."
  fi
fi

if [ -f "${SOURCES_FILE}.bak" ]; then
  warn "Backup of sources.list already exists at ${SOURCES_FILE}.bak, skipping rewrite."
else
  log "Backing up current sources.list..."
  cp "$SOURCES_FILE" "${SOURCES_FILE}.bak"

  log "Writing new Debian repositories..."

  cat > "$SOURCES_FILE" <<EOF
deb http://deb.debian.org/debian $CODENAME main contrib non-free non-free-firmware
deb-src http://deb.debian.org/debian $CODENAME main contrib non-free non-free-firmware

deb http://security.debian.org/debian-security ${CODENAME}-security main contrib non-free non-free-firmware
deb-src http://security.debian.org/debian-security ${CODENAME}-security main contrib non-free non-free-firmware

deb http://deb.debian.org/debian $CODENAME-updates main contrib non-free non-free-firmware
deb-src http://deb.debian.org/debian $CODENAME-updates main contrib non-free non-free-firmware
EOF
fi

log "Updating package lists..."
apt update

log "Upgrading installed packages..."
apt upgrade -y

log "Cleaning up..."
apt autoremove -y

log "Done! Your system is now using the new Debian repositories."