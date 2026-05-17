#!/bin/bash
set -e

REMOTE="https://github.com/mroboff/omarchy-on-cachyos.git"
INSTALL_DIR="$HOME/omarchy-on-cachyos"

# 1. Remove conflicting NVIDIA open drivers
echo "[*] Removing conflicting NVIDIA packages..."
sudo pacman -Rdd --noconfirm \
  linux-cachyos-nvidia-open \
  linux-cachyos-lts-nvidia-open \
  nvidia-open-dkms \
  libxnvctrl \
  nvidia-utils \
  lib32-nvidia-utils \
  nvidia-settings \
  opencl-nvidia \
  lib32-opencl-nvidia \
  2>/dev/null || true

# 2. Clone omarchy-on-cachyos if not present
if [ -d "$INSTALL_DIR" ]; then
  echo "[*] $INSTALL_DIR already exists, skipping clone."
else
  echo "[*] Cloning omarchy-on-cachyos..."
  git clone "$REMOTE" "$INSTALL_DIR"
fi

# 3. Fix SigLevel (TrustedOnly -> TrustAll)
echo "[*] Fixing SigLevel in install script..."
sed -i 's/Optional TrustedOnly/Optional TrustAll/' \
  "$INSTALL_DIR/install-omarchy-on-cachyos.sh"

# 4. Run installer
echo "[*] Running omarchy installer..."
cd "$INSTALL_DIR"
bash install-omarchy-on-cachyos.sh
