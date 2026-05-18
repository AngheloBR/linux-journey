#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

echo "1. IPs de github.com:"
echo "  IPv4:"
dig github.com A +short 2>/dev/null | head -3
echo "  IPv6:"
dig github.com AAAA +short 2>/dev/null | head -3
echo ""

echo "2. Nameservers de google.com:"
dig google.com NS +short 2>/dev/null
echo ""

echo "3. Servidores MX de gmail.com:"
dig gmail.com MX +short 2>/dev/null
echo "  El número indica prioridad — menor número = mayor prioridad."
echo ""

echo "4. PTR de 1.1.1.1:"
dig -x 1.1.1.1 +short 2>/dev/null
echo ""

echo "5. Comparando DNS:"
echo "  Via Cloudflare (1.1.1.1):"
dig @1.1.1.1 github.com +short 2>/dev/null | head -3
echo "  Via Google (8.8.8.8):"
dig @8.8.8.8 github.com +short 2>/dev/null | head -3
echo ""

echo "6. TTL de google.com:"
dig google.com A 2>/dev/null | grep "IN\s*A"
echo "  El TTL es cuántos segundos los resolvers pueden cachear la respuesta."
echo ""

echo "7. /etc/hosts temporal:"
echo "127.0.0.1 mi-servidor-local.test" | sudo tee -a /etc/hosts > /dev/null
echo "  Entrada agregada."
ping -c 1 mi-servidor-local.test 2>/dev/null | head -2
sudo sed -i '/mi-servidor-local/d' /etc/hosts
echo "  Entrada eliminada."
