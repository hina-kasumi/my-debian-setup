#!/bin/bash

set -e

source "$(dirname "$0")/../lib/common.sh"

require_root

SHELLS_DIR="$(dirname "$0")/shells"

bash "$SHELLS_DIR/zsh.sh"
