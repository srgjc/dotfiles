#!/usr/bin/env bash

set -Eeuo pipefail

# Terminal theme colors
YELLOW='\033[0;93m'
GREEN='\033[0;92m'
PURPLE='\033[0;95m'
RESET='\033[0m'

# Flatpak application IDs to install
APPS=(
    com.valvesoftware.Steam
    com.spotify.Client
    org.signal.Signal
    org.videolan.VLC
    org.qbittorrent.qBittorrent
    com.vscodium.codium
    ai.opencode.opencode
    com.usebruno.Bruno
    com.notion.app.desktop.notion
    dev.vencord.Vesktop
    org.kde.isoimagewriter
    org.kde.kasts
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
        echo -e "${YELLOW}[SKIP]${RESET} $app"
    else
        echo -e "${GREEN}[INSTALL]${RESET} $app"
        flatpak install --noninteractive -y flathub "$app"
    fi
done

echo -e "${PURPLE}[DONE]${RESET}"
