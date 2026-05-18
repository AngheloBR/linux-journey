#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Explorar la red
# =============================================================================

# INSTRUCCIONES:
# Responde cada pregunta ejecutando el comando real:
#
# 1. ¿Cuál es tu IP local? ¿Y tu IP pública?
#    IP local: ip -br addr
#    IP pública: curl -s https://api.ipify.org
#
# 2. ¿Cuál es tu gateway por defecto?
#    ip route | grep default
#
# 3. ¿Qué servidores DNS estás usando?
#    cat /etc/resolv.conf
#
# 4. ¿Cuántos puertos TCP están en escucha en tu sistema?
#    ss -tln | wc -l  (resta 1 por el header)
#    Lista todos con ss -tlnp
#
# 5. Haz ping a 8.8.8.8 con solo 3 paquetes y muestra:
#    - Si hay conectividad
#    - La latencia promedio
#
# 6. Resuelve los siguientes dominios con dig +short:
#    - github.com
#    - cloudflare.com
#    - tu propio hostname (hostname -f)
#
# 7. Comprueba si estos puertos están abiertos en localhost:
#    22, 80, 443, 3000, 8080
#    Usa: bash -c "echo >/dev/tcp/localhost/PUERTO" 2>/dev/null
#    Muestra [ABIERTO] o [CERRADO] para cada uno.
#
# 8. ¿Qué hay en /etc/hosts?
#    ¿Para qué sirve la entrada "127.0.0.1 localhost"?
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
