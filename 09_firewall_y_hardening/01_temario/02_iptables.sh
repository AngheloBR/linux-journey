#!/usr/bin/env bash
# =============================================================================
# 02_iptables.sh
# iptables — firewall de Linux a bajo nivel
# =============================================================================
# iptables es el firewall nativo del kernel Linux.
# UFW y firewalld son frontends que generan reglas iptables por debajo.
# Conocer iptables es fundamental para entender cómo funciona el firewall.

echo "=== iptables ==="
echo ""

# -----------------------------------------------------------------------------
# CONCEPTOS FUNDAMENTALES
# -----------------------------------------------------------------------------
cat << 'EOF'
TABLAS:
  filter   → tabla principal (permite/bloquea paquetes)
  nat      → traducción de direcciones (NAT, port forwarding)
  mangle   → modificar paquetes
  raw      → procesamiento antes del tracking de conexiones

CHAINS (en la tabla filter):
  INPUT    → paquetes destinados al sistema local
  OUTPUT   → paquetes originados en el sistema local
  FORWARD  → paquetes que pasan por el sistema (routing)

POLÍTICAS POR DEFECTO:
  ACCEPT   → aceptar el paquete
  DROP     → descartar silenciosamente
  REJECT   → descartar con respuesta de error

FLUJO DE UN PAQUETE:
  Entrante:  Red → INPUT chain → Aplicación
  Saliente:  Aplicación → OUTPUT chain → Red
  Forwarding: Red → FORWARD chain → Red
EOF
echo ""

# -----------------------------------------------------------------------------
# COMANDOS BÁSICOS
# -----------------------------------------------------------------------------
cat << 'EOF'
VER REGLAS:
  sudo iptables -L                  → reglas de la tabla filter
  sudo iptables -L -v               → con contadores de paquetes
  sudo iptables -L -n               → sin resolver nombres (más rápido)
  sudo iptables -L -n --line-numbers → con números de línea
  sudo iptables -t nat -L           → tabla NAT

POLÍTICA POR DEFECTO:
  sudo iptables -P INPUT DROP       → bloquear todo lo entrante
  sudo iptables -P OUTPUT ACCEPT    → permitir todo lo saliente
  sudo iptables -P FORWARD DROP     → bloquear forwarding

AGREGAR REGLAS:
  sudo iptables -A INPUT -p tcp --dport 22 -j ACCEPT   → permitir SSH
  sudo iptables -A INPUT -p tcp --dport 80 -j ACCEPT   → HTTP
  sudo iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT
  sudo iptables -A INPUT -i lo -j ACCEPT               → loopback

INSERTAR EN POSICIÓN ESPECÍFICA:
  sudo iptables -I INPUT 1 -p tcp --dport 22 -j ACCEPT → al inicio

ELIMINAR REGLAS:
  sudo iptables -D INPUT -p tcp --dport 22 -j ACCEPT   → por contenido
  sudo iptables -D INPUT 3                             → por número de línea

LIMPIAR TODAS LAS REGLAS:
  sudo iptables -F                  → flush (eliminar todas)
  sudo iptables -X                  → eliminar chains custom
  sudo iptables -Z                  → resetear contadores

GUARDAR Y RESTAURAR:
  sudo iptables-save > /etc/iptables/rules.v4    → guardar
  sudo iptables-restore < /etc/iptables/rules.v4 → restaurar
  
  Para persistencia automática:
    Debian: sudo apt install iptables-persistent
    Arch:   sudo systemctl enable iptables
EOF
echo ""

# -----------------------------------------------------------------------------
# EJEMPLO — configuración básica de servidor
# -----------------------------------------------------------------------------
cat << 'EOF'
EJEMPLO COMPLETO — servidor web seguro:

#!/usr/bin/env bash
# Limpiar reglas existentes
iptables -F
iptables -X

# Políticas por defecto
iptables -P INPUT DROP
iptables -P OUTPUT ACCEPT
iptables -P FORWARD DROP

# Permitir loopback
iptables -A INPUT -i lo -j ACCEPT

# Permitir conexiones establecidas (respuestas a nuestras peticiones)
iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT

# SSH con límite de intentos
iptables -A INPUT -p tcp --dport 22 -m recent --name SSH --update --seconds 60 --hitcount 4 -j DROP
iptables -A INPUT -p tcp --dport 22 -m recent --name SSH --set -j ACCEPT

# HTTP y HTTPS
iptables -A INPUT -p tcp --dport 80 -j ACCEPT
iptables -A INPUT -p tcp --dport 443 -j ACCEPT

# ICMP (ping)
iptables -A INPUT -p icmp --icmp-type echo-request -j ACCEPT

# Loggear paquetes dropeados (opcional)
iptables -A INPUT -j LOG --log-prefix "iptables-DROP: "
EOF
echo ""

echo "--- Reglas actuales ---"
sudo iptables -L -n --line-numbers 2>/dev/null || echo "  (requiere sudo)"
