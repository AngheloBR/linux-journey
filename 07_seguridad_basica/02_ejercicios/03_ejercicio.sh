#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Script de hardening check
# =============================================================================

# INSTRUCCIONES:
# Crea un script "hardening_check.sh" que evalúe la seguridad del sistema
# y genere un score de 0 a 100.
#
# Cada verificación suma puntos si pasa:
#
# USUARIOS (20 pts):
#   +5  Solo root tiene UID 0
#   +5  No hay usuarios sin contraseña
#   +5  /etc/shadow tiene permisos 600 o 640
#   +5  /etc/passwd tiene permisos 644
#
# SSH (20 pts, si está instalado):
#   +10  PermitRootLogin no
#   +10  PasswordAuthentication no
#
# SERVICIOS (20 pts):
#   +10  Menos de 15 servicios habilitados al arranque
#   +10  No hay servicios fallidos
#
# KERNEL (20 pts):
#   +5   tcp_syncookies = 1
#   +5   randomize_va_space = 2
#   +5   dmesg_restrict = 1
#   +5   icmp_echo_ignore_broadcasts = 1
#
# FILESYSTEM (20 pts):
#   +10  /tmp tiene sticky bit
#   +5   No hay archivos world-writable fuera de /tmp y /var/tmp
#   +5   umask es 022 o más restrictivo
#
# SALIDA:
#   Para cada verificación: [PASS] o [FAIL] con descripción
#   Al final: Score: XX/100
#   Rating: INSEGURO (<40), MEJORABLE (40-70), BUENO (70-85), EXCELENTE (>85)
#
# Requisitos:
# - set -euo pipefail
# - Colores para PASS/FAIL
# - Funciones separadas por categoría
# - Guardar reporte en /tmp/hardening_$(date +%Y%m%d).txt
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
