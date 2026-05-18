#!/usr/bin/env bash
# =============================================================================
# 03_fail2ban.sh
# fail2ban — protección contra fuerza bruta
# =============================================================================
# fail2ban monitorea logs del sistema y bloquea IPs que tienen
# comportamiento sospechoso (demasiados intentos fallidos).

echo "=== fail2ban ==="
echo ""

# -----------------------------------------------------------------------------
# INSTALACIÓN Y FUNCIONAMIENTO
# -----------------------------------------------------------------------------
cat << 'EOF'
INSTALAR:
  sudo pacman -S fail2ban      → Arch/CachyOS
  sudo apt install fail2ban    → Debian/Ubuntu

INICIAR:
  sudo systemctl enable fail2ban
  sudo systemctl start fail2ban

CÓMO FUNCIONA:
  1. Monitorea archivos de log (auth.log, sshd, nginx, etc.)
  2. Detecta patrones de fallo (regex configurables)
  3. Si una IP supera el límite de intentos en el tiempo configurado:
     → Agrega una regla iptables para bloquear esa IP
     → Después del bantime, la IP es liberada automáticamente

JAILS:
  Un "jail" es una configuración de monitoreo para un servicio.
  fail2ban trae jails predefinidos para: ssh, nginx, apache, etc.
EOF
echo ""

# -----------------------------------------------------------------------------
# CONFIGURACIÓN
# -----------------------------------------------------------------------------
cat << 'EOF'
ARCHIVOS DE CONFIGURACIÓN:
  /etc/fail2ban/fail2ban.conf      → config principal (NO modificar)
  /etc/fail2ban/jail.conf          → jails predefinidos (NO modificar)
  /etc/fail2ban/jail.local         → TUS cambios (crear este)
  /etc/fail2ban/filter.d/          → filtros (regex para detectar ataques)
  /etc/fail2ban/action.d/          → acciones (ban, email, etc.)

CONFIGURACIÓN RECOMENDADA (/etc/fail2ban/jail.local):

[DEFAULT]
bantime  = 1h          # cuánto tiempo dura el ban
findtime = 10m         # ventana de tiempo para contar intentos
maxretry = 5           # intentos fallidos antes del ban
backend  = systemd     # leer logs de journald (moderno)
banaction = iptables-multiport

[sshd]
enabled  = true
port     = 22          # o tu puerto SSH
logpath  = %(sshd_log)s
maxretry = 3           # más estricto para SSH
bantime  = 24h

[nginx-http-auth]
enabled = true

[nginx-botsearch]
enabled = true
EOF
echo ""

# -----------------------------------------------------------------------------
# COMANDOS DE GESTIÓN
# -----------------------------------------------------------------------------
cat << 'EOF'
ESTADO Y MONITOREO:
  sudo fail2ban-client status                → estado general
  sudo fail2ban-client status sshd           → estado del jail SSH
  sudo fail2ban-client get sshd banip        → IPs baneadas en SSH

GESTIÓN MANUAL:
  sudo fail2ban-client set sshd banip 1.2.3.4    → banear IP manualmente
  sudo fail2ban-client set sshd unbanip 1.2.3.4  → desbanear IP
  sudo fail2ban-client reload                     → recargar config

LOGS:
  sudo journalctl -u fail2ban -f             → logs en tiempo real
  sudo tail -f /var/log/fail2ban.log         → log de fail2ban
EOF
echo ""

echo "--- Estado de fail2ban ---"
if command -v fail2ban-client &>/dev/null; then
    sudo fail2ban-client status 2>/dev/null || echo "  fail2ban no está corriendo"
else
    echo "  fail2ban no instalado"
fi
echo ""

# -----------------------------------------------------------------------------
# CREAR UN FILTRO PERSONALIZADO
# -----------------------------------------------------------------------------
cat << 'EOF'
CREAR FILTRO PERSONALIZADO:
# /etc/fail2ban/filter.d/mi-app.conf
[Definition]
failregex = ^<HOST> .* "GET /login.*" 4[0-9]{2}
ignoreregex =

# /etc/fail2ban/jail.local (agregar):
[mi-app]
enabled  = true
filter   = mi-app
logpath  = /var/log/nginx/access.log
maxretry = 10
bantime  = 30m

PROBAR UN FILTRO:
  sudo fail2ban-regex /var/log/auth.log /etc/fail2ban/filter.d/sshd.conf
  (muestra cuántas líneas coinciden con el filtro)
EOF
