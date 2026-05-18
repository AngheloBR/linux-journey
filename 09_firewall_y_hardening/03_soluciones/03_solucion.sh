#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh — hardening.sh
# Solución — Ejercicio 3
# =============================================================================
set -euo pipefail

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"
CYAN="\033[36m"; BOLD="\033[1m"; RESET="\033[0m"

DRY_RUN=false
LOG="/var/log/hardening_$(date +%Y%m%d).log"
APLICADOS=0; YA_OK=0; FALLIDOS=0

die()    { echo -e "${ROJO}[FATAL]${RESET} $*" >&2; exit 1; }
sep()    { echo -e "${CYAN}${BOLD}─── $1 ────────────────────────────${RESET}"; }
aplicar(){ echo -e "  ${VERDE}[APLICADO]${RESET} $1"; (( APLICADOS++ )); echo "[APLICADO] $1" >> "$LOG" 2>/dev/null || true; }
ya_ok()  { echo -e "  ${AMARILLO}[YA OK]${RESET}   $1"; (( YA_OK++ )); }
seco()   { echo -e "  ${CYAN}[DRY-RUN]${RESET} $1"; }

ejecutar() {
    local desc="$1"; shift
    if [[ "$DRY_RUN" == true ]]; then
        seco "$desc: $*"
    else
        if "$@" 2>/dev/null; then
            aplicar "$desc"
        else
            echo -e "  ${ROJO}[FAIL]${RESET}    $desc" >&2
            (( FALLIDOS++ ))
        fi
    fi
}

[[ "$EUID" -ne 0 && "$DRY_RUN" == false ]] && die "Ejecutar como root o con sudo (o usa -d para dry-run)"

while getopts ":dh" opt; do
    case "$opt" in
        d) DRY_RUN=true ;;
        h) echo "Uso: $0 [-d] [-h]"; exit 0 ;;
    esac
done

echo ""
echo "$(date '+%Y-%m-%d %H:%M:%S') — Hardening iniciado" | tee -a "$LOG" 2>/dev/null || true
echo ""

# --- 1. KERNEL ---
sep "Parámetros del kernel"
SYSCTL_FILE="/etc/sysctl.d/99-hardening.conf"

declare -A params=(
    ["net.ipv4.tcp_syncookies"]="1"
    ["net.ipv4.conf.all.accept_redirects"]="0"
    ["net.ipv4.conf.all.send_redirects"]="0"
    ["net.ipv4.icmp_echo_ignore_broadcasts"]="1"
    ["kernel.randomize_va_space"]="2"
    ["net.ipv4.conf.all.rp_filter"]="1"
)

for param in "${!params[@]}"; do
    expected="${params[$param]}"
    current=$(sysctl -n "$param" 2>/dev/null || echo "")
    if [[ "$current" == "$expected" ]]; then
        ya_ok "$param = $expected"
    else
        ejecutar "sysctl $param=$expected" sysctl -w "$param=$expected"
    fi
done

if [[ "$DRY_RUN" == false ]]; then
    {
        for param in "${!params[@]}"; do
            echo "$param = ${params[$param]}"
        done
    } > "$SYSCTL_FILE" 2>/dev/null || true
fi
echo ""

# --- 2. SSH ---
sep "Hardening SSH"
SSH_CONF="/etc/ssh/sshd_config.d/99-hardening.conf"

declare -A ssh_params=(
    ["PermitRootLogin"]="no"
    ["PasswordAuthentication"]="no"
    ["MaxAuthTries"]="3"
    ["X11Forwarding"]="no"
    ["ClientAliveInterval"]="300"
)

if [[ -f /etc/ssh/sshd_config ]]; then
    for param in "${!ssh_params[@]}"; do
        expected="${ssh_params[$param]}"
        current=$(grep "^$param" /etc/ssh/sshd_config 2>/dev/null | awk '{print $2}')
        if [[ "$current" == "$expected" ]]; then
            ya_ok "SSH $param = $expected"
        else
            ejecutar "SSH $param=$expected" bash -c "mkdir -p /etc/ssh/sshd_config.d && echo '$param $expected' >> $SSH_CONF"
        fi
    done
    if [[ "$DRY_RUN" == false ]] && sshd -t 2>/dev/null; then
        systemctl reload sshd 2>/dev/null && aplicar "sshd recargado" || true
    fi
else
    echo -e "  ${AMARILLO}[SKIP]${RESET} SSH no instalado"
fi
echo ""

# --- 3. UFW ---
sep "Firewall UFW"
if command -v ufw &>/dev/null; then
    if ufw status 2>/dev/null | grep -q "inactive"; then
        ejecutar "ufw default deny incoming"  ufw default deny incoming
        ejecutar "ufw default allow outgoing" ufw default allow outgoing
        ejecutar "ufw allow ssh"              ufw allow ssh
        ejecutar "ufw limit ssh"              ufw limit ssh
        ejecutar "ufw enable"                 bash -c "echo y | ufw enable"
    else
        ya_ok "UFW ya está activo"
    fi
else
    echo -e "  ${AMARILLO}[SKIP]${RESET} UFW no instalado"
fi
echo ""

# --- 4. PERMISOS ---
sep "Permisos de archivos críticos"
declare -A archivos=(
    ["/etc/passwd"]="644"
    ["/etc/shadow"]="640"
    ["/etc/group"]="644"
)

for archivo in "${!archivos[@]}"; do
    expected="${archivos[$archivo]}"
    if [[ -f "$archivo" ]]; then
        actual=$(stat -c "%a" "$archivo")
        if [[ "$actual" == "$expected" ]]; then
            ya_ok "$archivo → $expected"
        else
            ejecutar "chmod $expected $archivo" chmod "$expected" "$archivo"
        fi
    fi
done

if [[ -d ~/.ssh ]]; then
    ssh_perm=$(stat -c "%a" ~/.ssh)
    if [[ "$ssh_perm" == "700" ]]; then
        ya_ok "~/.ssh → 700"
    else
        ejecutar "chmod 700 ~/.ssh" chmod 700 ~/.ssh
    fi
fi
echo ""

# --- RESUMEN ---
sep "Resumen"
echo -e "  ${VERDE}Aplicados:${RESET}  $APLICADOS"
echo -e "  ${AMARILLO}Ya OK:${RESET}      $YA_OK"
[[ "$FALLIDOS" -gt 0 ]] && echo -e "  ${ROJO}Fallidos:${RESET}   $FALLIDOS"
echo ""
[[ "$DRY_RUN" == false ]] && echo -e "${VERDE}Log: $LOG${RESET}"
