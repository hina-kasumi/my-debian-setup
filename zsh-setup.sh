#!/bin/bash

set -e #Exit on error

theme="tjkirch" #Default theme


# Install required packages
echo "Installing packages..."
sudo apt update
sudo apt install -y git curl zsh

# Install Oh My ZSH
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "Installing Oh My ZSH..."
    RUNZSH=no CHSH=no sh -c \
    "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# Define custom dir
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

# Install plugins
plugins=(
    "zsh-users/zsh-autosuggestions"
    "zsh-users/zsh-syntax-highlighting"
    "zdharma-continuum/fast-syntax-highlighting"
    "marlonrichert/zsh-autocomplete"
)

for plugin in "${plugins[@]}"; do
    name=$(basename "$plugin")

    if [ ! -d "$ZSH_CUSTOM/plugins/$name" ]; then
        echo "Installing $name..."
        git clone "https://github.com/$plugin.git" \
            "$ZSH_CUSTOM/plugins/$name"
    fi
done

# Configure zshrc
sed -i '/^plugins=/c\plugins=(git zsh-autosuggestions zsh-syntax-highlighting fast-syntax-highlighting zsh-autocomplete)' ~/.zshrc
sed -i "s/^ZSH_THEME=.*/ZSH_THEME=\"$theme\"/" ~/.zshrc

# Set default shell
chsh -s "$(which zsh)"

echo "Done!"
echo "Restart terminal or run: exec zsh"