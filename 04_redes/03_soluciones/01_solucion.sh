#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

echo "1. IPs:"
echo "  Local:"
ip -br addr | grep -v "^lo"
echo "  Pública:"
curl -s --max-time 5 https://api.ipify.org 2>/dev/null && echo "" || echo "  (sin conectividad)"
echo ""

echo "2. Gateway:"
ip route | grep default
echo ""

echo "3. DNS:"
grep "^nameserver" /etc/resolv.conf
echo ""

echo "4. Puertos TCP en escucha:"
total=$(ss -tln | wc -l)
echo "  Total: $(( total - 1 ))"
ss -tlnp
echo ""

echo "5. Ping a 8.8.8.8:"
if ping -c 3 8.8.8.8 &>/dev/null; then
    latencia=$(ping -c 3 8.8.8.8 2>/dev/null | tail -1 | awk -F'/' '{print $5}')
    echo "  [OK] Conectividad disponible. Latencia promedio: ${latencia}ms"
else
    echo "  [FAIL] Sin conectividad"
fi
echo ""

echo "6. Resolución DNS:"
for dominio in github.com cloudflare.com "$(hostname -f 2>/dev/null || hostname)"; do
    ip=$(dig "$dominio" +short 2>/dev/null | head -1)
    printf "  %-30s → %s\n" "$dominio" "${ip:-no resuelve}"
done
echo ""

echo "7. Puertos locales:"
puertos=(22 80 443 3000 8080)
for puerto in "${puertos[@]}"; do
    if timeout 1 bash -c "echo >/dev/tcp/localhost/$puerto" 2>/dev/null; then
        printf "  \033[32m[ABIERTO]\033[0m  %s\n" "$puerto"
    else
        printf "  \033[90m[CERRADO]\033[0m %s\n" "$puerto"
    fi
done
echo ""

echo "8. /etc/hosts:"
cat /etc/hosts
echo ""
echo "  127.0.0.1 localhost → garantiza que 'localhost' siempre resuelve"
echo "  a la interfaz loopback, independientemente del DNS."
