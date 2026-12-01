#!/usr/bin/env bash
set -Eeuo pipefail

# Evitar la instalación de paquetes recomendados y sugeridos
echo "APT::Install-Recommends \"false\";" | sudo tee /etc/apt/apt.conf.d/98norecommends
echo "APT::Install-Suggests   \"false\";" | sudo tee /etc/apt/apt.conf.d/99nosuggests

#
# apt-listbugs es una herramienta que recupera informes de errores
# del sistema de seguimiento de errores de Debian y los enumera.
# En particular, se pretende que se invoque antes de cada instalación
# o actualización por parte de APT, u otros gestores de paquetes compatibles,
# para comprobar si la instalación/actualización es segura.
#
sudo apt install apt-listbugs -y
