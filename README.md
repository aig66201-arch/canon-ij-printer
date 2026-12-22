# Canon IJ Maintenance Tool

Android/Termux USB OTG maintenance utility for supported Canon IJ printers.

## Fresh Termux installation (no packages or setup yet)

### Option A — Install from the downloaded ZIP (works before GitHub publishing)

1. Install **Termux** from a trusted source such as F-Droid or the official Termux GitHub releases. Avoid mixing Termux and its add-ons from different sources.
2. Install the **Termux:API Android app** from the same source/signing family as Termux.
3. Open Termux and allow it to finish its first startup.
4. Download this repository ZIP to your phone's `Download` folder.
5. In Termux, run these commands one at a time:

```bash
termux-setup-storage
pkg update -y
pkg upgrade -y
pkg install -y unzip
mkdir -p ~/canon-setup
unzip -o /sdcard/Download/canon-ij-maintenance-repository.zip -d ~/canon-setup
cd ~/canon-setup/canon-ij-maintenance
bash install.sh
```

If your downloaded ZIP has a different filename, replace the filename in the `unzip` command with its exact name.

The installer will update Termux, install Python and Termux:API command-line support plus required utilities, copy the application files into `~/canon-g1010`, and create the `mprint` command.

### Option B — One-command online installation (after GitHub is configured)

The repository owner must first replace the repository URL with the real public GitHub repository. Then run the configured command:

```bash
curl -fsSL https://raw.githubusercontent.com/OWNER/REPOSITORY/main/bootstrap.sh | bash
```

Do not run the placeholder URL as-is. Replace `OWNER/REPOSITORY` with the actual public GitHub path.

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
