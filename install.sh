#!/usr/bin/env bash
# Symlink ~/.config from this repo. Run from dotfiles directory.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${HOME}/.config"

for dir in niri waybar rofi kitty dunst wlogout colors fish; do
    src="${ROOT}/.config/${dir}"
    dst="${TARGET}/${dir}"
    [[ -d "$src" ]] || continue
    mkdir -p "$(dirname "$dst")"
    if [[ -e "$dst" && ! -L "$dst" ]]; then
        echo "skip (exists): $dst"
        continue
    fi
    ln -sfn "$src" "$dst"
    echo "linked: $dst -> $src"
done

chmod +x "${ROOT}/.config/niri/scripts/"*.sh 2>/dev/null || true
echo "Done. Packages: niri waybar rofi kitty dunst wlogout swaybg swaylock swayidle grim slurp cliphist wl-clipboard"
