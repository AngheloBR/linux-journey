#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================
set -euo pipefail

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"
CYAN="\033[36m"; GRIS="\033[90m"; BOLD="\033[1m"; RESET="\033[0m"

TOP_CPU=5; TOP_MEM=5
SHOW_SERVICIOS=false; SHOW_ZOMBIES=false; SHOW_ALL=true

separador() { echo -e "${CYAN}${BOLD}─── $1 ────────────────────────────${RESET}"; }

mostrar_ayuda() {
    cat << EOF
Uso: $0 [-p n] [-m n] [-s] [-z] [-h]
  -p <n>  Top N por CPU (default: 5)
  -m <n>  Top N por memoria (default: 5)
  -s      Verificar servicios
  -z      Buscar zombies
  -h      Ayuda
EOF
}

panel_cpu() {
    separador "Top $TOP_CPU procesos por CPU"
    printf "  %-5s %-12s %-8s %-6s %s\n" "RANK" "USER" "PID" "%CPU" "COMMAND"
    local rank=1
    ps aux --sort=-%cpu --no-headers | head -"$TOP_CPU" | \
    while read -r line; do
        user=$(echo "$line" | awk '{print $1}')
        pid=$(echo  "$line" | awk '{print $2}')
        cpu=$(echo  "$line" | awk '{print $3}')
        cmd=$(echo  "$line" | awk '{print $11}' | xargs basename 2>/dev/null)
        printf "  %-5s %-12s %-8s %-6s %s\n" "$rank" "$user" "$pid" "$cpu" "$cmd"
        (( rank++ ))
    done
    echo ""
}

panel_mem() {
    separador "Top $TOP_MEM procesos por Memoria"
    printf "  %-5s %-12s %-8s %-6s %-10s %s\n" "RANK" "USER" "PID" "%MEM" "RSS(KB)" "COMMAND"
    local rank=1
    ps aux --sort=-%mem --no-headers | head -"$TOP_MEM" | \
    while read -r line; do
        user=$(echo "$line" | awk '{print $1}')
        pid=$(echo  "$line" | awk '{print $2}')
        mem=$(echo  "$line" | awk '{print $4}')
        rss=$(echo  "$line" | awk '{print $6}')
        cmd=$(echo  "$line" | awk '{print $11}' | xargs basename 2>/dev/null)
        printf "  %-5s %-12s %-8s %-6s %-10s %s\n" "$rank" "$user" "$pid" "$mem" "$rss" "$cmd"
        (( rank++ ))
    done
    echo ""
}

panel_servicios() {
    separador "Estado de servicios"
    local servicios=("ssh" "sshd" "NetworkManager" "cron" "crond" "ufw" "firewalld" "fail2ban")
    for srv in "${servicios[@]}"; do
        if systemctl list-unit-files --no-pager 2>/dev/null | grep -q "^${srv}"; then
            if systemctl is-active --quiet "$srv" 2>/dev/null; then
                printf "  ${VERDE}[✓]${RESET} %-20s activo\n" "$srv"
            else
                printf "  ${GRIS}[–]${RESET} %-20s inactivo\n" "$srv"
            fi
        fi
    done
    echo ""
}

panel_zombies() {
    separador "Procesos zombie"
    local zombies
    zombies=$(ps aux | awk '$8 == "Z" {print $2, $3, $11}')
    if [[ -z "$zombies" ]]; then
        echo -e "  ${VERDE}No se encontraron procesos zombie ✓${RESET}"
    else
        printf "  ${ROJO}%-8s %-8s %s${RESET}\n" "PID" "PPID" "COMMAND"
        echo "$zombies" | while read -r line; do
            echo -e "  ${ROJO}$line${RESET}"
        done
    fi
    echo ""
}

while getopts ":p:m:szh" opt; do
    case "$opt" in
        p) TOP_CPU="$OPTARG"; SHOW_ALL=false ;;
        m) TOP_MEM="$OPTARG"; SHOW_ALL=false ;;
        s) SHOW_SERVICIOS=true; SHOW_ALL=false ;;
        z) SHOW_ZOMBIES=true; SHOW_ALL=false ;;
        h) mostrar_ayuda; exit 0 ;;
    esac
done

if [[ "$SHOW_ALL" == true ]]; then
    panel_cpu; panel_mem; panel_servicios; panel_zombies
else
    [[ "$TOP_CPU" -gt 0 ]] && panel_cpu || true
    [[ "$TOP_MEM" -gt 0 ]] && panel_mem || true
    [[ "$SHOW_SERVICIOS" == true ]] && panel_servicios
    [[ "$SHOW_ZOMBIES"   == true ]] && panel_zombies
fi
