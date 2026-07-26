#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

require_root

log "Installing TimeShift..."

install_packages "timeshift"

log "TimeShift installed successfully."