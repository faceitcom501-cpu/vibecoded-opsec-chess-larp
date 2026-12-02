#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.local/share/opsec"
BIN="$HOME/.local/bin"

missing=()
for dep in fzf gum chafa mpv ffplay; do
    command -v "$dep" >/dev/null 2>&1 || missing+=("$dep")
done

if ((${#missing[@]})); then
    echo "Missing dependencies: ${missing[*]}"
    echo "Install fzf, gum, chafa, mpv and ffmpeg, then run this installer again."
    echo "Hyprland is optional; Project Boom uses it only when available."
    exit 1
fi

mkdir -p "$DEST" "$BIN"
cp -a "$ROOT/bin" "$ROOT/assets" "$DEST/"
cp "$ROOT/README.md" "$ROOT/LICENSE" "$DEST/"
chmod +x "$DEST"/bin/*
ln -sfn "$DEST/bin/opsec" "$BIN/opsec"

echo
echo "OPSEC installed!"
echo "Run: opsec"
echo "Make sure $BIN is in your PATH."
