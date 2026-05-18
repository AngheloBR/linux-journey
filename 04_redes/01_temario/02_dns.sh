#!/usr/bin/env bash
# =============================================================================
# 02_dns.sh
# DNS y resolución de nombres en Linux
# =============================================================================

# -----------------------------------------------------------------------------
# ¿CÓMO RESUELVE LINUX UN NOMBRE?
# -----------------------------------------------------------------------------
echo "=== Orden de resolución de nombres ==="
cat /etc/nsswitch.conf | grep "^hosts"
echo ""
cat << 'EOF'
El orden típico es:
  hosts: files dns myhostname

1. files → /etc/hosts (local, tiene prioridad)
2. dns   → servidores DNS en /etc/resolv.conf
3. myhostname → el hostname del sistema

Esto significa que puedes "falsificar" dominios en /etc/hosts
para redirigir tráfico localmente.
EOF
echo ""

# -----------------------------------------------------------------------------
# dig — consultas DNS detalladas
# -----------------------------------------------------------------------------
echo "=== dig ==="
cat << 'EOF'
dig es la herramienta más potente para consultas DNS.

USO BÁSICO:
  dig google.com              → consulta A (IPv4)
  dig google.com AAAA         → consulta IPv6
  dig google.com MX           → servidores de correo
  dig google.com NS           → nameservers
  dig google.com TXT          → registros TXT (SPF, DKIM, etc.)
  dig google.com ANY          → todos los registros

OPCIONES ÚTILES:
  dig +short google.com       → solo la IP, sin ruido
  dig +noall +answer google.com → solo la respuesta
  dig @8.8.8.8 google.com     → consultar a un DNS específico
  dig -x 8.8.8.8              → reverse lookup (IP → nombre)
  dig google.com +trace       → traza completa desde root servers
EOF
echo ""

if command -v dig &>/dev/null; then
    echo "--- dig google.com +short ---"
    dig google.com +short 2>/dev/null | head -5
    echo ""

    echo "--- Servidores MX de gmail.com ---"
    dig gmail.com MX +short 2>/dev/null | head -5
    echo ""

    echo "--- Reverse lookup de 8.8.8.8 ---"
    dig -x 8.8.8.8 +short 2>/dev/null
    echo ""
else
    echo "  (dig no instalado — sudo pacman -S bind o sudo apt install dnsutils)"
fi

# -----------------------------------------------------------------------------
# nslookup y host
# -----------------------------------------------------------------------------
echo "=== nslookup / host (alternativas) ==="
cat << 'EOF'
nslookup google.com           → consulta básica interactiva
host google.com               → resolución rápida
host -t MX google.com         → tipo específico
host 8.8.8.8                  → reverse lookup
EOF
echo ""

if command -v host &>/dev/null; then
    echo "--- host google.com ---"
    host google.com 2>/dev/null | head -3
    echo ""
fi

# -----------------------------------------------------------------------------
# Flujo DNS completo
# -----------------------------------------------------------------------------
echo "=== Flujo de una consulta DNS ==="
cat << 'EOF'
Cuando escribes "google.com" en el navegador:

1. Cache local del sistema operativo
2. /etc/hosts
3. Cache del resolver (systemd-resolved o nscd)
4. Servidor DNS configurado (ej: 8.8.8.8)
5. Si el DNS no tiene en cache → consulta recursiva:
   a. Root servers (.) → "no sé, pregunta a .com"
   b. TLD servers (.com) → "no sé, pregunta a google.com NS"
   c. Authoritative server de google.com → "es 142.250.x.x"
6. Respuesta llega → se cachea → se entrega al navegador

TTL (Time To Live): cuánto tiempo se cachea la respuesta.
  dig google.com | grep "IN A" → muestra el TTL en segundos
EOF
echo ""

echo "=== systemd-resolved (DNS moderno) ==="
if command -v resolvectl &>/dev/null; then
    resolvectl status 2>/dev/null | head -20
else
    echo "  (systemd-resolved no disponible)"
fi
