#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Explorar logs del sistema
# =============================================================================

# INSTRUCCIONES:
# Responde cada pregunta ejecutando el comando real:
#
# 1. ¿Cuánto espacio ocupan los logs en /var/log?
#    du -sh /var/log
#    ¿Cuál es el archivo de log más grande?
#    find /var/log -type f -exec du -sh {} \; 2>/dev/null | sort -rh | head -5
#
# 2. ¿Cuándo fue el último reinicio del sistema?
#    last reboot | head -3
#    o: journalctl --list-boots | head -5
#
# 3. ¿Hay errores del kernel recientes?
#    dmesg --level=err 2>/dev/null | tail -10
#    o: dmesg | grep -i error | tail -10
#
# 4. Usa journalctl para mostrar:
#    a) Los últimos 20 mensajes del sistema
#    b) Mensajes de error de las últimas 2 horas
#    c) Logs del servicio SSH (si existe)
#    d) Cuánto espacio ocupa el journal
#
# 5. ¿Quién ha intentado hacer sudo en el sistema?
#    journalctl | grep sudo | tail -10
#    o: grep sudo /var/log/auth.log 2>/dev/null | tail -10
#
# 6. ¿Hay intentos de login fallidos?
#    journalctl | grep -i "failed\|invalid" | tail -10
#
# 7. Muestra los últimos 5 paquetes instalados en tu sistema:
#    Arch:   tail -20 /var/log/pacman.log | grep "installed"
#    Debian: grep "install " /var/log/dpkg.log | tail -5
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
