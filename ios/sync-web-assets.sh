#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$ROOT/ios/DoydleJunkRemoval/Resources/Web"

mkdir -p "$DEST"
rsync -a --delete \
  --include='*.html' \
  --include='*.css' \
  --include='*.js' \
  --include='images/***' \
  --exclude='*' \
  "$ROOT/" "$DEST/"

echo "Synced web assets to $DEST"