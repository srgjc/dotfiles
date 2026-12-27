#!/usr/bin/env bash

set -Eeuo pipefail

# Flatpak application IDs to install
APPS=(
    com.valvesoftware.Steam
    com.spotify.Client
    org.signal.Signal
)

FLATHUB_URL="https://flathub.org/repo/flathub.flatpakrepo"

# Check Flatpak availability
if ! command -v flatpak &>/dev/null; then
    echo "Error: Flatpak is not installed."
    echo "Please install Flatpak using your distribution's package manager."
    exit 1
fi

# Add Flathub if missing
if ! flatpak remotes --columns=name | grep -Fxq flathub; then
    echo "Adding Flathub remote..."
    flatpak remote-add --if-not-exists flathub "$FLATHUB_URL"
fi

# Install applications
for app in "${APPS[@]}"; do
    if flatpak info --user "$app" &>/dev/null ||
       flatpak info --system "$app" &>/dev/null; then
        echo "[SKIP] $app is already installed."
    else
        echo "[INSTALL] $app"
        flatpak install --noninteractive -y flathub "$app"
    fi
done

echo "Flatpak installation complete."
