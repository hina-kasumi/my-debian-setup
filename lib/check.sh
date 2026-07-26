#!/bin/bash

package_installed() {
  dpkg -s "$1" &> /dev/null
}

command_exists() {
  command -v "$1" &> /dev/null
}

is_root() {
  [ "$EUID" -eq 0 ]
}
