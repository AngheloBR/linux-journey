#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Configurar UFW
# =============================================================================

# INSTRUCCIONES:
# Configura UFW en tu sistema siguiendo estos pasos:
#
# IMPORTANTE: Si estás conectado por SSH, asegúrate de permitir SSH
# ANTES de activar UFW, o te quedarás sin acceso.
#
# 1. Verifica el estado actual de UFW:
#    sudo ufw status
#
# 2. Establece las políticas por defecto:
#    sudo ufw default deny incoming
#    sudo ufw default allow outgoing
#
# 3. Permite los servicios necesarios:
#    sudo ufw allow ssh           → SSH (22)
#    sudo ufw allow 80/tcp        → HTTP
#    sudo ufw allow 443/tcp       → HTTPS
#
# 4. Agrega protección brute-force para SSH:
#    sudo ufw limit ssh
#
# 5. Si tienes servicios adicionales en tu VPS (WireGuard, etc.):
#    sudo ufw allow 51820/udp     → WireGuard (ejemplo)
#
# 6. Activa UFW:
#    sudo ufw enable
#
# 7. Verifica el resultado:
#    sudo ufw status verbose
#    sudo ufw status numbered
#
# 8. Intenta "denegar" una IP específica (usa una IP inventada):
#    sudo ufw deny from 10.10.10.10
#    sudo ufw status numbered     → verifica que aparece
#    sudo ufw delete [número]     → elimínala
#
# 9. ¿Qué diferencia hay entre deny y reject en UFW?
#    Explica con un comentario.
#
# 10. Crea un script que imprima un resumen de las reglas UFW activas
#     en formato tabla: Puerto | Protocolo | Acción | Desde
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
