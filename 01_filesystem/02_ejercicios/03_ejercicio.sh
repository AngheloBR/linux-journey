#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Links y tipos de archivos
# =============================================================================

# INSTRUCCIONES:
# Crea un script que demuestre el comportamiento de hard links y symlinks.
#
# 1. Crea /tmp/lj_links_test/ con esta estructura:
#    - original.txt con el texto "versión 1.0"
#
# 2. Crea un hard link llamado hardlink.txt apuntando a original.txt
#    - Muestra los inodes de ambos (deben ser iguales)
#    - Modifica hardlink.txt agregando "editado vía hardlink"
#    - Muestra que original.txt también cambió
#    - Elimina original.txt y muestra que hardlink.txt sigue intacto
#
# 3. Crea un nuevo archivo destino.txt con el texto "soy el destino"
#    - Crea un symlink llamado enlace.txt apuntando a destino.txt
#    - Muestra la flecha del symlink con ls -la
#    - Lee enlace.txt y verifica que muestra el contenido de destino.txt
#    - Elimina destino.txt y muestra el error al intentar leer enlace.txt
#    - Verifica que el symlink "roto" aparece en ls -la
#
# 4. Investiga symlinks reales del sistema:
#    - ¿A dónde apunta /etc/localtime?
#    - ¿A dónde apunta /bin si es un symlink?
#    - Lista los symlinks de /usr/bin/python* si existen
#
# 5. Limpia /tmp/lj_links_test/
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
