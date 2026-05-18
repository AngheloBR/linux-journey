#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================
set -euo pipefail

USUARIO=$(whoami)
LOG_DIR="/tmp/mi_app/logs"
LOGROTATE_CONF="/tmp/mi_app_logrotate"

echo "1. Crear directorio:"
mkdir -p "$LOG_DIR"
echo "  $LOG_DIR creado"
echo ""

echo "2. Generar logs de prueba:"
for i in $(seq 1 100); do
    echo "$(date '+%Y-%m-%d %H:%M:%S') INFO Evento número $i" >> "$LOG_DIR/app.log"
done
echo "  Archivo tiene $(wc -l < "$LOG_DIR/app.log") líneas"
echo ""

echo "3. Crear configuración de logrotate:"
cat > "$LOGROTATE_CONF" << EOF
$LOG_DIR/*.log {
    daily
    rotate 5
    compress
    missingok
    notifempty
    create 0644 $USUARIO $USUARIO
    dateext
}
EOF
echo "  Configuración creada en $LOGROTATE_CONF"
cat "$LOGROTATE_CONF"
echo ""

echo "4. Ejecutar logrotate (forzado):"
sudo logrotate -f "$LOGROTATE_CONF" 2>/dev/null && echo "  Rotación exitosa" || \
    echo "  (logrotate requiere sudo)"
echo ""

echo "5. Resultado:"
ls -lh "$LOG_DIR/"
echo ""

echo "6. Acumular 3 rotaciones más:"
for i in $(seq 1 3); do
    echo "Ronda $i de logs" >> "$LOG_DIR/app.log"
    for j in $(seq 1 20); do
        echo "$(date) INFO Entrada $j ronda $i" >> "$LOG_DIR/app.log"
    done
    sudo logrotate -f "$LOGROTATE_CONF" 2>/dev/null || true
    echo "  Rotación $i completada"
done
echo ""
echo "Archivos finales:"
ls -lh "$LOG_DIR/"
echo ""

echo "7. Limpieza:"
rm -rf /tmp/mi_app "$LOGROTATE_CONF"
echo "  Todo eliminado."
