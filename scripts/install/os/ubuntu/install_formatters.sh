#!/bin/bash

# Exit immediately if a command exits with a non-zero status.
set -e

echo "--- Updating package list ---"
sudo apt-get update -y

echo "\n--- Checking for Node.js and npm ---"
if ! command -v npm &> /dev/null; then
    echo "npm not found. Installing Node.js and npm..."
    sudo apt-get install -y nodejs npm
else
    echo "Node.js and npm are already installed."
fi

# Refresh sudo timestamp
sudo -v

echo "\n--- Installing Tools via npm ---"

echo "Installing/Updating Prettier globally..."
sudo npm install -g prettier

echo "Installing/Updating markdownlint-cli globally..."
sudo npm install -g markdownlint-cli

echo "\n--- Installation Complete ---"
echo "Prettier and markdownlint-cli are ready to use."
echo "Please restart your terminal or run 'source ~/.bashrc' to apply changes."
