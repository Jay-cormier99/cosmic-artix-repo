#!/usr/bin/env bash
set -euo pipefail

# Skip the COSMIC initial-setup wizard.
# Without localectl (systemd-only), its locale page is blank and can hang.
mkdir -p "$HOME/.config"
touch "$HOME/.config/cosmic-initial-setup-done"

echo "Initial-setup wizard will be skipped on next COSMIC login."
