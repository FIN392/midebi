#!/usr/bin/env bash
set -Eeuo pipefail

# Instalar Vitals

# Instalar
curl -L -o /tmp/vitals.zip "https://github.com/corecoding/Vitals/releases/download/v86.0.1/vitals.zip"
gnome-extensions install --force /tmp/vitals.zip
cp ~/.local/share/gnome-shell/extensions/vitals@corecoding.com/schemas/*.xml ~/.local/share/glib-2.0/schemas/
glib-compile-schemas ~/.local/share/glib-2.0/schemas/
gnome-extensions enable vitals@corecoding.com
rm --force /tmp/vitals.zip

# Configurar
gsettings set org.gnome.shell.extensions.vitals battery-colors "[]"
gsettings set org.gnome.shell.extensions.vitals fan-colors "[]"
gsettings set org.gnome.shell.extensions.vitals gpu-colors "[]"
gsettings set org.gnome.shell.extensions.vitals hide-icons false
gsettings set org.gnome.shell.extensions.vitals hot-sensors "['_temperature_k10temp_tctl_', '_memory_usage_', '_processor_usage_']"
gsettings set org.gnome.shell.extensions.vitals include-processor-cores true
gsettings set org.gnome.shell.extensions.vitals include-static-gpu-info true
gsettings set org.gnome.shell.extensions.vitals include-static-info true
gsettings set org.gnome.shell.extensions.vitals memory-colors "[]"
gsettings set org.gnome.shell.extensions.vitals processor-colors "[]"
gsettings set org.gnome.shell.extensions.vitals show-battery true
gsettings set org.gnome.shell.extensions.vitals show-gpu true
gsettings set org.gnome.shell.extensions.vitals show-temperature true
gsettings set org.gnome.shell.extensions.vitals system-colors "[]"
gsettings set org.gnome.shell.extensions.vitals temperature-colors "['60 0.8784313797950745 0.10588235408067703 0.1411764770746231']"
gsettings set org.gnome.shell.extensions.vitals update-time 10
gsettings set org.gnome.shell.extensions.vitals use-processor-cpufreq true
