#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Auditoría rápida de seguridad
# =============================================================================

# INSTRUCCIONES:
# Ejecuta cada verificación y anota los hallazgos:
#
# 1. USUARIOS:
#    a) ¿Cuántos usuarios tienen shell válida?
#       grep -v "/nologin\|/false" /etc/passwd
#    b) ¿Algún usuario tiene UID 0 además de root?
#       awk -F: '$3 == 0' /etc/passwd
#    c) ¿Hay usuarios sin contraseña?
#       sudo awk -F: '$2 == "" {print $1}' /etc/shadow
#
# 2. PERMISOS:
#    a) ¿Cuáles son los permisos de /etc/shadow?
#       stat /etc/shadow
#    b) ¿Cuáles son los permisos de /etc/passwd?
#       stat /etc/passwd
#    c) ¿/tmp tiene sticky bit?
#       ls -ld /tmp
#
# 3. SUID/SGID:
#    a) Lista todos los binarios SUID del sistema
#       find / -perm -4000 -type f 2>/dev/null
#    b) ¿Alguno te parece sospechoso? ¿Por qué?
#
# 4. PUERTOS:
#    a) ¿Qué puertos están escuchando externamente?
#       ss -tlnp (observa la columna Local Address)
#    b) ¿Hay puertos escuchando en 0.0.0.0 que no deberían?
#
# 5. SERVICIOS:
#    a) Lista todos los servicios habilitados
#       systemctl list-unit-files --state=enabled --type=service
#    b) ¿Hay alguno que no reconoces o que no debería estar activo?
#
# 6. SSH (si está instalado):
#    grep -E "PermitRootLogin|PasswordAuthentication|Port" \
#         /etc/ssh/sshd_config 2>/dev/null
#    ¿Están configurados de forma segura?
#
# Escribe tu solución debajo con los resultados reales de tu sistema:
# -----------------------------------------------------------------------------
