#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Explorar el almacenamiento
# =============================================================================

# INSTRUCCIONES:
# Responde cada pregunta ejecutando el comando real:
#
# 1. ¿Cuántos discos tiene tu sistema?
#    ¿Cuántas particiones tiene cada uno?
#    Usa lsblk y lsblk -f
#
# 2. ¿Cuánto espacio total, usado y libre tiene tu sistema?
#    Usa df -h y excluye tmpfs y udev.
#    ¿Cuál es el filesystem con menos espacio libre?
#
# 3. ¿Qué tipo de filesystem tiene tu partición raíz (/)?
#    Usa lsblk -f o df -T
#
# 4. ¿Cuánto espacio ocupan estos directorios?
#    /usr, /var, /home, /tmp
#    Usa du -sh para cada uno.
#    ¿Cuál es el más grande?
#
# 5. ¿Cuál es el archivo más grande en /var/log?
#    find /var/log -type f -exec du -sh {} \; 2>/dev/null | sort -rh | head -5
#
# 6. ¿Tiene tu sistema swap activado?
#    swapon --show
#    free -h
#    ¿Cuánto swap está siendo usado?
#
# 7. ¿Cuál es el UUID de tu partición raíz?
#    sudo blkid | grep "/$"  o  lsblk -o NAME,UUID | grep tu_particion
#
# 8. Muestra el contenido de /etc/fstab y explica cada línea
#    con un comentario.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
