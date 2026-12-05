#!/usr/bin/env bash
set -euo pipefail

# Always run relative to the repo root
cd "$(dirname "${BASE_SOURCE[0]}")"

echo "==> Step 1: Configuring DNF & Repositories..."
bash scripts/01-repos.sh

echo "==> Step 2: Updating system and installing packages..."
bash scripts/02-packages.sh

echo "==> Step 3: Installing multimedia codecs..."
bash scripts/03-codecs.sh

# Auto-detect Desktop Environment
if [[ "${XDG_CURRENT_DESKTOP:-}" == *"GNOME"* ]]; then
  echo "==> Step 4: Applying GNOME settings..."
  bash scripts/04-gnome.sh
elif [[ "${XDG_CURRENT_DESKTOP:-}" == *"KDE"* ]]; then
  echo "==> Step 4: Applying KDE Plasma settings..."
  bash scripts/04-kde.sh
else
  echo "Warning: Unsupported desktop '${XDG_CURRENT_DESKTOP:-none}'."
  echo "Skipping desktop environment settings..."
fi

echo "==> Setup complete!"
if ! sudo dnf needs-restarting -r &>/dev/null; then
  echo "Reboot required to apply updates."
else
  echo "No reboot required."
fi
