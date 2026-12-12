#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

sudo install -dm0755 /var/log/dinit
sudo install -m0644 "$SCRIPT_DIR/dinit/cosmic-greeter-pre"    /etc/dinit.d/
sudo install -m0644 "$SCRIPT_DIR/dinit/cosmic-greeter-daemon" /etc/dinit.d/
sudo install -m0644 "$SCRIPT_DIR/dinit/cosmic-greeter"        /etc/dinit.d/

# Switch the display manager away from SDDM
sudo rm -f /etc/dinit.d/boot.d/sddm
sudo ln -sf /etc/dinit.d/cosmic-greeter /etc/dinit.d/boot.d/cosmic-greeter

echo "cosmic-greeter enabled. Reboot to test."
echo "To revert: sudo ./revert-to-sddm.sh"
