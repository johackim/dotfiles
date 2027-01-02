#!/bin/bash

set -eo pipefail

EXTRA="base linux yay-bin plymouth intel-ucode zram-generator proton-vpn-cli waydroid cage system-config-printer obsidian discord github-cli asdf-vm espanso-x11-bin steam flameshot docker-compose android-tools onlyoffice-bin uv flatpak obs-studio socat rustup greetd greetd-tuigreet jwt-cli"
INSTALL=$(cat ~/.dotfiles/.local/bin/install.sh)
XORG=$(pacman -Sgq xorg)
CORE=$(pacman -Slq core)
KEEP=$(echo "$EXTRA $INSTALL $XORG $CORE" | tr ' ' '\n')

pacman -Qqe | sudo pacman -D --asdeps -
pacman -Qq | grep -xF "$KEEP" | sudo pacman -D --asexplicit -
yay -Yc --noconfirm
sudo rm -rf /var/cache/pacman/pkg/download-*
yay -Sc --noconfirm
sudo journalctl --vacuum-time=2weeks
trash-empty -f 30
docker system prune -af
