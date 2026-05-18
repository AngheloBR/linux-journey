#!/usr/bin/env bash
# =============================================================================
# 01_redes_basico.sh
# Redes en Linux — ip, ss, ping, traceroute
# =============================================================================

# -----------------------------------------------------------------------------
# INTERFACES DE RED
# -----------------------------------------------------------------------------
echo "=== Interfaces de red ==="
echo ""

echo "--- ip link (interfaces) ---"
ip link show | head -20
echo ""

echo "--- ip -br link (formato corto) ---"
ip -br link
echo ""

echo "--- ip addr (interfaces + IPs) ---"
ip addr show | head -25
echo ""

echo "--- ip -br addr (formato corto) ---"
ip -br addr
echo ""

# -----------------------------------------------------------------------------
# INFORMACIÓN DE RED
# -----------------------------------------------------------------------------
echo "=== Información de red ==="

echo "--- Tabla de rutas ---"
ip route show
echo ""

echo "--- Gateway por defecto ---"
ip route | grep default
echo ""

echo "--- DNS configurado ---"
cat /etc/resolv.conf
echo ""

# -----------------------------------------------------------------------------
# DIAGNÓSTICO — ping, traceroute
# -----------------------------------------------------------------------------
echo "=== Diagnóstico ==="

echo "--- ping (4 paquetes a Google DNS) ---"
ping -c 4 8.8.8.8 2>/dev/null || echo "  (sin conectividad o ping bloqueado)"
echo ""

echo "--- ping por nombre (DNS) ---"
ping -c 2 google.com 2>/dev/null || echo "  (DNS no resuelve o sin conectividad)"
echo ""

echo "--- traceroute / tracepath ---"
if command -v traceroute &>/dev/null; then
    traceroute -m 5 8.8.8.8 2>/dev/null | head -8
elif command -v tracepath &>/dev/null; then
    tracepath -m 5 8.8.8.8 2>/dev/null | head -8
else
    echo "  (traceroute no instalado)"
fi
echo ""

# -----------------------------------------------------------------------------
# ss — sockets y puertos (reemplaza a netstat)
# -----------------------------------------------------------------------------
echo "=== ss — sockets ==="
cat << 'EOF'
ss es el reemplazo moderno de netstat.

Flags más usados:
  -t   TCP
  -u   UDP
  -l   solo puertos en escucha (listening)
  -n   no resolver nombres (más rápido)
  -p   mostrar proceso que usa el socket
  -a   todos (listening + established)

Combinaciones comunes:
  ss -tlnp    → TCP listening con proceso
  ss -tunlp   → TCP+UDP listening con proceso
  ss -tn      → TCP establecidas
  ss -s       → resumen de estadísticas
EOF
echo ""

echo "--- ss -tlnp (TCP en escucha) ---"
ss -tlnp 2>/dev/null
echo ""

echo "--- ss -s (resumen) ---"
ss -s 2>/dev/null
echo ""

# -----------------------------------------------------------------------------
# /etc/hosts — resolución local
# -----------------------------------------------------------------------------
echo "=== /etc/hosts ==="
cat /etc/hosts
echo ""

echo "=== /etc/resolv.conf — servidores DNS ==="
cat /etc/resolv.conf
