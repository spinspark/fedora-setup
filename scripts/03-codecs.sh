#!/usr/bin/env bash
set -euo pipefail

# Swap ffmpeg-free for full ffmpeg
if rpm -q ffmpeg-free $>/dev/null; then
  sudo dnf swap ffmpeg-free ffmpeg --allowerasing -y
fi

sudo dnf group install -y multimedia --setopt="install_weak_deps=False" --exclude=PackageKit-gstreamer-plugin

if [[ -n "$(lspci -d 1002:03xx)" ]]; then
  echo "--> AMD GPU detected: installing AMD drivers..."
  sudo dnf install -y mesa-va-drivers-freeworld
fi

if [[ -n "${lspci -d 8086:03xx}" ]]; then
  echo "--> Intel GPU detected: installing Intel drivers..."
  sudo dnf install -y intel-media-driver
fi
