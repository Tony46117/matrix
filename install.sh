#!/usr/bin/env bash
# Install matrix to ~/.local/bin so it works from anywhere.
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST_DIR="${HOME}/.local/bin"

echo "==> Installing dependencies (numpy, Pillow, OpenCV)..."
if ! python3 -m pip install -r "${SCRIPT_DIR}/requirements.txt" 2>/tmp/matrix-pip.log; then
  echo "    bare pip failed (PEP 668 externally-managed env?), retrying with --break-system-packages..."
  if ! python3 -m pip install --break-system-packages -r "${SCRIPT_DIR}/requirements.txt" 2>>/tmp/matrix-pip.log; then
    echo "!! Dependency install failed. Fix pip, then re-run ./install.sh" >&2
    echo "   see /tmp/matrix-pip.log for details" >&2
    exit 1
  fi
fi

mkdir -p "${DEST_DIR}"
cp "${SCRIPT_DIR}/matrix" "${DEST_DIR}/matrix"
chmod +x "${DEST_DIR}/matrix"

# Keep the bundled photos next to the installed script so it stays
# self-contained (the script looks for ref/ next to itself).
if [ -d "${SCRIPT_DIR}/ref" ]; then
  mkdir -p "${DEST_DIR}/ref"
  cp -r "${SCRIPT_DIR}/ref/." "${DEST_DIR}/ref/"
fi

echo "==> Installed. Add to PATH if needed: export PATH=\"\$HOME/.local/bin:\$PATH\""
echo "    Run it: matrix"
