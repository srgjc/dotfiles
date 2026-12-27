#!/usr/bin/env bash

set -euo pipefail

# Check if zsh is installed
if ! command -v zsh >/dev/null 2>&1; then
    echo "Error: zsh is not installed."
    echo "Install it first using your package manager."
    exit 1
fi

# Get the absolute path to zsh
ZSH_PATH="$(command -v zsh)"

# Ensure zsh is listed in /etc/shells
if ! grep -Fxq "$ZSH_PATH" /etc/shells; then
    echo "Error: $ZSH_PATH is not listed in /etc/shells."
    echo "Ask your administrator to add it."
    exit 1
fi

# Check current default shell
CURRENT_SHELL="$(getent passwd "$USER" | cut -d: -f7)"

if [[ "$CURRENT_SHELL" == "$ZSH_PATH" ]]; then
    echo "Zsh is already your default shell."
    exit 0
fi

# Change default login shell
echo "Changing default shell from $CURRENT_SHELL to $ZSH_PATH..."

chsh -s "$ZSH_PATH"

echo "Success! Your default shell is now Zsh."
echo "Log out and log back in for the change to take effect."
