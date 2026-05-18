#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================
set -euo pipefail

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"
CYAN="\033[36m"; BOLD="\033[1m"; RESET="\033[0m"

WARN=70; CRIT=85; OUTPUT=""

sep() { echo -e "${CYAN}${BOLD}─── $1 ────────────────────────────${RESET}"; }

barra_uso() {
    local pct="$1"; local ancho=20
    local llenos=$(( pct * ancho / 100 ))
    local vacios=$(( ancho - llenos ))
    printf "[%s%s] %d%%" \
        "$(printf '█%.0s' $(seq 1 $llenos) 2>/dev/null || printf '%*s' "$llenos" | tr ' ' '█')" \
        "$(printf '%*s' "$vacios" | tr ' ' '░')" \
        "$pct"
}

color_pct() {
    local pct="$1"
    if (( pct >= CRIT )); then echo -e "${ROJO}"
    elif (( pct >= WARN )); then echo -e "${AMARILLO}"
    else echo -e "${VERDE}"; fi
}

while getopts ":w:c:o:h" opt; do
    case "$opt" in
        w) WARN="$OPTARG" ;;
        c) CRIT="$OPTARG" ;;
        o) OUTPUT="$OPTARG" ;;
        h) echo "Uso: $0 [-w warn%] [-c crit%] [-o archivo]"; exit 0 ;;
    esac
done

imprimir() {
    echo -e "$*"
    [[ -n "$OUTPUT" ]] && echo -e "$*" >> "$OUTPUT" || true
}

[[ -n "$OUTPUT" ]] && > "$OUTPUT"

imprimir ""
sep "RESUMEN DEL SISTEMA"
imprimir "  Hostname:  $(hostname)"
imprimir "  Fecha:     $(date '+%d/%m/%Y %H:%M:%S')"
imprimir "  Discos:    $(lsblk -d -o NAME | grep -v NAME | wc -l)"
imprimir "  Total:     $(df -h --total | tail -1 | awk '{print $2}')"
imprimir ""

sep "USO POR FILESYSTEM"
alertas=()

while IFS= read -r linea; do
    dispositivo=$(echo "$linea" | awk '{print $1}')
    tipo=$(echo "$linea"       | awk '{print $2}')
    tamano=$(echo "$linea"     | awk '{print $3}')
    usado=$(echo "$linea"      | awk '{print $4}')
    libre=$(echo "$linea"      | awk '{print $5}')
    pct=$(echo "$linea"        | awk '{print $6}' | tr -d '%')
    montaje=$(echo "$linea"    | awk '{print $7}')

    color=$(color_pct "$pct")
    barra=$(barra_uso "$pct")

    printf "  ${BOLD}%s${RESET} → %s\n" "$montaje" "$dispositivo"
    printf "  Tipo: %-8s  Total: %-8s  Usado: %-8s  Libre: %s\n" "$tipo" "$tamano" "$usado" "$libre"
    imprimir "  ${color}${barra}${RESET}"
    imprimir ""

    if (( pct >= CRIT )); then
        alertas+=("CRITICAL: $montaje al ${pct}%")
    elif (( pct >= WARN )); then
        alertas+=("WARNING:  $montaje al ${pct}%")
    fi
done < <(df -hT | grep -v tmpfs | grep -v udev | grep -v Filesystem)

sep "SWAP"
swap_info=$(swapon --show 2>/dev/null)
if [[ -n "$swap_info" ]]; then
    imprimir "$swap_info"
    free -h | grep Swap | awk '{printf "  Usado: %s / %s\n", $3, $2}'
else
    imprimir "  Sin swap activo"
fi
imprimir ""

if [[ "${#alertas[@]}" -gt 0 ]]; then
    sep "ALERTAS"
    for alerta in "${alertas[@]}"; do
        if [[ "$alerta" == CRITICAL* ]]; then
            imprimir "  ${ROJO}⚠ $alerta${RESET}"
        else
            imprimir "  ${AMARILLO}⚠ $alerta${RESET}"
        fi
    done
    imprimir ""
fi

[[ -n "$OUTPUT" ]] && echo -e "${VERDE}Reporte guardado en: $OUTPUT${RESET}"
