#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh — mantenimiento.sh
# Solución — Ejercicio 3
# =============================================================================
set -euo pipefail

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"
CYAN="\033[36m"; BOLD="\033[1m"; RESET="\033[0m"

DO_UPDATE=false; DO_LOGS=false; DO_CACHE=false; DO_HUERFANOS=false
DO_ALL=true; VERBOSE=false; DRY_RUN=false
INICIO=$(date +%s)
ACCIONES=0
LOG_DIR="$HOME/.local/logs"
LOG_FILE="$LOG_DIR/mantenimiento_$(date +%Y%m%d).log"

# Detectar gestor
GESTOR=""
command -v pacman &>/dev/null && GESTOR="pacman"
command -v apt    &>/dev/null && GESTOR="apt"
command -v dnf    &>/dev/null && GESTOR="dnf"

sep()    { echo -e "${CYAN}${BOLD}─── $1 ────────────────────────────${RESET}"; }
log()    { echo -e "$*"; mkdir -p "$LOG_DIR"; echo -e "$*" >> "$LOG_FILE" 2>/dev/null || true; }
verb()   { [[ "$VERBOSE" == true ]] && log "  ${CYAN}$*${RESET}" || true; }
dry()    { log "  ${CYAN}[DRY]${RESET} $*"; }
ok()     { log "  ${VERDE}[OK]${RESET} $1"; (( ACCIONES++ )); }
warn()   { log "  ${AMARILLO}[WARN]${RESET} $1"; }

resumen() {
    local fin; fin=$(date +%s)
    local duracion=$(( fin - INICIO ))
    echo ""
    sep "Resumen"
    log "  Acciones realizadas: $ACCIONES"
    log "  Tiempo total:        ${duracion}s"
    log "  Log guardado en:     $LOG_FILE"
}
trap resumen EXIT

actualizar() {
    sep "Actualizando paquetes"
    if [[ "$DRY_RUN" == true ]]; then
        case "$GESTOR" in
            pacman) dry "pacman -Syu" ;;
            apt)    dry "apt update && apt upgrade" ;;
            dnf)    dry "dnf update" ;;
        esac
        return
    fi
    case "$GESTOR" in
        pacman) sudo pacman -Syu --noconfirm 2>/dev/null && ok "Sistema actualizado" ;;
        apt)    sudo apt update -q && sudo apt upgrade -y -q && ok "Sistema actualizado" ;;
        dnf)    sudo dnf update -y && ok "Sistema actualizado" ;;
        *)      warn "Gestor no detectado" ;;
    esac
}

limpiar_logs() {
    sep "Limpiando logs"
    if [[ "$DRY_RUN" == true ]]; then
        dry "journalctl --vacuum-time=30d"
        dry "find /tmp -type f -mtime +7 -delete"
        return
    fi
    sudo journalctl --vacuum-time=30d 2>/dev/null && ok "Journal: logs >30 días eliminados"
    tmp_count=$(find /tmp -type f -mtime +7 2>/dev/null | wc -l)
    find /tmp -type f -mtime +7 -delete 2>/dev/null
    ok "/tmp: $tmp_count archivos viejos eliminados"
}

limpiar_cache() {
    sep "Limpiando caché"
    if [[ "$DRY_RUN" == true ]]; then
        case "$GESTOR" in
            pacman) dry "pacman -Sc" ;;
            apt)    dry "apt clean && apt autoclean" ;;
        esac
        return
    fi
    case "$GESTOR" in
        pacman)
            antes=$(du -sh /var/cache/pacman/pkg/ 2>/dev/null | cut -f1)
            sudo pacman -Sc --noconfirm 2>/dev/null
            despues=$(du -sh /var/cache/pacman/pkg/ 2>/dev/null | cut -f1)
            ok "Caché: $antes → $despues" ;;
        apt)
            sudo apt clean && sudo apt autoclean && ok "Caché APT limpiada" ;;
    esac
}

eliminar_huerfanos() {
    sep "Eliminando huérfanos"
    if [[ "$DRY_RUN" == true ]]; then
        case "$GESTOR" in
            pacman) dry "pacman -Rns \$(pacman -Qtdq)" ;;
            apt)    dry "apt autoremove" ;;
        esac
        return
    fi
    case "$GESTOR" in
        pacman)
            huerfanos=$(pacman -Qtdq 2>/dev/null || true)
            if [[ -n "$huerfanos" ]]; then
                echo "$huerfanos" | sudo pacman -Rns - --noconfirm 2>/dev/null
                ok "Huérfanos eliminados"
            else
                warn "No hay paquetes huérfanos"
            fi ;;
        apt)
            sudo apt autoremove -y 2>/dev/null && ok "Dependencias huérfanas eliminadas" ;;
    esac
}

while getopts ":ulcrvdh" opt; do
    case "$opt" in
        u) DO_UPDATE=true;    DO_ALL=false ;;
        l) DO_LOGS=true;      DO_ALL=false ;;
        c) DO_CACHE=true;     DO_ALL=false ;;
        r) DO_HUERFANOS=true; DO_ALL=false ;;
        v) VERBOSE=true ;;
        d) DRY_RUN=true ;;
        h) echo "Uso: $0 [-u] [-l] [-c] [-r] [-v] [-d] [-h]"; exit 0 ;;
    esac
done

echo ""
log "$(date '+%Y-%m-%d %H:%M:%S') — Mantenimiento iniciado en $(hostname)"
[[ "$DRY_RUN" == true ]] && log "${AMARILLO}Modo dry-run activo${RESET}"
echo ""

if [[ "$DO_ALL" == true ]]; then
    actualizar; limpiar_logs; limpiar_cache; eliminar_huerfanos
else
    [[ "$DO_UPDATE"    == true ]] && actualizar
    [[ "$DO_LOGS"      == true ]] && limpiar_logs
    [[ "$DO_CACHE"     == true ]] && limpiar_cache
    [[ "$DO_HUERFANOS" == true ]] && eliminar_huerfanos
fi
