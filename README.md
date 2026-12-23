# RPi Task Manager

A Windows-style Task Manager for the Raspberry Pi, with extras for taking a Pi on the road: a Wi-Fi hotspot that starts on its own, a light that blinks while it's on, a log of who connected, remote access from anywhere, and one button that keeps the whole Pi up to date.

![RPi500+ Task Manager, Tools tab](screenshots/rpi500-tools.png)

## What's new (December 2026, version 2026.12.23.91)

- **Time tab** (F7): time zone, internet time or setting it by hand, your own time servers, the Pi 5's real-time clock, and the **taskbar clock's layout** (12/24-hour, seconds, date, hover text) with a live preview. The date and time also fix themselves every 15 minutes.
- **Apps tab** (F8): one-click install and update for your apps (PiSnip, Tessera Office, Pi Backup Manager and more) and everyday apps (VLC, GIMP, LibreOffice…), plus eight games: Snake, Road Hopper, Para Defense, Block Drop, Bricks, Checkers, Chess and Lucky Bandit (arrow keys or W A S D).
- **Pi settings tab** (F9): screen resolution and refresh rate, rotation and scale (with a safe 15-second *keep?*), dark mode, screen blanking and SSH.
- **Power & lock tab** (F10): screen off, Battery saver and screen lock when the Pi is left alone, Lock now, shut-down and restart timers, a daily schedule, and on a Pi 5 starting again by itself at a set time.
- **Built-in Wi-Fi switch** in the Bluetooth box: turn off the Pi's own Wi-Fi so it doesn't interfere with Bluetooth.
- **↻ Restart hotspot**, and the hotspot keeps Wi-Fi power saving off, for devices that keep trying and can't join.
- **Hotspot Wi-Fi adapter** (Pi 400 / 500+): a drop-down to run the hotspot on a USB Wi-Fi adapter with a better antenna. It's remembered, and the built-in Wi-Fi takes over if the adapter is unplugged.
- **Web servers tab** (F6): every web server running on the Pi, with a button to open it, turn it off, keep it off after restarts, or turn it on again. It's on the web page too.
- **Extra voltage** (Pi 5 / 500 / 500+, optional): a box each for CPU Stage 2 and Stage 3, for a board that isn't quite stable there.
- **NVMe SSD full speed** (Pi 500+ / Pi 5): one switch runs the SSD at PCIe Gen 3, about twice as fast. It's tested with one safe restart before it's kept, and there's a read-only speed test to see the difference.
- **CPU overclock Stage 1 / 2 / 3** on every Pi, with a ◉ dot on the stage you've picked and an amber *restart to apply* until it's running.
- **Graphics boost Off / Stage 1 / 2 / 3**, plus a **🎮 Graphics test** (glmark2) that scores each setting so you can see which is fastest (★ best).
- **GPU clock gauge** on the Overview tab, next to the CPU clock.
- **Keep Full speed after restarts** under the CPU modes.
- **🔄 Check for app update** updates just the Task Manager, and **🔗 Install link** shows the one-line installer for setting up another Pi.
- Update fixes the Pi's clock first, so downloads don't fail with *"Not live until…"*.
- Only one Task Manager window opens at a time, and the installer never switches desktop auto-login to the wrong user.

## Screenshots

| | |
|---|---|
| ![Overview](screenshots/rpi500-overview.png) **Overview:** gauges incl. GPU clock, input voltage and power draw | ![Tools](screenshots/rpi500-tools.png) **Tools:** overclock stages, graphics boost, NVMe full speed, hotspot |
| ![Graphics test](screenshots/rpi500-graphics-test.png) **Graphics test:** score each graphics boost setting | ![Who's connected](screenshots/rpi500-whos-connected.png) **Who's connected:** everyone on the hotspot, plus the visitor log |
| ![Network](screenshots/rpi500-network.png) **Network:** link lights, traffic graph, hotspot devices | ![AI](screenshots/rpi500-ai.png) **AI:** a chat that runs on the Pi itself, even offline |
| ![Processes](screenshots/rpi500-processes.png) **Processes:** sort, filter, end task | ![RPi400 Tools](screenshots/rpi400-tools.png) **RPi400 edition:** the same Tools tab on a Pi 400 |

More screenshots for each edition are in the [`screenshots`](screenshots) folder.

## Pick your Pi

| Folder | For | Type |
|---|---|---|
| [`rpi400-taskmgr`](rpi400-taskmgr) | Raspberry Pi 400, Pi 4 | Desktop app (Ctrl+Shift+Esc), plus an optional web page for phones and PCs |
| [`rpi500-taskmgr`](rpi500-taskmgr) | Raspberry Pi 500+, Pi 5 | Desktop app, plus an optional web page for phones and PCs |
| [`rpizero-taskmgr`](rpizero-taskmgr) | Raspberry Pi Zero 2 W | Web page on port 8090, for a Pi with no screen |

Use one edition per Pi. **Update everything** removes any other edition it finds, so there's never more than one.

## What's in it

- **Top bar:** the Pi's username and address, people on the hotspot, and link lights for every network connection
- **Overview:** gauges for CPU, CPU clock, GPU clock, temperature, memory, swap and disk (plus input voltage and power draw on the Pi 500+), a CPU graph, per-core bars, and power, under-voltage and throttling lights
- **Processes:** a sortable, filterable list with End task and Force kill
- **Network:** link and traffic lights for each connection, speeds, and the devices on your hotspot
- **Tools:**
  - **Update everything:** Raspberry Pi OS and all installed programs, firmware, the local AI engine, [The Shelf](https://github.com/hardwaremack-prog/the-shelf) (your files are kept) and this Task Manager itself, in one go. It also removes old versions and leftovers.
  - Clean memory, Bluetooth rescue and keyboard-only pairing (Ctrl+Alt+B)
  - Hotspot on/off with a join-by-QR code, your own network name and password, 2.4 or 5 GHz, and **phones keep their mobile data** while joined
  - CPU mode (battery saver to full speed, which can stay on after restarts), CPU overclock stages 1 to 3, graphics boost stages 1 to 3, a stability test and a **graphics test** (glmark2 score, to compare boost settings)
  - **NVMe SSD full speed** on the Pi 500+ / Pi 5 (PCIe Gen 3, about twice as fast), tested with one safe restart before it's kept, plus an SSD speed test
  - VNC, **Tailscale** (reach the Pi from anywhere) and a **web page** so phones and PCs on your network can use the Task Manager in a browser
  - Reboot and shut down
- **Who's connected:** everyone on the hotspot, with a visitor log you can save to the Desktop
- **AI** (desktop editions): a small chat assistant that runs on the Pi itself, even offline
- Auto-hotspot at boot: if the Pi hasn't joined a network after about a minute, it starts its own

## Install

**One line:** open a Terminal on the Pi and run the line for your Pi, then `sudo reboot`. The first part of each line sets the Pi's date from the internet, so it works even when the date is wrong.

RPi400 / Pi 4:
```
d=$( (curl -sI -m 6 http://deb.debian.org; curl -skI -m 6 https://github.com) | tr -d '\r' | sed -n 's/^[Dd]ate: //p' | head -1); [ -n "$d" ] && sudo date -s "$d" >/dev/null; curl -fsSL https://raw.githubusercontent.com/CharlesPhillips3/Pi-Task-Manager-HotSpot/main/rpi400-taskmgr/get.sh | sudo bash
```

RPi500+ / Pi 500 / Pi 5:
```
d=$( (curl -sI -m 6 http://deb.debian.org; curl -skI -m 6 https://github.com) | tr -d '\r' | sed -n 's/^[Dd]ate: //p' | head -1); [ -n "$d" ] && sudo date -s "$d" >/dev/null; curl -fsSL https://raw.githubusercontent.com/CharlesPhillips3/Pi-Task-Manager-HotSpot/main/rpi500-taskmgr/get.sh | sudo bash
```

Any edition, by hand: copy the folder for your Pi onto it, open a terminal in that folder, and run:

```
sudo bash install.sh
sudo reboot
```

To update later, press **Update everything** in the Tools tab. It installs a newer version from this repository when there is one. On the RPi400 and RPi500+ editions, **🔄 Check for app update** updates just the Task Manager. To install by hand instead, copy the newer folder over and run `sudo bash install.sh` again; your settings are kept.

Each folder has its own README and an illustrated `User Manual.pdf`. To remove everything, run `sudo bash uninstall.sh`.

---
Made by hardwaremack.
