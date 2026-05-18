#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Script de hardening completo
# =============================================================================

# INSTRUCCIONES:
# Crea un script "hardening.sh" que aplique configuraciones de seguridad
# reales a un sistema Linux. Debe ser idempotente (seguro de ejecutar
# múltiples veces).
#
# Uso: ./hardening.sh [-d] [-h]
#   -d  Dry-run (muestra qué haría sin ejecutar)
#   -h  Ayuda
#
# SECCIONES A IMPLEMENTAR:
#
# 1. KERNEL PARAMS (sysctl):
#    Aplicar en /etc/sysctl.d/99-hardening.conf:
#    - net.ipv4.tcp_syncookies = 1
#    - net.ipv4.conf.all.accept_redirects = 0
#    - net.ipv4.conf.all.send_redirects = 0
#    - net.ipv4.icmp_echo_ignore_broadcasts = 1
#    - kernel.randomize_va_space = 2
#    - net.ipv4.conf.all.rp_filter = 1
#    Luego: sudo sysctl -p /etc/sysctl.d/99-hardening.conf
#
# 2. SSH HARDENING:
#    Crear /etc/ssh/sshd_config.d/99-hardening.conf con:
#    - PermitRootLogin no
#    - PasswordAuthentication no
#    - MaxAuthTries 3
#    - X11Forwarding no
#    - ClientAliveInterval 300
#    Luego: sudo sshd -t && sudo systemctl reload sshd
#
# 3. UFW:
#    - default deny incoming
#    - default allow outgoing
#    - allow ssh
#    - limit ssh
#    - enable
#
# 4. PERMISOS DE ARCHIVOS CRÍTICOS:
#    Verificar y corregir:
#    - /etc/passwd → 644
#    - /etc/shadow → 640
#    - /etc/group  → 644
#    - ~/.ssh/     → 700 (si existe)
#
# 5. REPORTE FINAL:
#    Mostrar qué se aplicó y qué ya estaba correcto.
#    Guardar en /var/log/hardening_$(date +%Y%m%d).log
#
# REQUISITOS:
# - Con -d muestra cada acción pero NO la ejecuta
# - Verificar antes de aplicar (idempotente)
# - die() si algo crítico falla
# - Colores y separadores
# - set -euo pipefail
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
