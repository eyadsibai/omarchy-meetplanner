#!/usr/bin/env bash
set -euo pipefail

src=$(cd "$(dirname "$0")" && pwd)
dst="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/plugins/eyad.meetplanner"

mkdir -p "$dst"
for f in manifest.json BarWidget.qml Panel.qml Model.js backend.py; do
  ln -sfn "$src/$f" "$dst/$f"
done

echo "Linked eyad.meetplanner -> $dst"
if command -v omarchy-restart-shell >/dev/null 2>&1; then
  omarchy-restart-shell
fi
