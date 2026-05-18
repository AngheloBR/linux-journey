#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Gestión de paquetes
# =============================================================================

# INSTRUCCIONES:
# Responde cada pregunta con el comando real para tu distro:
#
# 1. ¿Cuántos paquetes tienes instalados?
#    Arch:   pacman -Q | wc -l
#    Debian: dpkg -l | grep "^ii" | wc -l
#
# 2. ¿Cuántos paquetes instalaste explícitamente (no como dependencia)?
#    Arch:   pacman -Qe | wc -l
#    Debian: apt-mark showmanual | wc -l
#
# 3. ¿Hay paquetes huérfanos (dependencias ya no necesarias)?
#    Arch:   pacman -Qdt
#    Debian: apt list --auto-removable 2>/dev/null
#    ¿Los eliminarías? ¿Cómo?
#
# 4. ¿Cuánto espacio ocupa el caché de paquetes?
#    Arch:   du -sh /var/cache/pacman/pkg/
#    Debian: du -sh /var/cache/apt/
#    ¿Vale la pena limpiarla?
#
# 5. Busca el paquete "htop" en los repositorios:
#    Arch:   pacman -Ss htop
#    Debian: apt search htop
#    ¿Está instalado? ¿Cuál es la versión disponible?
#
# 6. Muestra información detallada de "bash":
#    Arch:   pacman -Qi bash
#    Debian: dpkg -l bash o apt show bash
#    ¿Cuánto ocupa? ¿Qué versión tienes?
#
# 7. ¿Qué paquete provee el binario /usr/bin/ssh?
#    Arch:   pacman -Qo /usr/bin/ssh
#    Debian: dpkg -S /usr/bin/ssh
#
# 8. Lista los 10 paquetes más grandes instalados:
#    Arch:   pacman -Qi | awk '/^Name/{name=$3} /^Installed Size/{print $4$5, name}' | sort -rh | head -10
#    Debian: dpkg-query -Wf '${Installed-Size}\t${Package}\n' | sort -rn | head -10
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
