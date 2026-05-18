#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Claves SSH y ~/.ssh/config
# =============================================================================

# INSTRUCCIONES:
# Practica la configuración básica de SSH:
#
# 1. ¿Tienes claves SSH generadas?
#    ls -la ~/.ssh/
#    Si no tienes, genera una:
#    ssh-keygen -t ed25519 -C "$(whoami)@$(hostname)"
#    (usa passphrase vacía para practicar sin contraseña)
#
# 2. Muestra el contenido de tu clave pública:
#    cat ~/.ssh/id_ed25519.pub
#    ¿Cuál es el formato? (tipo clave comentario)
#
# 3. Verifica los permisos de ~/.ssh/:
#    ls -la ~/.ssh/
#    ¿Son correctos? (700 para el dir, 600 para claves privadas)
#    Si no: chmod 700 ~/.ssh && chmod 600 ~/.ssh/id_ed25519
#
# 4. Crea o edita ~/.ssh/config con una entrada para tu VPS:
#    Host vps
#        HostName 137.131.238.173
#        User anghelo
#        IdentityFile ~/.ssh/mi_vps_oracle.key
#        Port 22
#        ServerAliveInterval 60
#
#    Verifica la sintaxis:
#    ssh -G vps | head -10
#
# 5. Si tienes acceso a un servidor (tu VPS):
#    a) Conéctate con: ssh vps
#    b) Ejecuta un comando remoto: ssh vps 'uname -a && uptime'
#    c) Copia un archivo: scp ~/.bashrc vps:~/bashrc_backup
#
# 6. Muestra el fingerprint de tu clave:
#    ssh-keygen -lf ~/.ssh/id_ed25519.pub
#    ¿Para qué sirve el fingerprint?
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
