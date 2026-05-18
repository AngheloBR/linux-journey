#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — Túneles SSH
# =============================================================================

# INSTRUCCIONES:
# Practica los túneles SSH (necesitas tu VPS u otro servidor):
#
# 1. TÚNEL LOCAL — acceder a un servicio remoto localmente:
#    En tu VPS corre un servidor HTTP simple:
#    ssh vps 'python3 -m http.server 9999 &'
#
#    Luego crea un túnel local:
#    ssh -fN -L 8888:localhost:9999 vps
#
#    Verifica que el túnel existe:
#    ss -tlnp | grep 8888
#
#    Accede al servicio:
#    curl http://localhost:8888
#
#    Mata el túnel:
#    pkill -f "ssh -fN -L 8888"
#
# 2. SOCKS PROXY — navegar a través del VPS:
#    ssh -fN -D 1080 vps
#
#    Verifica:
#    ss -tlnp | grep 1080
#
#    Prueba el proxy:
#    curl --socks5 localhost:1080 https://api.ipify.org
#    (debe mostrar la IP de tu VPS, no la tuya)
#
#    Mata el proxy:
#    pkill -f "ssh -fN -D 1080"
#
# 3. COMANDO REMOTO CON ssh:
#    a) Ver uptime del VPS:   ssh vps 'uptime'
#    b) Ver espacio disco:    ssh vps 'df -h'
#    c) Ver últimos logs:     ssh vps 'journalctl -n 20 --no-pager'
#    d) Ejecutar script local en el servidor remoto:
#       ssh vps 'bash -s' < mi_script_local.sh
#
# 4. RSYNC sobre SSH (backup incremental):
#    rsync -avz ~/proyectos/ vps:~/backup_proyectos/
#    rsync -avz --delete ~/proyectos/ vps:~/backup_proyectos/
#    (--delete elimina en remoto lo que no está en local)
#
# Si no tienes VPS, documenta los comandos y explica qué haría cada uno.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
