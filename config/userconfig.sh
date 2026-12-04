#!/usr/bin/env bash
set -Eeuo pipefail

# Configurar usuario

# Modificaciones en .bashrc
BLOQUE="
# Configuraciones personales
# 'ls' a mi gusto
alias ls='ls -l --color=auto --all --time-style=long-iso'
# 'nano' con Modern Bindings
alias nano='nano -/'
"
echo "$BLOQUE" >> ~/.bashrc

# Configuración de nano
mkdir -p ~/.config/nano
BLOQUE="
# Atajos de teclado estandar
set modernbindings
# Números de línea
set linenumbers
set numbercolor lightblack,black
# Ajuste de línea suave
set softwrap
set atblanks
# Auto-indentado
set autoindent
# Barra indicadora (scrollbar lateral)
set indicator
# Habilitar uso del ratón
set mouse
# Mostrar posición del cursor constantemente
set constantshow
# Tamaño de tabulación y conversión a espacios
set tabsize 4
set tabstospaces
# Historial y posición
set historylog
set positionlog
# Mini barra de estado
set minibar
# Columna guía a 80 caracteres
# set guidestripe 80
# Colores del resaltado de búsqueda
set spotlightcolor black,lightyellow
# Tema oscuro completo
set titlecolor bold,white,black
set statuscolor white,black
set promptcolor white,black
set selectedcolor lightwhite,blue
set numbercolor lightblack,black
set spotlightcolor black,lightyellow
# Incluir syntax highlighting
include \"/usr/share/nano/*.nanorc\"
"
echo "$BLOQUE" >> ~/.config/nano/nanorc

# Eliminar directorios innecesarios
sudo cat << 'EOF' | sudo tee /etc/xdg/user-dirs.defaults > /dev/null
# Default settings for user directories
#
# The values are relative pathnames from the home directory and
# will be translated on a per-path-element basis into the users locale
DESKTOP=Desktop
DOWNLOAD=Downloads
TEMPLATES=Templates
#PUBLICSHARE=Public
DOCUMENTS=Documents
#MUSIC=Music
#PICTURES=Pictures
#VIDEOS=Videos
# Another alternative is:
#MUSIC=Documents/Music
#PICTURES=Documents/Pictures
#VIDEOS=Documents/Videos
EOF
