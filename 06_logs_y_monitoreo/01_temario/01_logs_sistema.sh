#!/usr/bin/env bash
# =============================================================================
# 01_logs_sistema.sh
# Logs del sistema en Linux — /var/log, syslog, dmesg
# =============================================================================

# -----------------------------------------------------------------------------
# ESTRUCTURA DE /var/log
# -----------------------------------------------------------------------------
echo "=== Directorios y archivos de log ==="
ls -lh /var/log/ 2>/dev/null | grep -v "^total" | head -20
echo ""

cat << 'EOF'
ARCHIVOS DE LOG IMPORTANTES:
  /var/log/syslog        → log general del sistema (Debian/Ubuntu)
  /var/log/messages      → log general (RHEL/Arch)
  /var/log/auth.log      → autenticación, sudo, SSH (Debian/Ubuntu)
  /var/log/secure        → autenticación (RHEL/Arch)
  /var/log/kern.log      → mensajes del kernel
  /var/log/dmesg         → mensajes de arranque del kernel
  /var/log/boot.log      → log del proceso de arranque
  /var/log/faillog       → intentos de login fallidos
  /var/log/lastlog       → último login de cada usuario
  /var/log/wtmp          → historial de logins (binario, leer con last)
  /var/log/btmp          → logins fallidos (binario, leer con lastb)
  /var/log/apt/          → logs de instalaciones (Debian/Ubuntu)
  /var/log/pacman.log    → logs de pacman (Arch)
  /var/log/nginx/        → logs de Nginx
  /var/log/apache2/      → logs de Apache
  /var/log/mysql/        → logs de MySQL
EOF
echo ""

# -----------------------------------------------------------------------------
# dmesg — mensajes del kernel
# -----------------------------------------------------------------------------
echo "=== dmesg — mensajes del kernel ==="
echo ""

echo "--- Últimos 10 mensajes del kernel ---"
dmesg | tail -10
echo ""

echo "--- Errores del kernel ---"
dmesg --level=err,crit,alert,emerg 2>/dev/null | head -10 || \
    dmesg | grep -iE "error|fail|warn" | head -10
echo ""

echo "--- dmesg con timestamps legibles ---"
dmesg -T 2>/dev/null | tail -5 || dmesg | tail -5
echo ""

# -----------------------------------------------------------------------------
# Leer logs de texto
# -----------------------------------------------------------------------------
echo "=== Leer logs ==="
echo ""

# Encontrar el log principal según la distro
if [[ -f /var/log/syslog ]]; then
    LOG_PRINCIPAL="/var/log/syslog"
elif [[ -f /var/log/messages ]]; then
    LOG_PRINCIPAL="/var/log/messages"
else
    LOG_PRINCIPAL=""
fi

if [[ -n "$LOG_PRINCIPAL" ]]; then
    echo "--- Últimas 10 líneas de $LOG_PRINCIPAL ---"
    sudo tail -10 "$LOG_PRINCIPAL" 2>/dev/null || tail -10 "$LOG_PRINCIPAL" 2>/dev/null
    echo ""

    echo "--- Errores en $LOG_PRINCIPAL (últimas 24h) ---"
    grep -i "error\|failed\|critical" "$LOG_PRINCIPAL" 2>/dev/null | tail -5 || \
        echo "  (sin acceso o sin errores recientes)"
else
    echo "  Log principal no encontrado (puede estar en journalctl)"
fi
echo ""

# -----------------------------------------------------------------------------
# Logs de autenticación
# -----------------------------------------------------------------------------
echo "=== Logs de autenticación ==="
echo ""

AUTH_LOG=""
[[ -f /var/log/auth.log ]] && AUTH_LOG="/var/log/auth.log"
[[ -f /var/log/secure ]]   && AUTH_LOG="/var/log/secure"

if [[ -n "$AUTH_LOG" ]]; then
    echo "--- Últimos intentos sudo ---"
    sudo grep "sudo" "$AUTH_LOG" 2>/dev/null | tail -5 || \
        echo "  (sin acceso)"
    echo ""

    echo "--- Intentos SSH fallidos ---"
    sudo grep "Failed password" "$AUTH_LOG" 2>/dev/null | tail -5 || \
        echo "  (sin acceso o sin intentos fallidos)"
fi
echo ""

echo "--- last (historial de logins) ---"
last -n 10 2>/dev/null
echo ""

echo "--- who (conectados ahora) ---"
who
