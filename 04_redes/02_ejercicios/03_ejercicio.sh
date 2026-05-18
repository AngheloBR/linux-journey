#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Script de diagnóstico de red
# =============================================================================

# INSTRUCCIONES:
# Crea un script "network_check.sh" que haga un diagnóstico completo de red.
#
# Uso: ./network_check.sh [-t <host>] [-p <puerto>] [-v] [-h]
#   -t <host>    Host a diagnosticar (default: 8.8.8.8)
#   -p <puerto>  Puerto a verificar (default: 80)
#   -v           Verbose
#   -h           Ayuda
#
# El script debe hacer estas verificaciones en orden:
#
# 1. INTERFACES
#    Muestra todas las interfaces con ip -br addr
#    Marca en rojo las que estén DOWN
#
# 2. GATEWAY
#    Muestra el gateway por defecto
#    Hace ping al gateway (1 paquete) y muestra si responde
#
# 3. DNS
#    Muestra los servidores DNS de /etc/resolv.conf
#    Intenta resolver "google.com" y muestra si funciona
#
# 4. CONECTIVIDAD INTERNET
#    Ping a 8.8.8.8 (3 paquetes)
#    Muestra latencia promedio
#    Muestra [OK] o [FAIL] según resultado
#
# 5. HOST OBJETIVO (-t)
#    ping al host (3 paquetes)
#    Verificar puerto -p con /dev/tcp
#    curl -s -o /dev/null -w "%{http_code}" al host (si es HTTP)
#
# 6. PUERTOS LOCALES
#    Lista los 5 primeros puertos TCP en escucha
#
# SALIDA:
#    Cada sección con separador y color
#    [OK] en verde, [FAIL] en rojo, [WARN] en amarillo
#    Al final: resumen con cuántas verificaciones pasaron/fallaron
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
