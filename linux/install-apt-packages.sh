#!/usr/bin/env bash

set -Eeuo pipefail

# Packages to install
PACKAGES=(
    zsh
    ghostty
    starship
    lazygit
)

# Update package index before installing.
UPDATE_APT=true

# Ensure script runs as root
if [[ "$EUID" -ne 0 ]]; then
    echo "Please run this script as root (e.g. sudo $0)" >&2
    exit 1
fi

# Check whether apt-get is available
if ! command -v apt-get >/dev/null 2>&1; then
    echo "Error: apt-get is not installed." >&2
    exit 1
fi

# Find packages that are not installed
MISSING_PACKAGES=()

for package in "${PACKAGES[@]}"; do
    if ! dpkg-query -W -f='${Status}' "$package" 2>/dev/null \
        | grep -q '^install ok installed$'; then
        MISSING_PACKAGES+=("$package")
    fi
done

# Nothing to do if all packages are installed
if [[ ${#MISSING_PACKAGES[@]} -eq 0 ]]; then
    echo "All requested packages are already installed."
    exit 0
fi

# Update package index if requested
if [[ "$UPDATE_APT" == true ]]; then
    echo "Updating APT package index..."
    apt-get update
fi

# Install missing packages
echo "Installing missing packages: ${MISSING_PACKAGES[*]}"
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    "${MISSING_PACKAGES[@]}"

echo "Package installation completed successfully."
