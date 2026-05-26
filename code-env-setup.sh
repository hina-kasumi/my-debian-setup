#!/bin/bash

set -e #Exit on error

# Install required packages
echo "Installing packages..."
sudo apt update
sudo apt install -y git curl

export NVM_DIR="$HOME/.nvm"
if [ -s "$NVM_DIR/nvm.sh" ]; then
    source "$NVM_DIR/nvm.sh"
    if command -v nvm >/dev/null 2>&1; then
        echo "NVM is installed"
    fi
else
    echo "NVM is NOT installed"
    read -p "Do you want to install NVM and Node.js? (y/n): " install_nvm
    if [[ "$install_nvm" = "y" ]]; then
        echo "========== NVM CONFIG =========="

        read -p "Enter NVM version: " nvm_version
        if [ -z "$nvm_version" ]; then
            echo "NVM version is required!"
            exit 1
        fi

        echo ""
        echo "========== INSTALLING =========="
        # Download and install nvm:
        curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v$nvm_version/install.sh | bash

        \. "$HOME/.nvm/nvm.sh"

        echo "Installed nvm version: $(nvm --version)"
    else
        echo "Skipping NVM and Node.js installation."
    fi
fi

if command -v node >/dev/null 2>&1; then
    echo "Node.js installed: $(node -v)"
else
    echo "Node.js is NOT installed"

    read -p "Do you want to install Node.js? (y/n): " install_node
    if [[ "$install_node" = "y" ]]; then
        echo "========== NODE.JS CONFIG =========="
        read -p "Enter Node.js version: " node_version
        if [ -z "$node_version" ]; then
            echo "Node.js version is required!"
            exit 1
        fi

        echo ""
        echo "========== INSTALLING =========="
        nvm install $node_version
        nvm use $node_version

        echo "Installed Node.js version: $(node -v)"
        echo "Installed npm version: $(npm -v)"
    fi
fi




# Check sdkman is installed
if [ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]; then
    source "$HOME/.sdkman/bin/sdkman-init.sh"
    if command -v sdk >/dev/null 2>&1; then
        echo "SDKMAN is installed"
    fi
else
    echo "SDKMAN is NOT installed"
    read -p "Do you want to install SDKMAN and Java, Gradle, Maven? (y/n): " install_sdkman
    if [[ "$install_sdkman" = "y" ]]; then
        echo "========== INSTALLING =========="

        # Install java, gradle and maven with sdkman
        curl -s "https://get.sdkman.io" | bash
        source "$HOME/.sdkman/bin/sdkman-init.sh" # Load sdkman into the current shell session

        echo "Installed SDKMAN version: $(sdk version)"

        if command -v sdk >/dev/null 2>&1; then
            echo "SDKMAN is installed"
        else
            echo "SDKMAN installation failed"
            exit 1
        fi
    fi
fi


if command -v java >/dev/null 2>&1; then
    echo "Java installed: $(java -version 2>&1 | head -n 1)"
else
    read -p "Java is NOT installed. Do you want to install Java? (y/n): " install_java
    if [[ "$install_java" = "y" ]]; then
        echo "========== JAVA, GRADLE, MAVEN CONFIG =========="

        read -p "Enter JDK version: " jdk_version
        if [ -z "$jdk_version" ]; then
            echo "JDK version is required!"
            exit 1
        fi

        echo "========== INSTALLING =========="
        sdk install java $jdk_version
        echo "Installed JDK version: $(java -version 2>&1 | head -n 1)"


        # Check if gradle and maven are installed
        if command -v gradle >/dev/null 2>&1; then
            echo "Gradle installed: $(gradle -v | grep 'Gradle' | awk '{print $2}')"
        else
            echo "Gradle is NOT installed"
            read -p "Enter Gradle version (default: latest): " gradle_version
            gradle_version=${gradle_version}
            sdk install gradle $gradle_version
            echo "Installed Gradle version: $(gradle -v | grep 'Gradle' | awk '{print $2}')"
        fi


        if command -v mvn >/dev/null 2>&1; then
            echo "Maven installed: $(mvn -v | grep 'Apache Maven' | awk '{print $3}')"
        else
            echo "Maven is NOT installed"
            read -p "Enter Maven version (default: latest): " maven_version
            maven_version=${maven_version}
            sdk install maven $maven_version
            echo "Installed Maven version: $(mvn -v | grep 'Apache Maven' | awk '{print $3}')"
        fi
    fi
fi