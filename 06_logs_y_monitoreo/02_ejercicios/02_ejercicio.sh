#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — Logrotate personalizado
# =============================================================================

# INSTRUCCIONES:
# Crea una configuración de logrotate para una aplicación ficticia.
#
# 1. Crea el directorio de logs de la app:
#    mkdir -p /tmp/mi_app/logs
#
# 2. Genera logs de prueba:
#    for i in $(seq 1 100); do
#      echo "$(date) INFO Evento número $i" >> /tmp/mi_app/logs/app.log
#    done
#    echo "Archivo tiene $(wc -l < /tmp/mi_app/logs/app.log) líneas"
#
# 3. Crea el archivo /tmp/mi_app_logrotate con esta configuración:
#    /tmp/mi_app/logs/*.log {
#        daily
#        rotate 5
#        compress
#        missingok
#        notifempty
#        create 0644 <tu_usuario> <tu_usuario>
#        dateext
#    }
#    (reemplaza <tu_usuario> con $(whoami))
#
# 4. Ejecuta logrotate manualmente (forzado):
#    sudo logrotate -f /tmp/mi_app_logrotate
#    (puede fallar si tu usuario no coincide — ajusta el create)
#
# 5. Verifica el resultado:
#    ls -lh /tmp/mi_app/logs/
#    El log original debe estar vacío/nuevo
#    El rotado debe estar comprimido (.gz)
#
# 6. Ejecuta logrotate 3 veces más con -f para acumular rotaciones:
#    Añade más líneas al log entre cada ejecución con echo.
#    Verifica que solo conserva 5 rotaciones.
#
# 7. Limpia todo: rm -rf /tmp/mi_app /tmp/mi_app_logrotate
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
