#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3 — Auditoría de permisos
# =============================================================================
set -euo pipefail

ROJO="\033[31m"; AMARILLO="\033[33m"; VERDE="\033[32m"
CYAN="\033[36m"; BOLD="\033[1m"; RESET="\033[0m"

REPORTE="/tmp/auditoria_$(date +%Y%m%d).txt"

log_reporte() { echo -e "$*" | tee -a "$REPORTE"; }

separador() {
    log_reporte ""
    log_reporte "${CYAN}${BOLD}─── $1 ─────────────────────────────────${RESET}"
}

# Header
{
    echo "=============================================="
    echo "  AUDITORÍA DE PERMISOS"
    echo "  Fecha:    $(date '+%d/%m/%Y %H:%M:%S')"
    echo "  Host:     $(hostname)"
    echo "  Usuario:  $(whoami)"
    echo "=============================================="
} | tee "$REPORTE"

# 1. SUID
separador "Archivos SUID"
suid_count=$(find / -maxdepth 4 -perm -4000 -type f 2>/dev/null | wc -l)
log_reporte "${AMARILLO}Total SUID: $suid_count${RESET}"
log_reporte "  (SUID ejecuta el binario como su dueño — riesgoso si el dueño es root)"
find / -maxdepth 4 -perm -4000 -type f 2>/dev/null | head -10 | \
    while read -r f; do log_reporte "  ${AMARILLO}$f${RESET}"; done

# 2. SGID
separador "Archivos SGID"
sgid_count=$(find / -maxdepth 4 -perm -2000 -type f 2>/dev/null | wc -l)
log_reporte "${AMARILLO}Total SGID: $sgid_count${RESET}"
find / -maxdepth 4 -perm -2000 -type f 2>/dev/null | head -10 | \
    while read -r f; do log_reporte "  ${AMARILLO}$f${RESET}"; done

# 3. World-writable
separador "Archivos world-writable"
ww=$(find / -maxdepth 4 -perm -o+w \
    -not -path "/proc/*" -not -path "/sys/*" \
    -type f 2>/dev/null | head -10)
if [[ -n "$ww" ]]; then
    log_reporte "${ROJO}⚠ ARCHIVOS ESCRIBIBLES POR CUALQUIERA:${RESET}"
    echo "$ww" | while read -r f; do log_reporte "  ${ROJO}$f${RESET}"; done
else
    log_reporte "${VERDE}No se encontraron archivos world-writable.${RESET}"
fi

# 4. Directorios world-writable sin sticky bit
separador "Directorios world-writable sin sticky bit"
dirs=$(find / -maxdepth 4 -perm -o+w -not -perm -1000 \
    -type d 2>/dev/null | grep -v proc | grep -v sys | head -10)
if [[ -n "$dirs" ]]; then
    log_reporte "${ROJO}⚠ DIRECTORIOS SIN STICKY BIT:${RESET}"
    echo "$dirs" | while read -r d; do log_reporte "  ${ROJO}$d${RESET}"; done
else
    log_reporte "${VERDE}No se encontraron directorios problemáticos.${RESET}"
fi

# 5. Archivos sin dueño
separador "Archivos sin dueño (orphaned)"
orphaned=$(find / -maxdepth 4 \( -nouser -o -nogroup \) 2>/dev/null | head -10)
if [[ -n "$orphaned" ]]; then
    log_reporte "${AMARILLO}Archivos huérfanos:${RESET}"
    echo "$orphaned" | while read -r f; do log_reporte "  ${AMARILLO}$f${RESET}"; done
else
    log_reporte "${VERDE}No se encontraron archivos huérfanos.${RESET}"
fi

log_reporte ""
log_reporte "=============================================="
log_reporte "  FIN DE LA AUDITORÍA"
log_reporte "=============================================="

echo ""
echo -e "${VERDE}Reporte guardado en: $REPORTE${RESET}"
