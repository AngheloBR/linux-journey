#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — systemctl
# =============================================================================

# INSTRUCCIONES:
# Ejecuta cada comando y anota lo que observas:
#
# 1. Lista todos los servicios activos en tu sistema:
#    systemctl list-units --type=service --state=running
#    ¿Cuántos hay? ¿Cuáles reconoces?
#
# 2. Verifica el estado de estos servicios (si existen en tu sistema):
#    - ssh o sshd
#    - NetworkManager
#    - cron o crond
#    Para cada uno: systemctl status nombre --no-pager
#
# 3. ¿Hay algún servicio fallido?
#    systemctl list-units --type=service --state=failed
#
# 4. Lista los timers activos (equivalente a cron en systemd):
#    systemctl list-timers --no-pager
#
# 5. Muestra las dependencias de NetworkManager:
#    systemctl list-dependencies NetworkManager
#
# 6. ¿Cuánto tardó en arrancar el sistema?
#    systemd-analyze
#    systemd-analyze blame | head -10  → qué servicio tardó más
#
# 7. Muestra el target actual del sistema:
#    systemctl get-default
#    ¿Qué significa ese target?
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
