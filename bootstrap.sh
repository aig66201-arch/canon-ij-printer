#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail

# Set CANON_REPO_URL to the GitHub ZIP archive URL when publishing this repo.
REPO_URL="${CANON_REPO_URL:-}"
TMP_DIR="$PREFIX/tmp/canon-ij-maintenance-setup"
ZIP_FILE="$TMP_DIR/repository.zip"
EXTRACT_DIR="$TMP_DIR/extracted"

if [[ -z "${PREFIX:-}" || "$PREFIX" != "/data/data/com.termux/files/usr" ]]; then
  echo "Please run this command inside Termux."
  exit 1
fi

if [[ -z "$REPO_URL" ]]; then
  echo "The online installer has not been configured with its GitHub repository URL yet."
  echo "Use the offline ZIP installation steps in README.md, or set CANON_REPO_URL."
  exit 1
fi

set -e
echo "Updating Termux and installing download tools..."
pkg update -y
pkg upgrade -y
pkg install -y curl unzip

rm -rf "$TMP_DIR"
mkdir -p "$EXTRACT_DIR"
curl -fL --retry 3 "$REPO_URL" -o "$ZIP_FILE"
unzip -q "$ZIP_FILE" -d "$EXTRACT_DIR"

INSTALLER="$(find "$EXTRACT_DIR" -type f -path '*/canon-ij-maintenance/install.sh' -print -quit)"
if [[ -z "$INSTALLER" ]]; then
  echo "Could not locate install.sh in the downloaded ZIP."
  exit 1
fi
bash "$INSTALLER"
rm -rf "$TMP_DIR"
echo
echo "Done. Run: mprint"
