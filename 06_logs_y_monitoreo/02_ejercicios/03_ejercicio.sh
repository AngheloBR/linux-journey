#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Analizador de logs
# =============================================================================

# INSTRUCCIONES:
# Crea un script "log_analyzer.sh" que analice logs del sistema.
#
# Uso: ./log_analyzer.sh [-s <servicio>] [-p <patron>] [-n <lineas>]
#                        [-e] [-t <tiempo>] [-h]
#   -s <servicio>  Analizar logs de un servicio específico (journalctl -u)
#   -p <patron>    Buscar patrón en los logs (grep)
#   -n <n>         Mostrar últimas N líneas (default: 20)
#   -e             Solo mostrar errores y warnings
#   -t <tiempo>    Desde hace X tiempo: "1 hour ago", "today", "2024-05-17"
#   -h             Ayuda
#
# El script debe:
#
# 1. Sin flags: mostrar resumen del sistema de logs:
#    - Espacio total de /var/log
#    - Top 5 archivos más grandes
#    - Últimos 3 arranques (journalctl --list-boots)
#    - Conteo de errores en el journal hoy
#
# 2. Con -s <servicio>:
#    - Estado del servicio (systemctl status)
#    - Últimas -n líneas de sus logs
#    - Conteo de errores/warnings
#
# 3. Con -p <patron>:
#    - Buscar el patrón en journalctl
#    - Mostrar líneas con número de ocurrencias
#    - Resaltar el patrón en rojo (grep --color o sed)
#
# 4. Con -e:
#    - Solo errores y warnings
#    - Agrupar por servicio
#    - Mostrar timestamp del primero y último error
#
# Requisitos:
# - set -euo pipefail
# - getopts
# - Colores y separadores
# - Funciones separadas para cada modo
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
