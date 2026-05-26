#!/bin/bash

set -e #Exit on error

print_section() {
  echo "=================================="
  echo " $1"
  echo "=================================="
}

# Check if the script is run as root
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root"
  exit 1
fi

# Install timeshift
print_section "Install Timeshift and create snapshot"
apt update
apt install -y timeshift

echo "Open Timeshift setup"
timeshift-launcher

echo ""
print_section "Done"

# Wait for user to create snapshot
read -p "Press ENTER after creating first snapshot..."
timeshift --create --comments "before-apps" --tags D


# Install Applications
print_section "Install Vim, Git, and Curl"
apt install -y vim git curl fcitx5-bamboo virt-manager

print_section "Done"



#Install vs-code
print_section "Install Visual Studio Code"
echo "code code/add-microsoft-repo boolean true" | debconf-set-selections
apt install wget gpg &&
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor -o /usr/share/keyrings/microsoft.gpg

bash -c 'cat > /etc/apt/sources.list.d/vscode.sources <<EOF
Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64,arm64,armhf
Signed-By: /usr/share/keyrings/microsoft.gpg
EOF'
apt update && apt install code -y
print_section "Done"


# Install Flatpak
print_section "Install Flatpak"
apt install -y flatpak

USER_DE=''

read -p "Are you using KDE? (y/n): " using_kde

if [[ "$using_kde" =~ ^[Yy]$ ]]; then
    USER_DE='kde'

    print_section "Install Flatpak desktop integration for KDE"
    apt install -y plasma-discover-backend-flatpak

else
    read -p "Are you using GNOME? (y/n): " using_gnome

    if [[ "$using_gnome" =~ ^[Yy]$ ]]; then
        USER_DE='gnome'

        print_section "Install Flatpak desktop integration for GNOME"
        apt install -y gnome-software-plugin-flatpak
    fi
fi

if [ -z "$USER_DE" ]; then
    echo "No desktop environment selected. Skipping desktop integration."
fi

print_section "Add Flathub"

flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

print_section "Done"

print_section "Install Microsoft Edge and Bruno"
flatpak install flathub com.microsoft.Edge
flatpak install flathub com.usebruno.Bruno

print_section "Done"