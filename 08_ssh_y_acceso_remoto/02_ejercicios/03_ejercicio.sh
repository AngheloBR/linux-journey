#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Script de gestión SSH
# =============================================================================

# INSTRUCCIONES:
# Crea un script "ssh_manager.sh" que facilite operaciones SSH comunes.
#
# Uso: ./ssh_manager.sh <subcomando> [argumentos]
#
# SUBCOMANDOS:
#
#   list
#     Muestra todos los hosts definidos en ~/.ssh/config
#     Formato: nombre → usuario@host:puerto
#
#   check <host>
#     Verifica si el host es accesible:
#     - Ping al hostname/IP
#     - Conexión TCP al puerto SSH
#     - Intento de conexión SSH con timeout de 5s
#     Muestra [OK]/[FAIL] para cada verificación
#
#   keygen [nombre]
#     Genera un nuevo par de claves Ed25519
#     nombre default: "id_ed25519_$(date +%Y%m%d)"
#     Guarda en ~/.ssh/
#     Muestra el fingerprint al final
#
#   copy-key <host>
#     Copia la clave pública predeterminada al host
#     Equivalente a ssh-copy-id
#     Verifica que la clave fue instalada intentando conectar sin contraseña
#
#   tunnel <local_port>:<remote_host>:<remote_port> <ssh_host>
#     Crea un túnel local en background
#     Ejemplo: ./ssh_manager.sh tunnel 3307:localhost:3306 vps
#     Muestra el PID del túnel
#
#   tunnels
#     Lista los túneles SSH activos (procesos ssh -L o -D)
#
#   kill-tunnels
#     Mata todos los túneles SSH en background
#
# Requisitos:
# - set -euo pipefail
# - Colores y separadores
# - Manejo de errores con die()
# - Validar que los argumentos necesarios están presentes
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
