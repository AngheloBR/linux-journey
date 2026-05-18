#!/usr/bin/env bash
# =============================================================================
# 03_mantenimiento.sh
# Mantenimiento del sistema — actualizaciones, limpieza, automatización
# =============================================================================

# -----------------------------------------------------------------------------
# ACTUALIZACIONES
# -----------------------------------------------------------------------------
echo "=== Actualizaciones del sistema ==="
echo ""

cat << 'EOF'
POR QUÉ ACTUALIZAR:
  La mayoría de exploits exitosos aprovechan vulnerabilidades CONOCIDAS
  y ya parchadas. Mantener el sistema actualizado es la medida de
  seguridad más efectiva y simple.

ESTRATEGIAS:
  Rolling release (Arch, CachyOS):
    sudo pacman -Syu              → actualizar todo
    Se recomienda revisar https://archlinux.org/news/ antes de actualizar
    Los paquetes siempre están en la versión más reciente.

  Stable release (Ubuntu LTS, Debian):
    sudo apt update && sudo apt upgrade
    Actualizaciones conservadoras — estabilidad sobre novedad.
    Versiones mayores cada ~2 años.

  Security-only (servidores):
    sudo apt-get install -only-upgrade paquete-nombre
    Solo instalar parches de seguridad, no actualizaciones funcionales.

AUTOMATIZAR ACTUALIZACIONES (Debian/Ubuntu):
  sudo apt install unattended-upgrades
  sudo dpkg-reconfigure unattended-upgrades
  Config: /etc/apt/apt.conf.d/50unattended-upgrades
EOF
echo ""

# -----------------------------------------------------------------------------
# LIMPIEZA DEL SISTEMA
# -----------------------------------------------------------------------------
echo "=== Limpieza del sistema ==="
echo ""

cat << 'EOF'
ARCH / CACHOS:
  sudo pacman -Sc               → limpiar caché (conserva versión instalada)
  sudo pacman -Scc              → limpiar TODO el caché
  sudo pacman -Rns $(pacman -Qtdq)  → eliminar huérfanos
  paru -Syu                     → actualizar + AUR
  
  Ver tamaño del caché:
  du -sh /var/cache/pacman/pkg/

DEBIAN / UBUNTU:
  sudo apt autoremove           → eliminar dependencias no usadas
  sudo apt clean                → limpiar caché de paquetes
  sudo apt autoclean            → solo paquetes obsoletos
  
LIMPIEZA GENERAL:
  sudo journalctl --vacuum-time=30d   → logs de más de 30 días
  sudo journalctl --vacuum-size=500M  → reducir journal a 500MB
  find /tmp -mtime +7 -delete         → archivos /tmp viejos
  find ~/.cache -mtime +30 -delete    → caché de usuario
EOF
echo ""

echo "--- Espacio actual en disco ---"
df -h / 2>/dev/null
echo ""

echo "--- Tamaño del caché de paquetes ---"
if command -v pacman &>/dev/null; then
    du -sh /var/cache/pacman/pkg/ 2>/dev/null
elif [[ -d /var/cache/apt ]]; then
    du -sh /var/cache/apt/ 2>/dev/null
fi
echo ""

# -----------------------------------------------------------------------------
# CRON Y MANTENIMIENTO AUTOMÁTICO
# -----------------------------------------------------------------------------
echo "=== Tareas de mantenimiento programadas ==="
cat << 'EOF'
EJEMPLO DE CRONTAB PARA MANTENIMIENTO:

# /etc/cron.d/mantenimiento
# Limpiar /tmp cada domingo a las 03:00
0 3 * * 0 root find /tmp -type f -mtime +7 -delete

# Limpiar logs viejos cada mes
0 4 1 * * root journalctl --vacuum-time=30d

# Actualizar db de locate cada día
0 5 * * * root updatedb

# Resumen semanal del sistema
0 8 * * 1 anghelo /home/anghelo/scripts/resumen_sistema.sh | \
    mail -s "Resumen semanal $(hostname)" anghelo@dominio.com

SYSTEMD TIMERS (moderno):
  # Ver todos los timers activos
  systemctl list-timers

  # Timers de mantenimiento comunes que ya vienen en el sistema:
  systemd-tmpfiles-clean.timer    → limpia /tmp periódicamente
  man-db.timer                    → actualiza base de datos de man
  logrotate.timer                 → rota logs
  fstrim.timer                    → TRIM para SSDs (si aplica)
EOF
echo ""

echo "--- Timers activos ---"
systemctl list-timers --no-pager 2>/dev/null | head -10
echo ""

# -----------------------------------------------------------------------------
# INFORMACIÓN DEL SISTEMA
# -----------------------------------------------------------------------------
echo "=== Info del sistema ==="
cat << 'EOF'
COMANDOS ÚTILES:
  uname -a              → kernel, arquitectura, hostname
  uname -r              → solo versión del kernel
  hostnamectl           → info completa del sistema (systemd)
  lsb_release -a        → info de la distro (Debian/Ubuntu)
  cat /etc/os-release   → info de la distro (universal)
  cat /proc/version     → versión del kernel
  lscpu                 → info del CPU
  lsmem                 → info de la memoria
  lspci                 → dispositivos PCI
  lsusb                 → dispositivos USB
  dmidecode             → info de hardware (requiere root)
EOF
echo ""

echo "--- Info del sistema actual ---"
hostnamectl 2>/dev/null | head -10 || uname -a
echo ""
cat /etc/os-release | grep -E "^NAME|^VERSION" 2>/dev/null
