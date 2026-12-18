#!/usr/bin/env bash
set -euo pipefail

# Set DNF mx parallel downloads to 10
sudo dnf config-manager setopt max_parallel_downloads=10

# Enable RPM Fusion repositories
MAJOR_VER=$(rpm -E %fedora)
sudo dnf install -y \
  "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-${MAJOR_VER}.noarch.rpm" \
  "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-${MAJOR_VER}.noarch.rpm"

# Enable Tailscale repository
sudo dnf config-manager addrepo --overwrite --from-repofile=https://pkgs.tailscale.com/stable/fedora/tailscale.repo

# Enable flathub
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
