#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================
set -euo pipefail

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"
CYAN="\033[36m"; GRIS="\033[90m"; BOLD="\033[1m"; RESET="\033[0m"

HOST_OBJETIVO="8.8.8.8"
PUERTO=80
VERBOSE=false
CHECKS_OK=0
CHECKS_FAIL=0

ok()   { echo -e "  ${VERDE}[OK]${RESET}   $*";   (( CHECKS_OK++ )); }
fail() { echo -e "  ${ROJO}[FAIL]${RESET} $*"; (( CHECKS_FAIL++ )); }
warn() { echo -e "  ${AMARILLO}[WARN]${RESET} $*"; }
sep()  { echo -e "${CYAN}${BOLD}─── $1 ─────────────────────────────${RESET}"; }
verb() { [[ "$VERBOSE" == true ]] && echo -e "  ${GRIS}$*${RESET}" || true; }

mostrar_ayuda() {
    cat << EOF
Uso: $0 [-t host] [-p puerto] [-v] [-h]
  -t  Host objetivo (default: 8.8.8.8)
  -p  Puerto a verificar (default: 80)
  -v  Verbose
  -h  Ayuda
EOF
}

while getopts ":t:p:vh" opt; do
    case "$opt" in
        t) HOST_OBJETIVO="$OPTARG" ;;
        p) PUERTO="$OPTARG" ;;
        v) VERBOSE=true ;;
        h) mostrar_ayuda; exit 0 ;;
    esac
done

echo ""
sep "INTERFACES"
while IFS= read -r linea; do
    estado=$(echo "$linea" | awk '{print $2}')
    if [[ "$estado" == "DOWN" ]]; then
        echo -e "  ${ROJO}$linea${RESET}"
    else
        echo -e "  ${VERDE}$linea${RESET}"
    fi
done < <(ip -br addr 2>/dev/null)
echo ""

sep "GATEWAY"
gateway=$(ip route | grep default | awk '{print $3}' | head -1)
if [[ -n "$gateway" ]]; then
    ok "Gateway: $gateway"
    verb "Haciendo ping al gateway..."
    if ping -c 1 -W 2 "$gateway" &>/dev/null; then
        ok "Gateway responde al ping"
    else
        warn "Gateway no responde al ping"
    fi
else
    fail "No se encontró gateway"
fi
echo ""

sep "DNS"
dns_servers=$(grep "^nameserver" /etc/resolv.conf | awk '{print $2}')
echo "  Servidores: $(echo "$dns_servers" | tr '\n' ' ')"
if dig google.com +short &>/dev/null 2>&1 || host google.com &>/dev/null 2>&1; then
    ok "DNS resuelve google.com correctamente"
else
    fail "DNS no puede resolver google.com"
fi
echo ""

sep "CONECTIVIDAD INTERNET"
if ping -c 3 -W 3 8.8.8.8 &>/dev/null; then
    latencia=$(ping -c 3 8.8.8.8 2>/dev/null | tail -1 | awk -F'/' '{print $5}')
    ok "Internet disponible. Latencia: ${latencia}ms"
else
    fail "Sin conectividad a Internet (8.8.8.8)"
fi
echo ""

sep "HOST OBJETIVO: $HOST_OBJETIVO"
if ping -c 3 -W 3 "$HOST_OBJETIVO" &>/dev/null; then
    ok "ping a $HOST_OBJETIVO: OK"
else
    fail "ping a $HOST_OBJETIVO: sin respuesta"
fi

if timeout 2 bash -c "echo >/dev/tcp/$HOST_OBJETIVO/$PUERTO" 2>/dev/null; then
    ok "Puerto $PUERTO en $HOST_OBJETIVO: ABIERTO"
else
    warn "Puerto $PUERTO en $HOST_OBJETIVO: CERRADO"
fi
echo ""

sep "PUERTOS LOCALES"
ss -tlnp --no-header 2>/dev/null | head -5 | \
    awk '{printf "  %-25s %s\n", $4, $6}'
echo ""

sep "RESUMEN"
total=$(( CHECKS_OK + CHECKS_FAIL ))
echo -e "  ${VERDE}Pasaron: $CHECKS_OK${RESET} / $total"
[[ "$CHECKS_FAIL" -gt 0 ]] && echo -e "  ${ROJO}Fallaron: $CHECKS_FAIL${RESET} / $total"
echo ""
