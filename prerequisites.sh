#!/usr/bin/env bash
set -euo pipefail

# COSMIC on Artix dinit — prerequisites
# All packages come from Artix Galaxy/World. No PKGBUILDs needed.

echo "==> Installing COSMIC desktop packages from Artix Galaxy"
sudo pacman -S --needed \
    cosmic-session cosmic-comp cosmic-panel cosmic-applets \
    cosmic-launcher cosmic-notifications cosmic-osd \
    cosmic-settings cosmic-settings-daemon cosmic-bg cosmic-idle \
    cosmic-files cosmic-terminal cosmic-text-editor cosmic-player \
    cosmic-viewer cosmic-screenshot cosmic-randr cosmic-workspaces \
    cosmic-store cosmic-wallpapers cosmic-icon-theme \
    cosmic-theme-bundles cosmic-sound-theme \
    xdg-desktop-portal-cosmic

echo "==> Installing greetd + cosmic-greeter"
sudo pacman -S --needed greetd cosmic-greeter

echo "==> Enabling seatd at boot"
sudo ln -sf /etc/dinit.d/seatd /etc/dinit.d/boot.d/seatd

echo
echo "Prerequisites installed."
echo "Next: ./setup-greeter.sh   (switch display manager to cosmic-greeter)"
echo "Then: ./cosmic-config.sh   (skip initial setup wizard)"
echo "Reboot after both."
