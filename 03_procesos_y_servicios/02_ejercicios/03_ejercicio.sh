#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Monitor de procesos y servicios
# =============================================================================

# INSTRUCCIONES:
# Crea un script "monitor_ps.sh" que muestre un panel de procesos y servicios.
#
# El script acepta estos flags:
#   -p <n>   Top N procesos por CPU (default: 5)
#   -m <n>   Top N procesos por memoria (default: 5)
#   -s       Verificar estado de servicios críticos
#   -z       Buscar procesos zombie
#   -h       Ayuda
#
# PANEL DE PROCESOS (-p):
#   ─── Top N procesos por CPU ──────────────
#     RANK  USER       PID    %CPU  COMMAND
#     1     anghelo    1234   15.2  firefox
#     ...
#
# PANEL DE MEMORIA (-m):
#   ─── Top N procesos por Memoria ──────────
#     RANK  USER       PID    %MEM  RSS      COMMAND
#     1     anghelo    5678   8.3   1.2GB    electron
#     ...
#
# SERVICIOS (-s):
#   Lista de servicios a verificar:
#   ssh, sshd, NetworkManager, cron, crond, ufw, firewalld, fail2ban
#   Para cada uno muestra si está activo o inactivo con color.
#
# ZOMBIES (-z):
#   Busca procesos en estado Z y lista: PID PPID COMMAND
#   Si no hay: "No se encontraron procesos zombie ✓"
#
# Requisitos:
# - getopts para los flags
# - Si no se pasa ningún flag: mostrar todo (equivalente a -p 5 -m 5 -s -z)
# - Colores para activo/inactivo/zombie
# - set -euo pipefail
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
