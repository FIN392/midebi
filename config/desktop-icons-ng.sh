#!/usr/bin/env bash
set -Eeuo pipefail

# Instalar desktop-icons-ng

# Instalar
sudo apt-get install gnome-shell-extension-desktop-icons-ng -y
gnome-extensions enable ding@rastersoft.com

# Configurar
gsettings set org.gnome.shell.extensions.ding show-volumes true
gsettings set org.gnome.shell.extensions.ding show-trash false
gsettings set org.gnome.shell.extensions.ding show-home false
gsettings set org.gnome.shell.extensions.ding show-network-volumes true
