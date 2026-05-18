#!/usr/bin/env bash
# =============================================================================
# 01_ejercicio.sh
# Ejercicio 1 — Permisos con chmod
# =============================================================================

# INSTRUCCIONES:
# Crea un script que demuestre el manejo de permisos. Todo en /tmp/perm_test/
#
# 1. Crea estos archivos y asígnales los permisos indicados:
#    - publico.txt      → todos pueden leer y escribir (666)
#    - privado.txt      → solo el owner puede leer y escribir (600)
#    - ejecutable.sh    → owner rwx, group r-x, others --- (750)
#    - config.conf      → owner rw, group r, others nada (640)
#    - secreto.key      → solo owner puede leer (400)
#
#    Muestra ls -l de cada uno para verificar.
#
# 2. Usando notación SIMBÓLICA (no octal):
#    - Quita el permiso de escritura a todos en publico.txt
#    - Agrega ejecución al owner en privado.txt
#    - Da permisos completos al grupo en config.conf
#    Muestra el resultado con ls -l
#
# 3. Calcula manualmente (sin ejecutar):
#    ¿Qué permisos da chmod 4755?
#    ¿Qué permisos da chmod 1777?
#    ¿Qué octal equivale a rwxr-x---?
#    Imprime las respuestas como comentarios explicados.
#
# 4. ¿Cuál es tu umask actual?
#    Si creas un archivo ahora, ¿qué permisos tendría?
#    ¿Y un directorio?
#
# 5. Limpia /tmp/perm_test/
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
