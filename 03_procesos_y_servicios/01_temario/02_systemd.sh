#!/usr/bin/env bash
# =============================================================================
# 02_systemd.sh
# systemd — gestión de servicios en Linux moderno
# =============================================================================
# systemd es el init system de la mayoría de distros modernas.
# Gestiona el arranque del sistema, los servicios, los logs y más.
# PID 1 siempre es systemd (o su equivalente).

echo "=== PID 1 ==="
ps -p 1 -o pid,comm,args | head -2
echo ""

# -----------------------------------------------------------------------------
# systemctl — controlar servicios
# -----------------------------------------------------------------------------
echo "=== systemctl — comandos esenciales ==="
cat << 'EOF'
ESTADO:
  systemctl status nombre       → estado detallado del servicio
  systemctl is-active nombre    → ¿está corriendo? (0=sí, 1=no)
  systemctl is-enabled nombre   → ¿arranca con el sistema?
  systemctl list-units --type=service --state=running  → todos los activos

CONTROLAR:
  sudo systemctl start nombre   → iniciar
  sudo systemctl stop nombre    → detener
  sudo systemctl restart nombre → reiniciar (stop + start)
  sudo systemctl reload nombre  → recargar config sin reiniciar
  sudo systemctl enable nombre  → activar al arranque
  sudo systemctl disable nombre → desactivar al arranque
  sudo systemctl mask nombre    → deshabilitar completamente (no se puede iniciar)
  sudo systemctl unmask nombre  → revertir mask

SISTEMA:
  sudo systemctl reboot         → reiniciar sistema
  sudo systemctl poweroff       → apagar
  sudo systemctl suspend        → suspender
  sudo systemctl daemon-reload  → recargar configuración de systemd
EOF
echo ""

# -----------------------------------------------------------------------------
# Ver servicios
# -----------------------------------------------------------------------------
echo "=== Servicios activos ==="
systemctl list-units --type=service --state=running --no-pager | head -15
echo ""

echo "=== Servicios fallidos ==="
systemctl list-units --type=service --state=failed --no-pager 2>/dev/null | head -10
echo ""

# -----------------------------------------------------------------------------
# Unidades de systemd — tipos
# -----------------------------------------------------------------------------
echo "=== Tipos de unidades systemd ==="
cat << 'EOF'
.service   → servicios (nginx, ssh, postgresql)
.socket    → sockets (activan servicios on-demand)
.timer     → equivalente a cron jobs
.mount     → puntos de montaje
.target    → grupos de unidades (multi-user.target, graphical.target)
.path      → monitoreo de archivos/directorios
EOF
echo ""

echo "=== Targets disponibles ==="
systemctl list-units --type=target --no-pager | head -10
echo ""

# -----------------------------------------------------------------------------
# Crear un servicio personalizado
# -----------------------------------------------------------------------------
echo "=== Crear un servicio propio ==="
cat << 'EOF'
Archivo: /etc/systemd/system/mi-servicio.service

[Unit]
Description=Mi servicio personalizado
After=network.target

[Service]
Type=simple
User=anghelo
WorkingDirectory=/home/anghelo/scripts
ExecStart=/usr/bin/bash /home/anghelo/scripts/mi_script.sh
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target

Después:
  sudo systemctl daemon-reload
  sudo systemctl enable mi-servicio
  sudo systemctl start mi-servicio
  systemctl status mi-servicio
EOF
