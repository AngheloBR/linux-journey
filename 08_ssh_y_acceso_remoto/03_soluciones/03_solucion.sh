#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh — ssh_manager.sh
# Solución — Ejercicio 3
# =============================================================================
set -euo pipefail

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"
CYAN="\033[36m"; BOLD="\033[1m"; RESET="\033[0m"

die()  { echo -e "${ROJO}[ERROR]${RESET} $*" >&2; exit 1; }
ok()   { echo -e "  ${VERDE}[OK]${RESET}   $*"; }
fail() { echo -e "  ${ROJO}[FAIL]${RESET} $*"; }
sep()  { echo -e "${CYAN}${BOLD}─── $1 ────────────────────────────${RESET}"; }

cmd_list() {
    sep "Hosts en ~/.ssh/config"
    if [[ ! -f ~/.ssh/config ]]; then
        echo "  ~/.ssh/config no existe"
        return
    fi
    while IFS= read -r linea; do
        if [[ "$linea" =~ ^Host[[:space:]]+(.+) ]]; then
            host="${BASH_REMATCH[1]}"
            [[ "$host" == "*" ]] && continue
            hostname=$(awk "/^Host $host$/,/^Host /" ~/.ssh/config | grep "HostName" | awk '{print $2}' | head -1)
            user=$(awk "/^Host $host$/,/^Host /" ~/.ssh/config | grep "User " | awk '{print $2}' | head -1)
            port=$(awk "/^Host $host$/,/^Host /" ~/.ssh/config | grep "Port" | awk '{print $2}' | head -1)
            printf "  %-15s → %s@%s:%s\n" "$host" "${user:-?}" "${hostname:-?}" "${port:-22}"
        fi
    done < ~/.ssh/config
}

cmd_check() {
    local host="$1"
    [[ -z "$host" ]] && die "Uso: $0 check <host>"
    local hostname port

    hostname=$(ssh -G "$host" 2>/dev/null | grep "^hostname " | awk '{print $2}')
    port=$(ssh -G "$host" 2>/dev/null | grep "^port " | awk '{print $2}')
    hostname="${hostname:-$host}"; port="${port:-22}"

    sep "Check: $host ($hostname:$port)"

    if ping -c 1 -W 2 "$hostname" &>/dev/null; then
        ok "Ping a $hostname"
    else
        fail "Ping a $hostname — sin respuesta"
    fi

    if timeout 3 bash -c "echo >/dev/tcp/$hostname/$port" 2>/dev/null; then
        ok "Puerto $port TCP abierto"
    else
        fail "Puerto $port TCP cerrado o filtrado"
    fi

    if ssh -o ConnectTimeout=5 -o BatchMode=yes "$host" exit 2>/dev/null; then
        ok "Conexión SSH exitosa"
    else
        fail "Conexión SSH fallida (¿clave instalada?)"
    fi
}

cmd_keygen() {
    local nombre="${1:-id_ed25519_$(date +%Y%m%d)}"
    local ruta="$HOME/.ssh/$nombre"
    sep "Generando clave: $nombre"
    mkdir -p ~/.ssh && chmod 700 ~/.ssh
    ssh-keygen -t ed25519 -C "$(whoami)@$(hostname)" -f "$ruta" -N ""
    chmod 600 "$ruta"
    echo ""
    ok "Clave generada: $ruta"
    echo ""
    echo "  Fingerprint:"
    ssh-keygen -lf "${ruta}.pub"
}

cmd_copy_key() {
    local host="$1"
    [[ -z "$host" ]] && die "Uso: $0 copy-key <host>"
    sep "Copiando clave a $host"
    ssh-copy-id "$host" && ok "Clave instalada" || fail "Error al instalar clave"
    echo ""
    echo "  Verificando acceso sin contraseña..."
    if ssh -o BatchMode=yes -o ConnectTimeout=5 "$host" exit 2>/dev/null; then
        ok "Acceso sin contraseña funciona"
    else
        fail "No se pudo conectar sin contraseña"
    fi
}

cmd_tunnel() {
    local spec="$1" host="$2"
    [[ -z "$spec" || -z "$host" ]] && die "Uso: $0 tunnel <local:remote_host:remote_port> <ssh_host>"
    sep "Creando túnel: $spec vía $host"
    ssh -fN -L "$spec" "$host"
    echo ""
    ok "Túnel activo. PID: $(pgrep -n -f "ssh -fN -L $spec")"
}

cmd_tunnels() {
    sep "Túneles SSH activos"
    ps aux | grep -v grep | grep "ssh -[fN]" | awk '{print "  PID:"$2, $11, $12, $13, $14}' || \
        echo "  No hay túneles activos"
}

cmd_kill_tunnels() {
    sep "Matando túneles SSH"
    count=$(ps aux | grep -v grep | grep -c "ssh -[fN]" || true)
    if [[ "$count" -eq 0 ]]; then
        echo "  No hay túneles activos"
    else
        pkill -f "ssh -[fN]" && ok "$count túnel(es) eliminado(s)" || fail "Error al matar túneles"
    fi
}

# --- Main ---
subcomando="${1:-}"
[[ -z "$subcomando" ]] && {
    echo "Uso: $0 <subcomando> [args]"
    echo "  list, check, keygen, copy-key, tunnel, tunnels, kill-tunnels"
    exit 0
}

shift
case "$subcomando" in
    list)         cmd_list ;;
    check)        cmd_check "${1:-}" ;;
    keygen)       cmd_keygen "${1:-}" ;;
    copy-key)     cmd_copy_key "${1:-}" ;;
    tunnel)       cmd_tunnel "${1:-}" "${2:-}" ;;
    tunnels)      cmd_tunnels ;;
    kill-tunnels) cmd_kill_tunnels ;;
    *)            die "Subcomando desconocido: $subcomando" ;;
esac
echo ""
