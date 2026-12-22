# Canon IJ Maintenance Tool

Android/Termux USB OTG maintenance utility for supported Canon IJ printers.

## Fresh Termux installation — easiest method

This method is designed for a new Termux installation with no packages installed yet.

1. Install **Termux** from F-Droid or the official Termux GitHub releases. Do not mix Termux and its add-ons from different sources.
2. Install the **Termux:API Android app** from the same source/signing family as Termux.
3. Open Termux and wait for its first startup to finish.
4. Copy and paste this complete command into Termux:

```bash
pkg update -y && pkg upgrade -y && pkg install -y curl && curl -fsSL https://raw.githubusercontent.com/aig66201-arch/canon-ij-printer/main/bootstrap.sh | bash
```

The online installer will update Termux, install download tools, download the latest files from this GitHub repository, and run the project installer. The project installer then installs Python, Termux:API command-line support, and the other required utilities. It places the app in `~/canon-g1010` and creates the `mprint` command.

If the command stops, check your internet connection and run it again. Keep Termux open during installation.

## Completely uninstall this project

If you want to remove the Canon IJ Maintenance Tool from Termux, run this command inside Termux:

```bash
if [ -z "${PREFIX:-}" ] || [ "$PREFIX" != "/data/data/com.termux/files/usr" ]; then
  echo "Please run this command inside the Termux app."
else
  rm -rf "$HOME/canon-g1010" "$PREFIX/tmp/canon-ij-maintenance-setup"
  rm -f "$PREFIX/bin/mprint"
  hash -r 2>/dev/null || true
  echo "Canon IJ Maintenance Tool files and the mprint command have been removed."
fi
```

This removes the project's installed files, launcher command, and online-installer temporary files. It does **not** uninstall shared Termux packages such as Python, curl, unzip, or Termux:API, because they may have been installed before this project or may be used by other apps/scripts. It also does not remove the separate Android **Termux:API app**. Do not delete Termux's entire home or prefix folders; that would erase unrelated data. The installer's `pkg upgrade` changes to existing packages cannot be automatically rolled back.

## Manual ZIP installation

If you prefer not to use the online installer, download the repository ZIP from GitHub and extract it. Then run the included `install.sh` from the extracted project folder:

```bash
termux-setup-storage
pkg update -y
pkg upgrade -y
pkg install -y unzip
mkdir -p ~/canon-setup
unzip -o /sdcard/Download/canon-ij-printer-main.zip -d ~/canon-setup
cd ~/canon-setup/canon-ij-printer-main
bash install.sh
```

If GitHub gives the ZIP a different filename or extracted folder name, adjust those two paths to match the downloaded file.

## Run

```bash
mprint
```

## First USB connection

- Connect the Canon printer to the phone using a compatible USB OTG adapter/cable.
- Turn on the printer.
- Run `mprint`.
- When Android displays the USB permission prompt, select the connected Canon printer and allow access.
- If Android does not show a permission prompt, disconnect/reconnect the OTG cable and run the tool again.
- Keep Termux open while the maintenance command is running.

## Supported functions

1. Nozzle Check
2. Black Ink Cleaning
3. Color Ink Cleaning
4. Full Ink Cleaning
5. Color Deep Cleaning
6. Full Deep Cleaning
7. Roller Cleaning
8. Bottom Plate Cleaning
9. Power Off

Ink Flush is intentionally not included.

## Compatibility

Verified USB implementation:
- Canon G1010 series
- USB VID:PID `04A9:183C`

Compatibility with other Canon printers is not guaranteed. Some models may use different maintenance commands or parameters even when they support Canon IJ communication.

## Requirements

- Android phone with USB host/OTG support
- Termux
- Termux:API Android app and `termux-api` package
- USB OTG adapter/cable
- Supported Canon USB printer

## Important

Maintenance commands may consume ink. Deep cleaning can consume considerably more ink than regular cleaning. Use only when needed and follow Canon maintenance guidance.
