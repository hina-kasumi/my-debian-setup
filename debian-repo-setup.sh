#!/bin/bash

set -e

# Check if the script is run as root
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root"
  exit 1
fi

CODENAME="trixie"
SOURCES_FILE="/etc/apt/sources.list"

# If the sources.list.bak already exists, it means the script has been run before
if [ -f "${SOURCES_FILE}.bak" ]; then
  echo "Backup of sources.list already exists. Please check ${SOURCES_FILE}.bak before proceeding."
  exit 0
fi

echo "Backing up current sources.list..."
cp "$SOURCES_FILE" "${SOURCES_FILE}.bak"

echo "Writing new Debian repositories..."

cat > "$SOURCES_FILE" <<EOF
deb http://deb.debian.org/debian $CODENAME main contrib non-free non-free-firmware
deb-src http://deb.debian.org/debian $CODENAME main contrib non-free non-free-firmware

deb http://security.debian.org/debian-security ${CODENAME}-security main contrib non-free non-free-firmware
deb-src http://security.debian.org/debian-security ${CODENAME}-security main contrib non-free non-free-firmware

deb http://deb.debian.org/debian $CODENAME-updates main contrib non-free non-free-firmware
deb-src http://deb.debian.org/debian $CODENAME-updates main contrib non-free non-free-firmware
EOF

echo "Updating package lists..."
apt update

echo "Done!"