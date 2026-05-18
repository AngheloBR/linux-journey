#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================
set -euo pipefail

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"
CYAN="\033[36m"; BOLD="\033[1m"; RESET="\033[0m"

SERVICIO=""; PATRON=""; LINEAS=20; SOLO_ERRORES=false; TIEMPO=""

sep() { echo -e "${CYAN}${BOLD}─── $1 ────────────────────────────${RESET}"; }

mostrar_ayuda() {
    cat << EOF
Uso: $0 [-s servicio] [-p patron] [-n lineas] [-e] [-t tiempo] [-h]
  -s  Servicio a analizar
  -p  Patrón a buscar
  -n  Últimas N líneas (default: 20)
  -e  Solo errores y warnings
  -t  Desde: "1 hour ago", "today", "2024-05-17"
  -h  Ayuda
EOF
}

resumen_sistema() {
    sep "Resumen del sistema de logs"
    echo ""
    echo -e "  Espacio de /var/log:"
    du -sh /var/log 2>/dev/null | awk '{print "    " $0}'
    echo ""
    echo "  Top 5 archivos más grandes:"
    find /var/log -type f -exec du -sh {} \; 2>/dev/null | sort -rh | head -5 | \
        awk '{print "    " $0}'
    echo ""
    echo "  Últimos arranques:"
    journalctl --list-boots 2>/dev/null | tail -3 | awk '{print "    " $0}'
    echo ""
    echo "  Errores de hoy:"
    count=$(journalctl -p err --since today --no-pager 2>/dev/null | wc -l)
    echo -e "    ${ROJO}$count errores${RESET} en el journal hoy"
}

modo_servicio() {
    sep "Servicio: $SERVICIO"
    echo ""
    systemctl status "$SERVICIO" --no-pager -l 2>/dev/null | head -8
    echo ""
    sep "Últimas $LINEAS líneas"
    local args=(-u "$SERVICIO" -n "$LINEAS" --no-pager)
    [[ -n "$TIEMPO" ]] && args+=(--since "$TIEMPO")
    journalctl "${args[@]}" 2>/dev/null
    echo ""
    echo -e "  ${ROJO}Errores:${RESET}  $(journalctl -u "$SERVICIO" -p err --no-pager 2>/dev/null | wc -l)"
    echo -e "  ${AMARILLO}Warnings:${RESET} $(journalctl -u "$SERVICIO" -p warning --no-pager 2>/dev/null | wc -l)"
}

modo_patron() {
    sep "Buscando patrón: '$PATRON'"
    echo ""
    local args=(--no-pager -n "$LINEAS")
    [[ -n "$TIEMPO" ]] && args+=(--since "$TIEMPO")
    local count
    count=$(journalctl "${args[@]}" 2>/dev/null | grep -c "$PATRON" || true)
    echo -e "  Ocurrencias: ${CYAN}$count${RESET}"
    echo ""
    journalctl "${args[@]}" 2>/dev/null | grep --color=always "$PATRON" | head -20
}

modo_errores() {
    sep "Errores y warnings"
    echo ""
    local args=(-p warning --no-pager -n "$LINEAS")
    [[ -n "$TIEMPO" ]] && args+=(--since "$TIEMPO")
    journalctl "${args[@]}" 2>/dev/null | \
        awk '{
            if (/err|crit|alert|emerg/) print "\033[31m" $0 "\033[0m"
            else print "\033[33m" $0 "\033[0m"
        }' | head -30
}

while getopts ":s:p:n:et:h" opt; do
    case "$opt" in
        s) SERVICIO="$OPTARG" ;;
        p) PATRON="$OPTARG" ;;
        n) LINEAS="$OPTARG" ;;
        e) SOLO_ERRORES=true ;;
        t) TIEMPO="$OPTARG" ;;
        h) mostrar_ayuda; exit 0 ;;
    esac
done

echo ""
if [[ -n "$SERVICIO" ]]; then
    modo_servicio
elif [[ -n "$PATRON" ]]; then
    modo_patron
elif [[ "$SOLO_ERRORES" == true ]]; then
    modo_errores
else
    resumen_sistema
fi
echo ""
