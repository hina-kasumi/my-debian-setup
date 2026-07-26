#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"

require_root

install_packages curl git vim tar unzip wget