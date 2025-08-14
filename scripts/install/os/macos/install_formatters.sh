#!/bin/bash

# Exit immediately if a command exits with a non-zero status.
set -e

echo "--- Checking for Homebrew ---"
if ! command -v brew &> /dev/null; then
    echo "Homebrew not found. Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    echo "Homebrew is already installed."
fi

echo "\n--- Updating Homebrew ---"
brew update

echo "\n--- Installing Tools ---"

if brew list prettier &>/dev/null; then
    echo "Prettier is already installed. Upgrading..."
    brew upgrade prettier
else
    echo "Installing Prettier..."
    brew install prettier
fi

if brew list markdownlint-cli &>/dev/null; then
    echo "markdownlint-cli is already installed. Upgrading..."
    brew upgrade markdownlint-cli
else
    echo "Installing markdownlint-cli..."
    brew install markdownlint-cli
fi

echo "\n--- Installation Complete ---"
echo "Prettier and markdownlint-cli are ready to use."
