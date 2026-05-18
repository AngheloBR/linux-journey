#!/usr/bin/env bash
# =============================================================================
# 03_auditd_hardening.sh
# auditd y hardening básico del sistema
# =============================================================================

# -----------------------------------------------------------------------------
# auditd — sistema de auditoría del kernel
# -----------------------------------------------------------------------------
echo "=== auditd ==="
cat << 'EOF'
auditd registra eventos del kernel: accesos a archivos, llamadas al sistema,
cambios de usuarios, uso de sudo, etc.

INSTALAR:
  sudo pacman -S audit         → Arch
  sudo apt install auditd      → Debian/Ubuntu

COMANDOS:
  sudo systemctl start auditd
  sudo systemctl enable auditd
  sudo auditctl -l             → ver reglas activas
  sudo auditctl -s             → estado del subsistema

AGREGAR REGLAS:
  # Monitorear acceso a /etc/passwd
  sudo auditctl -w /etc/passwd -p rwxa -k passwd_watch

  # Monitorear llamadas al sistema de ejecución
  sudo auditctl -a always,exit -F arch=b64 -S execve -k exec_watch

  # Monitorear escalada de privilegios
  sudo auditctl -a always,exit -F arch=b64 -S setuid -k priv_esc

VER LOGS:
  sudo ausearch -k passwd_watch          → buscar por clave
  sudo ausearch -m USER_LOGIN            → intentos de login
  sudo ausearch -ts today -i             → eventos de hoy
  sudo aureport                          → reporte general
  sudo aureport --auth                   → reporte de autenticación
  sudo aureport --failed                 → eventos fallidos

CONFIGURACIÓN PERSISTENTE:
  /etc/audit/rules.d/audit.rules
EOF
echo ""

echo "--- Estado de auditd ---"
if command -v auditctl &>/dev/null; then
    sudo auditctl -s 2>/dev/null | head -10 || echo "  (requiere sudo)"
else
    echo "  auditd no instalado"
fi
echo ""

# -----------------------------------------------------------------------------
# HARDENING BÁSICO DEL SISTEMA
# -----------------------------------------------------------------------------
echo "=== Hardening básico ==="
cat << 'EOF'
KERNEL — /etc/sysctl.d/99-hardening.conf:

# Deshabilitar IPv6 si no se usa
net.ipv6.conf.all.disable_ipv6 = 1

# Proteger contra SYN flood
net.ipv4.tcp_syncookies = 1

# No aceptar redirects ICMP
net.ipv4.conf.all.accept_redirects = 0
net.ipv4.conf.all.send_redirects = 0

# Ignorar pings broadcast
net.ipv4.icmp_echo_ignore_broadcasts = 1

# Proteger contra IP spoofing
net.ipv4.conf.all.rp_filter = 1

# Deshabilitar core dumps (evitar filtración de datos)
fs.suid_dumpable = 0

# Limitar acceso a dmesg (no root)
kernel.dmesg_restrict = 1

# Aleatorizar layout de memoria (ASLR)
kernel.randomize_va_space = 2

Aplicar: sudo sysctl -p /etc/sysctl.d/99-hardening.conf
EOF
echo ""

echo "--- Valores actuales relevantes ---"
echo "  tcp_syncookies:      $(sysctl -n net.ipv4.tcp_syncookies 2>/dev/null)"
echo "  randomize_va_space:  $(sysctl -n kernel.randomize_va_space 2>/dev/null)"
echo "  dmesg_restrict:      $(sysctl -n kernel.dmesg_restrict 2>/dev/null)"
echo ""

echo "=== Checklist de hardening básico ==="
cat << 'EOF'
[ ] Actualizar el sistema regularmente
[ ] Deshabilitar servicios innecesarios
[ ] Cerrar puertos no usados (ufw/iptables)
[ ] PermitRootLogin no en sshd_config
[ ] PasswordAuthentication no (solo claves SSH)
[ ] Cambiar puerto SSH por defecto (opcional)
[ ] Configurar fail2ban para SSH
[ ] umask 027 en /etc/profile
[ ] Revisar archivos SUID/SGID regularmente
[ ] Activar y configurar auditd
[ ] Limitar acceso sudo al mínimo necesario
[ ] Revisar /etc/crontab y cron de usuarios
[ ] Deshabilitar compiladores en servidores de producción
[ ] Cifrar /home y /tmp si contienen datos sensibles
EOF
