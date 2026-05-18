#!/usr/bin/env bash
# =============================================================================
# 02_logrotate.sh
# logrotate — rotación automática de logs
# =============================================================================
# Los logs crecen indefinidamente. logrotate los rota, comprime y elimina
# los viejos automáticamente.

echo "=== logrotate ==="
echo ""

# -----------------------------------------------------------------------------
# CONFIGURACIÓN
# -----------------------------------------------------------------------------
echo "--- Configuración principal ---"
echo "  /etc/logrotate.conf        → config global"
echo "  /etc/logrotate.d/          → configs por aplicación"
echo ""

if [[ -f /etc/logrotate.conf ]]; then
    echo "--- /etc/logrotate.conf ---"
    cat /etc/logrotate.conf | grep -v "^#" | grep -v "^$" | head -20
    echo ""
fi

echo "--- Configs en /etc/logrotate.d/ ---"
ls /etc/logrotate.d/ 2>/dev/null | head -15
echo ""

# -----------------------------------------------------------------------------
# SINTAXIS DE LOGROTATE
# -----------------------------------------------------------------------------
cat << 'EOF'
EJEMPLO DE CONFIGURACIÓN:
/var/log/mi-app/*.log {
    daily               # rotar diariamente
    missingok           # no error si el log no existe
    rotate 14           # conservar 14 rotaciones
    compress            # comprimir logs rotados con gzip
    delaycompress       # comprimir en la siguiente rotación (no en la actual)
    notifempty          # no rotar si está vacío
    create 0640 anghelo anghelo  # crear nuevo log con estos permisos/dueño
    sharedscripts       # ejecutar scripts solo una vez aunque haya varios logs
    postrotate
        systemctl reload mi-servicio  # recargar después de rotar
    endscript
}

OPCIONES COMUNES:
  daily / weekly / monthly / yearly  → frecuencia
  rotate N                           → cuántas rotaciones conservar
  size 100M                          → rotar si supera 100MB
  compress / nocompress              → comprimir o no
  dateext                            → usar fecha en el nombre rotado
  maxage 30                          → eliminar logs de más de 30 días
  copytruncate                       → copiar y truncar (para apps que no reabren)
  su root adm                        → ejecutar como usuario:grupo específico
EOF
echo ""

# -----------------------------------------------------------------------------
# COMANDOS DE LOGROTATE
# -----------------------------------------------------------------------------
echo "=== Comandos ==="
cat << 'EOF'
EJECUTAR:
  sudo logrotate /etc/logrotate.conf         → rotación manual
  sudo logrotate -f /etc/logrotate.conf      → forzar aunque no sea el momento
  sudo logrotate -d /etc/logrotate.conf      → dry-run (simular)
  sudo logrotate -v /etc/logrotate.conf      → verbose

POR CONFIG ESPECÍFICA:
  sudo logrotate -f /etc/logrotate.d/nginx   → solo nginx

VER ESTADO:
  cat /var/lib/logrotate/status              → última rotación de cada log
  cat /var/lib/logrotate.status              → alternativa
EOF
echo ""

if [[ -f /var/lib/logrotate/status ]]; then
    echo "--- Estado de logrotate (últimas 10 entradas) ---"
    tail -10 /var/lib/logrotate/status
elif [[ -f /var/lib/logrotate.status ]]; then
    tail -10 /var/lib/logrotate.status
fi
echo ""

# -----------------------------------------------------------------------------
# VER UNA CONFIG REAL
# -----------------------------------------------------------------------------
if [[ -f /etc/logrotate.d/nginx ]]; then
    echo "--- Config de Nginx ---"
    cat /etc/logrotate.d/nginx
elif [[ -f /etc/logrotate.d/syslog ]]; then
    echo "--- Config de syslog ---"
    cat /etc/logrotate.d/syslog
fi
