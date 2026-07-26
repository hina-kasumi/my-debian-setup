#!/bin/bash

set -e

source "$(dirname "$0")/../lib/common.sh"

require_root

PACKAGE_MANAGERS_DIR="$(dirname "$0")/package-managers"

bash "$PACKAGE_MANAGERS_DIR/flatpak.sh"
