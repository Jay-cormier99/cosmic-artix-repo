# cosmic-artix-repo

COSMIC desktop on Artix Linux with dinit and elogind.

Tested on Artix dinit + KDE Plasma (2026-12-11). Plasma stays installed;
the display manager switches from SDDM to cosmic-greeter.

## Why this is a deployment repo, not a packaging repo

Unlike the Cutefish and Umbriel ports, COSMIC 1.12.0 is already packaged
in Artix Galaxy. No PKGBUILDs, no patching. This repo automates the
dinit/greeter/session wiring that Galaxy does not provide.

Verified working on Artix with:
- cosmic-session  1:1.12.0-1
- cosmic-greeter  1:1.12.0-1
- greetd          0.10.3-2.1
- seatd           0.9.3-1
- elogind         257.16-1

## Replay

    git clone <this-repo> ~/cosmic-artix-repo
    cd ~/cosmic-artix-repo
    ./prerequisites.sh
    ./setup-greeter.sh
    ./cosmic-config.sh
    sudo reboot

At the cosmic-greeter screen, pick the COSMIC session and log in.

To return to SDDM + Plasma:

    ./revert-to-sddm.sh
    sudo reboot

## Known limitation: localectl

Artix has no `localectl` (a systemd tool). COSMIC's initial-setup wizard
therefore cannot configure locale, and `cosmic-settings`' locale page will
not apply changes.

`cosmic-config.sh` sidesteps the initial-setup wizard with:

    touch ~/.config/cosmic-initial-setup-done

Locale, timezone and hostname must be set manually:
- locale:   /etc/locale.conf, /etc/locale.gen
- timezone: /etc/localtime (ln -sf /usr/share/zoneinfo/Region/City ...)
- hostname: /etc/hostname

No patch is applied to cosmic-settings; the page simply won't work.

## How COSMIC runs under dinit

- `cosmic-session` is the single process that spawns and manages all
  COSMIC components (panel, applets, notifications, etc.). No per-component
  dinit user services are needed.
- The two `systemctl --user` calls inside cosmic-session fail silently;
  they do not block the session.
- `cosmic-comp` runs as a child of `cosmic-session` and drives the Wayland
  session directly.

## Display manager: cosmic-greeter

Three dinit system services (in `dinit/`) are installed by `setup-greeter.sh`:

- `cosmic-greeter-pre`    — creates /run/cosmic-greeter owned by the
                            cosmic-greeter user
- `cosmic-greeter-daemon` — the D-Bus greeter daemon
- `cosmic-greeter`        — runs greetd with the cosmic-greeter config

`seatd` is enabled at boot as a prerequisite for the compositor.

## Notes

- `cosmic-session` must be installed explicitly. Installing `cosmic-greeter`
  alone does NOT pull it in, and without it no `cosmic.desktop` session file
  is written to /usr/share/wayland-sessions/ — so the greeter only lists
  Plasma. This was the single most confusing failure during bring-up.
- `popsicle` and `cosmic-initial-setup` are not installed by
  `prerequisites.sh`; they are optional.
- Diagnostic log for the greeter: /var/log/dinit/greetd.log
