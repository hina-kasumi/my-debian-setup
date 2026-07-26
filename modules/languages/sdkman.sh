#!/bin/bash

set -e

source "$(dirname "$0")/../../lib/common.sh"
source "$(dirname "$0")/../../config.sh"

install_sdkman() {
    if [ -d "$HOME/.sdkman" ]; then
        log "sdkman is already installed."
    else
        log "Installing sdkman..."
        curl -s "https://get.sdkman.io" | zsh
        log "sdkman installation completed."
    fi

    source "$HOME/.sdkman/bin/sdkman-init.sh"
}

install_java() {
    if command_exists java; then
        log "Java is already installed."
    else
        log "Installing Java..."
        sdk install java ${JAVA_VERSION}
        log "Java installation completed."
    fi
}

install_gradle() {
    if command_exists gradle; then
        log "Gradle is already installed."
    else
        log "Installing Gradle..."
        sdk install gradle ${GRADLE_VERSION}
        log "Gradle installation completed."
    fi
}

install_maven() {
    if command_exists maven; then
        log "Maven is already installed."
    else
        log "Installing Maven..."
        sdk install maven ${MAVEN_VERSION}
        log "Maven installation completed."
    fi
}

install_sdkman
install_java
install_gradle
install_maven