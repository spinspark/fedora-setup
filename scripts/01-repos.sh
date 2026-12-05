#!/usr/bin/env bash
set -euo pipefail

# Set DNF mx parallel downloads to 10
if grep -q "^max_parallel_downloads=" /etc/dnf/dnf.conf; then
  sudo sed -i 's/^max_parallel_downloads=.*/max_parallel_downloads=10/' /etc/dnf/dnf.conf
else
  echo "max_parallel_downloads=10" | sudo tee -a /etc/dnf/dnf.conf > /dev/null
fi

# Enable RPM Fusion repositories
MAJOR_VER=$(rpm -E %fedora)
sudo dnf install -y \
  "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-${MAJOR_VER}.noarch.rpm" \
  "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-${MAJOR_VER}.noarch.rpm"

# Enable Tailscale repository
sudo dnf config-manager addrepo --overwrite --from-repofile=https://pkgs.tailscale.com/stable/fedora/tailscale.repo

# Enable flathub
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
