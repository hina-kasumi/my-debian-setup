#!/bin/bash

set -e

print_section() {
	echo "=================================="
	echo " $1"
	echo "=================================="
}

# Directory where this script lives
BASE_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

# Default ordered list of setup scripts (relative to BASE_DIR)
SCRIPTS=(
	"debian-repo-setup.sh"
	"code-env-setup.sh"
	"zsh-setup.sh"
	"install-apps.sh"
)

usage() {
	cat <<EOF
Usage: $0 [all|list|SCRIPT ...]

Commands:
	all        Run all setup scripts in order (default)
	list       Show available setup scripts
	SCRIPT     One or more script filenames to run (must exist in this folder)

Examples:
	$0 all
	$0 install-apps.sh zsh-setup.sh
EOF
}

if [[ "$1" == "-h" ]] || [[ "$1" == "--help" ]]; then
	usage
	exit 0
fi

# Ensure running as root since many setup scripts require it
if [ "$EUID" -ne 0 ]; then
	echo "Please run as root"
	exit 1
fi

if [ "$#" -eq 0 ] || [ "$1" == "all" ]; then
	TO_RUN=("${SCRIPTS[@]}")
elif [ "$1" == "list" ]; then
	printf "%s\n" "${SCRIPTS[@]}"
	exit 0
else
	TO_RUN=("$@")
fi

for scr in "${TO_RUN[@]}"; do
	src_path="$BASE_DIR/$scr"
	if [ ! -f "$src_path" ]; then
		echo "Skipping: $scr (not found at $src_path)"
		continue
	fi

	print_section "Running: $scr"
	# Make executable if necessary
	if [ ! -x "$src_path" ]; then
		chmod +x "$src_path" || true
	fi

	"$src_path"
	rc=$?
	if [ $rc -ne 0 ]; then
		echo "Script $scr exited with code $rc. Stopping."
		exit $rc
	fi
done

print_section "All requested setup scripts completed"

exit 0
