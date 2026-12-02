#!/bin/bash
# RPi500+ Task Manager: one-line install (or reinstall / update) straight from GitHub.
# In a Terminal on the Pi:
#   curl -fsSL https://raw.githubusercontent.com/CharlesPhillips3/Pi-Task-Manager-HotSpot/main/rpi500-taskmgr/get.sh | sudo bash
# Install options work too, e.g.:  ... | sudo SKIP_AI=1 bash
# Everything is inside main() so bash reads the whole script before running any of it.
main() {
    set -e
    local repo="CharlesPhillips3/Pi-Task-Manager-HotSpot" tmp web now diff
    if [ "$(id -u)" -ne 0 ]; then
        echo "Please run it with sudo, like this:"
        echo "  curl -fsSL https://raw.githubusercontent.com/$repo/main/rpi500-taskmgr/get.sh | sudo bash"
        exit 1
    fi
    command -v curl >/dev/null || { apt-get update -qq || true; apt-get install -y curl; }

    # A Pi has no clock battery. If its date is far off, https downloads fail, so check it first
    # against a web server's clock (plain http on purpose, since https can't work until the date is right).
    web=$(curl -fsI --max-time 10 http://deb.debian.org/debian/ 2>/dev/null | tr -d '\r' | sed -n 's/^[Dd]ate: *//p' | head -1)
    if web=$(date -d "$web" +%s 2>/dev/null); then
        now=$(date +%s); diff=$(( web - now )); diff=${diff#-}
        if [ "$diff" -gt 300 ]; then
            echo "==> The Pi's clock was wrong ($(date '+%b %d, %Y %I:%M %p')). Fixing it."
            date -s "@$web" >/dev/null
            timedatectl set-ntp true >/dev/null 2>&1 || true
            command -v fake-hwclock >/dev/null && fake-hwclock save >/dev/null 2>&1 || true
        fi
    fi

    tmp=$(mktemp -d /tmp/rpi500-get.XXXXXX)
    trap 'rm -rf "$tmp"' EXIT
    echo "==> Downloading the newest RPi500+ Task Manager from github.com/$repo"
    curl -fsSL --retry 2 --max-time 300 "https://github.com/$repo/archive/HEAD.tar.gz" \
        | tar -xz -C "$tmp" --strip-components=1
    [ -f "$tmp/rpi500-taskmgr/install.sh" ] || { echo "The download didn't have the installer in it."; exit 1; }
    echo "   Version $(cat "$tmp/rpi500-taskmgr/VERSION")"
    cd "$tmp/rpi500-taskmgr"
    bash install.sh < /dev/null
    echo
    echo "Installed. Restart the Pi to finish:   sudo reboot"
}
main "$@"
