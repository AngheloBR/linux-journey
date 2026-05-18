#!/usr/bin/env bash
# =============================================================================
# 01_ufw.sh
# UFW — Uncomplicated Firewall
# =============================================================================
# UFW es la interfaz simplificada sobre iptables.
# Ideal para configurar un firewall básico sin conocer iptables en profundidad.

echo "=== UFW ==="
echo ""

# -----------------------------------------------------------------------------
# INSTALACIÓN Y ESTADO
# -----------------------------------------------------------------------------
echo "--- Estado actual ---"
sudo ufw status verbose 2>/dev/null || echo "  (UFW no disponible o requiere sudo)"
echo ""

cat << 'EOF'
INSTALAR:
  sudo pacman -S ufw         → Arch/CachyOS
  sudo apt install ufw       → Debian/Ubuntu

COMANDOS BÁSICOS:
  sudo ufw enable            → activar (persiste entre reinicios)
  sudo ufw disable           → desactivar
  sudo ufw reload            → recargar reglas
  sudo ufw reset             → resetear a configuración limpia
  sudo ufw status            → ver estado y reglas
  sudo ufw status verbose    → más detalle
  sudo ufw status numbered   → con números para eliminar
EOF
echo ""

# -----------------------------------------------------------------------------
# REGLAS BÁSICAS
# -----------------------------------------------------------------------------
cat << 'EOF'
POLÍTICA POR DEFECTO (lo más importante):
  sudo ufw default deny incoming   → bloquear todo lo entrante
  sudo ufw default allow outgoing  → permitir todo lo saliente
  (Esta es la base de un firewall correcto)

PERMITIR SERVICIOS:
  sudo ufw allow ssh               → puerto 22 TCP
  sudo ufw allow 22/tcp            → equivalente
  sudo ufw allow 80/tcp            → HTTP
  sudo ufw allow 443/tcp           → HTTPS
  sudo ufw allow 8080              → puerto específico
  sudo ufw allow 3000:3010/tcp     → rango de puertos

PERMITIR POR IP:
  sudo ufw allow from 192.168.1.0/24          → toda la red local
  sudo ufw allow from 10.0.0.5 to any port 22 → solo esa IP a SSH
  sudo ufw allow from 192.168.1.100           → esa IP a cualquier puerto

DENEGAR:
  sudo ufw deny 8080/tcp
  sudo ufw deny from 1.2.3.4

ELIMINAR REGLAS:
  sudo ufw status numbered         → ver números
  sudo ufw delete 3               → eliminar regla #3
  sudo ufw delete allow 8080      → eliminar por descripción

LIMITAR (protección brute-force):
  sudo ufw limit ssh               → máx 6 intentos en 30s desde la misma IP
EOF
echo ""

# -----------------------------------------------------------------------------
# CONFIGURACIÓN TÍPICA PARA UN VPS
# -----------------------------------------------------------------------------
cat << 'EOF'
CONFIGURACIÓN TÍPICA PARA UN VPS:
  sudo ufw default deny incoming
  sudo ufw default allow outgoing
  sudo ufw allow ssh               # o el puerto que uses
  sudo ufw allow 80/tcp
  sudo ufw allow 443/tcp
  sudo ufw limit ssh               # protección brute-force
  sudo ufw enable

VERIFICAR:
  sudo ufw status verbose

RESULTADO ESPERADO:
  Status: active
  Default: deny (incoming), allow (outgoing)
  
  To                         Action      From
  --                         ------      ----
  22/tcp                     LIMIT IN    Anywhere
  80/tcp                     ALLOW IN    Anywhere
  443/tcp                    ALLOW IN    Anywhere
EOF
echo ""

echo "=== Perfil de aplicaciones disponibles ==="
sudo ufw app list 2>/dev/null || echo "  (requiere sudo)"
