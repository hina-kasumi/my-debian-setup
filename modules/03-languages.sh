#!/bin/bash

set -e

source "$(dirname "$0")/../lib/common.sh"

LANGUAGES_DIR="$(dirname "$0")/languages"

bash "$LANGUAGES_DIR/uv.sh"
bash "$LANGUAGES_DIR/sdkman.sh"
bash "$LANGUAGES_DIR/nvm.sh"
bash "$LANGUAGES_DIR/tfenv.sh"