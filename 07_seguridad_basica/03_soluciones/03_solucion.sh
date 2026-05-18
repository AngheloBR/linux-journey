#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3 — Hardening Check
# =============================================================================
set -euo pipefail

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"
CYAN="\033[36m"; BOLD="\033[1m"; RESET="\033[0m"

SCORE=0
REPORTE="/tmp/hardening_$(date +%Y%m%d).txt"

sep()  { echo -e "${CYAN}${BOLD}─── $1 ────────────────────────────${RESET}"; }
pass() { echo -e "  ${VERDE}[PASS]${RESET} $1"; (( SCORE += $2 )); echo "[PASS] $1" >> "$REPORTE"; }
fail() { echo -e "  ${ROJO}[FAIL]${RESET} $1";                     echo "[FAIL] $1" >> "$REPORTE"; }

> "$REPORTE"
echo "HARDENING CHECK — $(date '+%d/%m/%Y %H:%M:%S')" >> "$REPORTE"
echo "Host: $(hostname)" >> "$REPORTE"
echo "" >> "$REPORTE"

echo ""

# --- USUARIOS ---
sep "USUARIOS (20 pts)"
root_count=$(awk -F: '$3 == 0' /etc/passwd | wc -l)
[[ "$root_count" -eq 1 ]] && pass "Solo root tiene UID 0" 5 || fail "Múltiples usuarios con UID 0"

no_passwd=$(sudo awk -F: '$2 == "" {print $1}' /etc/shadow 2>/dev/null | wc -l)
[[ "$no_passwd" -eq 0 ]] && pass "No hay usuarios sin contraseña" 5 || fail "Hay $no_passwd usuarios sin contraseña"

shadow_perm=$(stat -c "%a" /etc/shadow 2>/dev/null)
[[ "$shadow_perm" == "600" || "$shadow_perm" == "640" ]] && pass "/etc/shadow permisos $shadow_perm" 5 || fail "/etc/shadow permisos $shadow_perm (esperado 600/640)"

passwd_perm=$(stat -c "%a" /etc/passwd)
[[ "$passwd_perm" == "644" ]] && pass "/etc/passwd permisos 644" 5 || fail "/etc/passwd permisos $passwd_perm (esperado 644)"
echo ""

# --- SSH ---
sep "SSH (20 pts)"
if [[ -f /etc/ssh/sshd_config ]]; then
    root_login=$(grep "^PermitRootLogin" /etc/ssh/sshd_config 2>/dev/null | awk '{print $2}')
    pw_auth=$(grep "^PasswordAuthentication" /etc/ssh/sshd_config 2>/dev/null | awk '{print $2}')
    [[ "$root_login" == "no" ]] && pass "PermitRootLogin no" 10 || fail "PermitRootLogin: ${root_login:-no configurado}"
    [[ "$pw_auth" == "no" ]] && pass "PasswordAuthentication no" 10 || fail "PasswordAuthentication: ${pw_auth:-no configurado}"
else
    echo -e "  ${AMARILLO}[SKIP]${RESET} SSH no instalado"
fi
echo ""

# --- SERVICIOS ---
sep "SERVICIOS (20 pts)"
enabled=$(systemctl list-unit-files --state=enabled --type=service --no-pager 2>/dev/null | grep -c "enabled" || true)
(( enabled < 15 )) && pass "Menos de 15 servicios habilitados ($enabled)" 10 || fail "$enabled servicios habilitados (>15)"

failed=$(systemctl list-units --state=failed --type=service --no-pager 2>/dev/null | grep -c "failed" || true)
[[ "$failed" -eq 0 ]] && pass "No hay servicios fallidos" 10 || fail "$failed servicios fallidos"
echo ""

# --- KERNEL ---
sep "KERNEL (20 pts)"
[[ "$(sysctl -n net.ipv4.tcp_syncookies 2>/dev/null)" == "1" ]] && pass "tcp_syncookies = 1" 5 || fail "tcp_syncookies != 1"
[[ "$(sysctl -n kernel.randomize_va_space 2>/dev/null)" == "2" ]] && pass "randomize_va_space = 2" 5 || fail "randomize_va_space != 2"
[[ "$(sysctl -n kernel.dmesg_restrict 2>/dev/null)" == "1" ]] && pass "dmesg_restrict = 1" 5 || fail "dmesg_restrict != 1"
[[ "$(sysctl -n net.ipv4.icmp_echo_ignore_broadcasts 2>/dev/null)" == "1" ]] && pass "icmp_echo_ignore_broadcasts = 1" 5 || fail "icmp_echo_ignore_broadcasts != 1"
echo ""

# --- FILESYSTEM ---
sep "FILESYSTEM (20 pts)"
tmp_perms=$(stat -c "%a" /tmp)
[[ "$tmp_perms" == "1777" || "$tmp_perms" == "1775" ]] && pass "/tmp tiene sticky bit" 10 || fail "/tmp sin sticky bit ($tmp_perms)"

ww_count=$(find / -maxdepth 4 -perm -o+w -not -path "/tmp/*" -not -path "/var/tmp/*" -not -path "/proc/*" -not -path "/sys/*" -type f 2>/dev/null | wc -l)
[[ "$ww_count" -eq 0 ]] && pass "No hay archivos world-writable fuera de /tmp" 5 || fail "$ww_count archivos world-writable fuera de /tmp"

current_umask=$(umask)
[[ "$current_umask" == "0022" || "$current_umask" == "0027" || "$current_umask" == "0077" ]] && pass "umask seguro ($current_umask)" 5 || fail "umask permisivo ($current_umask)"
echo ""

# --- RESULTADO ---
sep "RESULTADO FINAL"
echo "" >> "$REPORTE"
echo "SCORE: $SCORE/100" >> "$REPORTE"

if (( SCORE < 40 )); then
    rating="INSEGURO"; color="$ROJO"
elif (( SCORE < 70 )); then
    rating="MEJORABLE"; color="$AMARILLO"
elif (( SCORE < 85 )); then
    rating="BUENO"; color="$VERDE"
else
    rating="EXCELENTE"; color="$VERDE"
fi

echo -e "  Score: ${BOLD}$SCORE/100${RESET}"
echo -e "  Rating: ${color}${BOLD}$rating${RESET}"
echo ""
echo -e "${VERDE}Reporte guardado en: $REPORTE${RESET}"
