#!/bin/bash


# Users to add to the sudo group. Edit this list before running setup.sh.
SUDO_USERS=("maomao")  # Add your username(s) here
BREW_USERS=("${SUDO_USERS[@]}")  # Specify the username for Homebrew installation


ZSH_THEME="tjkirch"  # Default theme for ZSH. You can change this to your preferred theme.
USERS_USE_ZSH=("${SUDO_USERS[@]}")  # Add usernames of users who should use ZSH here



NVM_VERSION="v0.40.6"  # Specify the NVM version to install
NODE_VERSION="24"  # Specify the Node.js version to install

JAVA_VERSION="21.0.11-tem"  # Specify the Java version to install
GRADLE_VERSION=""  # Specify the Gradle version to install (leave empty for the latest version)
MAVEN_VERSION=""  # Specify the Maven version to install (leave empty for the latest version)



GIT_USER_NAME="HinaKasumi"  # Replace with your Git username
GIT_USER_EMAIL="nguyenhaihieu89@gmail.com"  # Replace with your Git email


TOOLS_TO_INSTALL_FROM_UV=("harlequin[postgres]")
TOOLS_TO_INSTALL_FROM_BREW=("xo/xo/usql" "neovim")


APPS_TO_INSTALL_FROM_FLATPAK=(
    "com.microsoft.Edge"
    "com.usebruno.Bruno"
    "org.mozilla.thunderbird_esr"
)
