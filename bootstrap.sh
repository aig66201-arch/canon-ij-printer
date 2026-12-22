#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail

if [[ -z "${PREFIX:-}" || "$PREFIX" != "/data/data/com.termux/files/usr" ]]; then
  echo "Please run this installer inside the Termux app."
  exit 1
fi

REPO_URL="https://github.com/aig66201-arch/canon-ij-printer/archive/refs/heads/main.zip"
TMP_DIR="$PREFIX/tmp/canon-ij-maintenance-setup"
ZIP_FILE="$TMP_DIR/repository.zip"
EXTRACT_DIR="$TMP_DIR/extracted"

trap 'echo; echo "Online setup failed at line $LINENO. Check your internet connection and try again."' ERR

echo
echo "=========================================="
echo " CANON IJ MAINTENANCE - ONLINE INSTALLER"
echo "=========================================="
echo
echo "[1/4] Updating Termux package lists..."
pkg update -y

echo
echo "[2/4] Upgrading installed packages..."
pkg upgrade -y

echo
echo "[3/4] Installing download utilities..."
pkg install -y curl unzip

echo
echo "[4/4] Downloading the latest project from GitHub..."
rm -rf "$TMP_DIR"
mkdir -p "$EXTRACT_DIR"
curl -fL --retry 3 "$REPO_URL" -o "$ZIP_FILE"
unzip -q "$ZIP_FILE" -d "$EXTRACT_DIR"

INSTALLER=""
while IFS= read -r candidate; do
  if [[ -f "$(dirname "$candidate")/src/maintenance.py" && -f "$(dirname "$candidate")/src/launcher.sh" ]]; then
    INSTALLER="$candidate"
    break
  fi
done < <(find "$EXTRACT_DIR" -type f -name install.sh -print)

if [[ -z "$INSTALLER" ]]; then
  echo "Could not find install.sh and the required src files in the downloaded repository."
  exit 1
fi

bash "$INSTALLER"
rm -rf "$TMP_DIR"

echo
echo "=========================================="
echo " ONLINE INSTALLATION COMPLETE"
echo "=========================================="
echo "Run the maintenance tool with: mprint"
