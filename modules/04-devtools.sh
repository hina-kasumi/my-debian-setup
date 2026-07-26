#!/bin/bash

set -e

source "$(dirname "$0")/../lib/common.sh"

DEVTOOLS_DIR="$(dirname "$0")/devtools"

bash "$DEVTOOLS_DIR/git.sh"
bash "$DEVTOOLS_DIR/direnv.sh"
bash "$DEVTOOLS_DIR/uv_tools.sh"
bash "$DEVTOOLS_DIR/brew_tools.sh"
