#!/usr/bin/env bash
set -euo pipefail

sudo rm -f /etc/dinit.d/boot.d/cosmic-greeter
sudo ln -sf /etc/dinit.d/sddm /etc/dinit.d/boot.d/sddm

echo "SDDM restored. Reboot to test."
