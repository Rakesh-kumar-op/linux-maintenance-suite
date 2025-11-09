#!/bin/bash

# --- cleanup.sh (macOS Version) ---
# Objective: Script to perform system updates and cleanup using Homebrew.

echo "Starting system update and cleanup..."

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "ERROR: Homebrew (brew) not found." >&2
    echo "This script requires Homebrew to manage packages on macOS." >&2
    echo "Please install it from https://brew.sh/" >&2
    exit 1
fi

# Update Homebrew formulae
echo "Updating Homebrew..."
brew update

# Upgrade installed packages
echo "Upgrading packages... This may take a moment."
brew upgrade

# Clean up old versions
echo "Cleaning up old package versions..."
brew cleanup

echo "System update and cleanup finished successfully."