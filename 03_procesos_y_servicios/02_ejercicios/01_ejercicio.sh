#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Explorar procesos
# =============================================================================

# INSTRUCCIONES:
# Responde cada pregunta ejecutando el comando real:
#
# 1. ¿Cuántos procesos están corriendo en este momento?
#    (ps aux | wc -l, resta 1 por el header)
#
# 2. ¿Cuál es el proceso que más CPU está usando ahora mismo?
#    Muestra: PID, usuario, %CPU, comando
#
# 3. ¿Cuál es el proceso que más memoria está usando?
#    Muestra: PID, usuario, %MEM, VSZ, RSS, comando
#
# 4. ¿Cuántos procesos tiene tu usuario corriendo?
#
# 5. Muestra el árbol de procesos de tu usuario (ps --forest)
#
# 6. Lanza este proceso en background:
#    sleep 120 &
#    Luego:
#    a) Muestra su PID
#    b) Verifica que existe con kill -0
#    c) Envíale SIGTERM
#    d) Verifica que ya no existe
#
# 7. ¿Qué proceso tiene el PID 1 en tu sistema?
#    Muestra sus argumentos completos.
#
# 8. Usa pgrep para encontrar todos los procesos de tu usuario
#    y muestra nombre + PID con pgrep -u $(whoami) -l
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
