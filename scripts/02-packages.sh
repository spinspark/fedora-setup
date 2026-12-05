#!/usr/bin/env bash
set -euo pipefail

remove_dnf_list() {
  local file="$1"
  if [[ -f "$file" ]]; then
    mapfile -t pkgs < <(grep -vE '^\s*#|^\s*$' "$file")
    if (( ${#pkgs[@]} > 0 )); then
      sudo dnf remove -y "${pkgs[@]}"
    fi
  fi
}

install_dnf_list() {
  local file="$1"
  if [[ -f "$file" ]]; then
    mapfile -t pkgs < <(grep -vE '^\s*#|^\s*$' "$file")
    if (( ${#pkgs[@]} )); then
      sudo dnf install -y "${pkgs[@]}"
    fi
  fi
}

install_flatpak_list() {
  local file="$1"
  if [[ -f "$file" ]]; then
    mapfile -t apps < <(grep -vE '^\s*#|^\s*$' "$file")
    if (( ${#apps[@]} )); then
      flatpak install -y --noninteractive flathub "${apps[@]}"
    fi
  fi
}

# System upgrade
sudo dnf update --refresh -y

remove_dnf_list "packages/remove.txt"
install_dnf_list "packages/install.txt"
