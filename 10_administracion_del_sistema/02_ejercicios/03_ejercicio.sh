#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Script de mantenimiento del sistema
# =============================================================================

# INSTRUCCIONES:
# Crea un script "mantenimiento.sh" que automatice tareas de mantenimiento
# comunes y pueda ejecutarse con cron.
#
# Uso: ./mantenimiento.sh [-u] [-l] [-c] [-r] [-v] [-d] [-h]
#   -u  Actualizar paquetes del sistema
#   -l  Limpiar logs viejos (>30 días)
#   -c  Limpiar caché de paquetes
#   -r  Eliminar paquetes huérfanos
#   -v  Verbose
#   -d  Dry-run
#   -h  Ayuda
#
# Sin flags: ejecutar todo (-u -l -c -r)
#
# TAREAS A IMPLEMENTAR:
#
# actualizar():
#   Detectar gestor (pacman/apt/dnf)
#   Ejecutar actualización
#   Mostrar cuántos paquetes se actualizaron
#
# limpiar_logs():
#   journalctl --vacuum-time=30d
#   find /tmp -type f -mtime +7 -delete (con conteo)
#   Mostrar espacio liberado
#
# limpiar_cache():
#   Según el gestor detectado
#   Mostrar espacio antes y después
#
# eliminar_huerfanos():
#   Según el gestor detectado
#   Mostrar qué se eliminaría / eliminó
#
# REPORTE:
#   Guardar log en ~/.local/logs/mantenimiento_YYYYMMDD.log
#   Al final mostrar: tiempo total, acciones realizadas, espacio liberado
#
# REQUISITOS:
# - set -euo pipefail
# - Detectar gestor de paquetes automáticamente
# - trap EXIT para mostrar resumen incluso si hay errores
# - Colores, separadores, timestamps en el log
# - Con -d no ejecutar nada real
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
