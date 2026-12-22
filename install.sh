#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail

APP_DIR="$HOME/canon-g1010"
BIN_DIR="$PREFIX/bin"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

trap 'echo; echo "Setup stopped at line $LINENO. Check your internet connection and try again."' ERR

if [[ -z "${PREFIX:-}" || "$PREFIX" != "/data/data/com.termux/files/usr" ]]; then
  echo "Please run this installer inside the Termux app."
  exit 1
fi

echo
echo "=========================================="
echo "       CANON IJ MAINTENANCE SETUP"
echo "=========================================="
echo
echo "[1/5] Updating Termux package lists..."
pkg update -y

echo
echo "[2/5] Upgrading installed packages..."
pkg upgrade -y

echo
echo "[3/5] Installing required packages..."
pkg install -y python termux-api curl unzip coreutils sed

echo
echo "[4/5] Installing Canon maintenance files..."
mkdir -p "$APP_DIR" "$BIN_DIR"
if [[ ! -f "$SCRIPT_DIR/src/maintenance.py" || ! -f "$SCRIPT_DIR/src/launcher.sh" ]]; then
  echo "Cannot find src/maintenance.py or src/launcher.sh."
  echo "Run this installer from the extracted canon-ij-maintenance folder."
  exit 1
fi
install -m 755 "$SCRIPT_DIR/src/maintenance.py" "$APP_DIR/maintenance.py"
install -m 755 "$SCRIPT_DIR/src/launcher.sh" "$APP_DIR/launcher.sh"

cat > "$BIN_DIR/mprint" <<'LAUNCHER'
#!/data/data/com.termux/files/usr/bin/bash
exec "$HOME/canon-g1010/launcher.sh" "$@"
LAUNCHER
chmod 755 "$BIN_DIR/mprint"

echo
echo "[5/5] Checking installation..."
python --version
command -v termux-usb >/dev/null || {
  echo "termux-usb was not found. Reinstall the Termux:API app and package."
  exit 1
}

echo
echo "=========================================="
echo "          INSTALLATION COMPLETE"
echo "=========================================="
echo
echo "Next steps:"
echo "  1. Install the Termux:API Android app from the same trusted source as Termux."
echo "  2. Open Termux:API once and allow requested permissions."
echo "  3. Connect your Canon printer using a USB OTG adapter."
echo "  4. Run: mprint"
echo
