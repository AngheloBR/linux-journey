#!/usr/bin/env bash
# =============================================================================
# sysaudit.sh
# Proyecto Final — Linux Journey
# =============================================================================
# SysAudit es un script de auditoría completa del sistema Linux.
# Revisa usuarios, permisos, servicios, red, firewall y logs.
# Genera un score de seguridad con reporte detallado.
#
# Autor:   AngheloBR
# Versión: 1.0.0
# =============================================================================

set -euo pipefail

# =============================================================================
# CONFIGURACIÓN GLOBAL
# =============================================================================
readonly VERSION="1.0.0"
readonly NOMBRE_SCRIPT="${0##*/}"
readonly TIMESTAMP="$(date +%Y%m%d_%H%M%S)"

# Colores
readonly VERDE="\033[32m"
readonly ROJO="\033[31m"
readonly AMARILLO="\033[33m"
readonly CYAN="\033[36m"
readonly MAGENTA="\033[35m"
readonly GRIS="\033[90m"
readonly BOLD="\033[1m"
readonly RESET="\033[0m"

# Flags de módulos
MOD_USUARIOS=false
MOD_SERVICIOS=false
MOD_RED=false
MOD_FIREWALL=false
MOD_LOGS=false
MOD_ALL=true
OUTPUT_FILE=""
VERBOSE=false

# Score
SCORE=0
TOTAL_CHECKS=0
CHECKS_PASS=0
CHECKS_FAIL=0
CHECKS_WARN=0

# =============================================================================
# UTILIDADES
# =============================================================================

_imprimir() {
    echo -e "$*"
    [[ -n "$OUTPUT_FILE" ]] && echo -e "$*" >> "$OUTPUT_FILE" || true
}

sep() {
    _imprimir ""
    _imprimir "${CYAN}${BOLD}━━━ $1 $(printf '━%.0s' $(seq 1 $((45 - ${#1}))))${RESET}"
    _imprimir ""
}

header() {
    _imprimir ""
    _imprimir "${CYAN}${BOLD}"
    _imprimir "  ╔══════════════════════════════════════════════════╗"
    _imprimir "  ║              SysAudit v${VERSION}                      ║"
    _imprimir "  ║     Auditoría completa del sistema Linux         ║"
    _imprimir "  ╚══════════════════════════════════════════════════╝"
    _imprimir "${RESET}"
    _imprimir "  $(printf '%-16s' 'Host:')$(hostname)"
    _imprimir "  $(printf '%-16s' 'Usuario:')$(whoami)"
    _imprimir "  $(printf '%-16s' 'Fecha:')$(date '+%d/%m/%Y %H:%M:%S')"
    _imprimir "  $(printf '%-16s' 'Kernel:')$(uname -r)"
    _imprimir "  $(printf '%-16s' 'Distro:')$(grep "^NAME" /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')"
    _imprimir ""
}

pass() {
    local msg="$1" pts="${2:-0}"
    _imprimir "  ${VERDE}[PASS]${RESET} $msg"
    (( SCORE += pts )); (( CHECKS_PASS++ )); (( TOTAL_CHECKS++ ))
}

fail() {
    local msg="$1"
    _imprimir "  ${ROJO}[FAIL]${RESET} $msg"
    (( CHECKS_FAIL++ )); (( TOTAL_CHECKS++ ))
}

warn() {
    local msg="$1"
    _imprimir "  ${AMARILLO}[WARN]${RESET} $msg"
    (( CHECKS_WARN++ )); (( TOTAL_CHECKS++ ))
}

info() {
    _imprimir "  ${GRIS}[INFO]${RESET} $1"
}

verb() {
    [[ "$VERBOSE" == true ]] && _imprimir "  ${GRIS}$*${RESET}" || true
}

die() {
    echo -e "${ROJO}[FATAL]${RESET} $*" >&2
    exit 1
}

cleanup() {
    verb "Auditoría finalizada."
}
trap cleanup EXIT
trap 'echo ""; die "Interrumpido." 130' INT

mostrar_ayuda() {
    cat << EOF

${BOLD}SysAudit v${VERSION}${RESET} — Auditoría del sistema Linux

${BOLD}USO:${RESET}
  $NOMBRE_SCRIPT [opciones]

${BOLD}MÓDULOS:${RESET}
  -u   Usuarios y permisos
  -s   Servicios y procesos
  -n   Red y puertos
  -f   Firewall y SSH
  -l   Logs y anomalías
  -a   Todos los módulos (default)

${BOLD}OPCIONES:${RESET}
  -o <archivo>   Guardar reporte en archivo
  -v             Verbose
  -h             Esta ayuda

${BOLD}EJEMPLOS:${RESET}
  $NOMBRE_SCRIPT                  → auditoría completa
  $NOMBRE_SCRIPT -u -n            → solo usuarios y red
  $NOMBRE_SCRIPT -a -o reporte.txt → completa + guardar
  $NOMBRE_SCRIPT -f -v            → firewall con verbose

EOF
}

# =============================================================================
# MÓDULO: USUARIOS Y PERMISOS
# =============================================================================
auditar_usuarios() {
    sep "USUARIOS Y PERMISOS"

    # UID 0
    local uid0
    uid0=$(awk -F: '$3 == 0 {print $1}' /etc/passwd | wc -l)
    if [[ "$uid0" -eq 1 ]]; then
        pass "Solo root tiene UID 0" 5
    else
        fail "Hay $uid0 usuarios con UID 0: $(awk -F: '$3 == 0 {print $1}' /etc/passwd | tr '\n' ' ')"
    fi

    # Usuarios sin contraseña
    local sin_passwd
    sin_passwd=$(sudo awk -F: '$2 == "" {print $1}' /etc/shadow 2>/dev/null | wc -l)
    if [[ "$sin_passwd" -eq 0 ]]; then
        pass "No hay usuarios sin contraseña" 5
    else
        fail "$sin_passwd usuario(s) sin contraseña"
    fi

    # Permisos de /etc/shadow
    local shadow_perm
    shadow_perm=$(stat -c "%a" /etc/shadow 2>/dev/null)
    if [[ "$shadow_perm" == "600" || "$shadow_perm" == "640" ]]; then
        pass "/etc/shadow permisos $shadow_perm" 5
    else
        fail "/etc/shadow permisos $shadow_perm (esperado 600/640)"
    fi

    # Permisos de /etc/passwd
    local passwd_perm
    passwd_perm=$(stat -c "%a" /etc/passwd)
    if [[ "$passwd_perm" == "644" ]]; then
        pass "/etc/passwd permisos 644" 5
    else
        warn "/etc/passwd permisos $passwd_perm (esperado 644)"
    fi

    # Usuarios con shell válida
    local con_shell
    con_shell=$(grep -v "/nologin\|/false\|/sync" /etc/passwd | wc -l)
    info "Usuarios con shell válida: $con_shell"
    grep -v "/nologin\|/false\|/sync" /etc/passwd | \
        awk -F: '{printf "    %-15s %s\n", $1, $7}' | head -10

    _imprimir ""

    # Archivos SUID
    local suid_count
    suid_count=$(find / -maxdepth 4 -perm -4000 -type f 2>/dev/null | wc -l)
    if (( suid_count > 20 )); then
        warn "Archivos SUID: $suid_count (revisar)"
    else
        pass "Archivos SUID: $suid_count (normal)" 0
    fi
    find /usr/bin /usr/sbin -perm -4000 -type f 2>/dev/null | \
        while read -r f; do _imprimir "    ${AMARILLO}$f${RESET}"; done

    # World-writable fuera de /tmp
    local ww
    ww=$(find / -maxdepth 4 -perm -o+w \
        -not -path "/tmp/*" -not -path "/proc/*" -not -path "/sys/*" \
        -not -path "/var/tmp/*" -type f 2>/dev/null | head -10)
    if [[ -z "$ww" ]]; then
        pass "No hay archivos world-writable fuera de /tmp" 10
    else
        fail "Archivos world-writable encontrados:"
        echo "$ww" | while read -r f; do _imprimir "    ${ROJO}$f${RESET}"; done
    fi

    # Archivos sin dueño
    local orphaned
    orphaned=$(find / -maxdepth 4 \( -nouser -o -nogroup \) 2>/dev/null | wc -l)
    if [[ "$orphaned" -eq 0 ]]; then
        pass "No hay archivos huérfanos" 0
    else
        warn "$orphaned archivo(s) sin dueño"
    fi
}

# =============================================================================
# MÓDULO: SERVICIOS Y PROCESOS
# =============================================================================
auditar_servicios() {
    sep "SERVICIOS Y PROCESOS"

    # Servicios habilitados
    local enabled_count
    enabled_count=$(systemctl list-unit-files --state=enabled --type=service --no-pager 2>/dev/null | grep -c "enabled" || true)
    if (( enabled_count < 20 )); then
        pass "Servicios habilitados: $enabled_count (<20)" 5
    else
        warn "Servicios habilitados: $enabled_count (>20 — revisar)"
    fi
    info "Lista de servicios habilitados:"
    systemctl list-unit-files --state=enabled --type=service --no-pager 2>/dev/null | \
        grep "enabled" | awk '{printf "    %s\n", $1}' | head -15

    _imprimir ""

    # Servicios fallidos
    local failed_count
    failed_count=$(systemctl list-units --state=failed --type=service --no-pager 2>/dev/null | grep -c "failed" || true)
    if [[ "$failed_count" -eq 0 ]]; then
        pass "No hay servicios fallidos" 5
    else
        fail "$failed_count servicio(s) fallido(s):"
        systemctl list-units --state=failed --type=service --no-pager 2>/dev/null | \
            grep "failed" | awk '{printf "    %s\n", $1}'
    fi

    _imprimir ""

    # Uptime y carga
    info "Uptime: $(uptime -p 2>/dev/null || uptime)"
    local load1
    load1=$(cat /proc/loadavg | awk '{print $1}')
    local cpus
    cpus=$(nproc)
    _imprimir "  ${GRIS}[INFO]${RESET} Load average: $(cat /proc/loadavg | awk '{print $1, $2, $3}') (CPUs: $cpus)"

    _imprimir ""

    # Top 5 por CPU
    info "Top 5 procesos por CPU:"
    ps aux --sort=-%cpu --no-headers | head -5 | \
        awk '{printf "    %-12s %-8s %-5s %s\n", $1, $2, $3, $11}'

    _imprimir ""

    # Zombies
    local zombies
    zombies=$(ps aux | awk '$8 == "Z"' | wc -l)
    if [[ "$zombies" -eq 0 ]]; then
        pass "No hay procesos zombie" 5
    else
        warn "$zombies proceso(s) zombie"
    fi
}

# =============================================================================
# MÓDULO: RED Y PUERTOS
# =============================================================================
auditar_red() {
    sep "RED Y PUERTOS"

    # Interfaces
    info "Interfaces de red:"
    ip -br addr 2>/dev/null | while read -r linea; do
        estado=$(echo "$linea" | awk '{print $2}')
        if [[ "$estado" == "DOWN" ]]; then
            _imprimir "    ${ROJO}$linea${RESET}"
        else
            _imprimir "    ${VERDE}$linea${RESET}"
        fi
    done

    _imprimir ""

    # Gateway
    local gw
    gw=$(ip route | grep default | awk '{print $3}' | head -1)
    info "Gateway: ${gw:-no encontrado}"

    # DNS
    info "DNS:"
    grep "^nameserver" /etc/resolv.conf 2>/dev/null | \
        awk '{printf "    %s\n", $2}'

    _imprimir ""

    # Conectividad internet
    if ping -c 1 -W 3 8.8.8.8 &>/dev/null; then
        pass "Conectividad a internet (8.8.8.8)" 5
    else
        warn "Sin conectividad a internet"
    fi

    # DNS funciona
    if host google.com &>/dev/null 2>&1 || dig google.com +short &>/dev/null 2>&1; then
        pass "DNS resuelve correctamente" 5
    else
        fail "DNS no funciona"
    fi

    _imprimir ""

    # Puertos en escucha
    info "Puertos TCP en escucha:"
    ss -tlnp 2>/dev/null | grep -v "State" | \
        awk '{printf "    %-25s %s\n", $4, $6}'

    _imprimir ""

    # Puertos expuestos externamente (0.0.0.0)
    local externos
    externos=$(ss -tlnp 2>/dev/null | grep "0.0.0.0" | wc -l)
    if (( externos > 0 )); then
        warn "$externos puerto(s) escuchando en 0.0.0.0 (expuesto externamente):"
        ss -tlnp 2>/dev/null | grep "0.0.0.0" | \
            awk '{printf "    ${AMARILLO}%s${RESET} %s\n", $4, $6}'
    else
        pass "No hay puertos expuestos en 0.0.0.0" 0
    fi
}

# =============================================================================
# MÓDULO: FIREWALL Y SSH
# =============================================================================
auditar_firewall() {
    sep "FIREWALL Y SSH"

    # UFW
    if command -v ufw &>/dev/null; then
        if sudo ufw status 2>/dev/null | grep -q "^Status: active"; then
            pass "UFW está activo" 10
            info "Reglas UFW:"
            sudo ufw status 2>/dev/null | grep -v "^Status\|^$\|^To\|^--" | \
                awk '{printf "    %s\n", $0}' | head -10
        else
            fail "UFW está inactivo"
        fi
    else
        warn "UFW no instalado — verificando iptables"
        local ipt_rules
        ipt_rules=$(sudo iptables -L INPUT --line-numbers -n 2>/dev/null | grep -c "^[0-9]" || true)
        if (( ipt_rules > 0 )); then
            pass "iptables tiene $ipt_rules regla(s) en INPUT" 5
        else
            warn "Sin reglas de firewall activas"
        fi
    fi

    _imprimir ""

    # SSH config
    if [[ -f /etc/ssh/sshd_config ]]; then
        info "Configuración SSH:"

        local root_login pw_auth max_tries
        root_login=$(grep "^PermitRootLogin" /etc/ssh/sshd_config 2>/dev/null | awk '{print $2}')
        pw_auth=$(grep "^PasswordAuthentication" /etc/ssh/sshd_config 2>/dev/null | awk '{print $2}')
        max_tries=$(grep "^MaxAuthTries" /etc/ssh/sshd_config 2>/dev/null | awk '{print $2}')

        [[ "$root_login" == "no" ]] && pass "PermitRootLogin no" 10 || \
            fail "PermitRootLogin: ${root_login:-no configurado} (recomendado: no)"

        [[ "$pw_auth" == "no" ]] && pass "PasswordAuthentication no" 10 || \
            warn "PasswordAuthentication: ${pw_auth:-no configurado} (recomendado: no)"

        if [[ -n "$max_tries" ]] && (( max_tries <= 3 )); then
            pass "MaxAuthTries $max_tries (<=3)" 0
        else
            warn "MaxAuthTries: ${max_tries:-no configurado} (recomendado: <=3)"
        fi
    else
        info "SSH no instalado"
    fi

    _imprimir ""

    # fail2ban
    if command -v fail2ban-client &>/dev/null; then
        if sudo fail2ban-client status &>/dev/null 2>&1; then
            pass "fail2ban está activo" 10
            info "Jails activos:"
            sudo fail2ban-client status 2>/dev/null | grep "Jail list" | \
                sed 's/.*Jail list:\s*//' | tr ',' '\n' | \
                awk '{printf "    %s\n", $1}'
        else
            warn "fail2ban instalado pero no activo"
        fi
    else
        warn "fail2ban no instalado"
    fi

    _imprimir ""

    # Kernel hardening
    info "Parámetros del kernel:"
    local syncookies va_space
    syncookies=$(sysctl -n net.ipv4.tcp_syncookies 2>/dev/null)
    va_space=$(sysctl -n kernel.randomize_va_space 2>/dev/null)

    [[ "$syncookies" == "1" ]] && pass "tcp_syncookies = 1" 5 || fail "tcp_syncookies != 1"
    [[ "$va_space" == "2" ]] && pass "randomize_va_space = 2" 5 || warn "randomize_va_space = $va_space (recomendado: 2)"
}

# =============================================================================
# MÓDULO: LOGS Y ANOMALÍAS
# =============================================================================
auditar_logs() {
    sep "LOGS Y ANOMALÍAS"

    # Errores en las últimas 24h
    local errores_hoy
    errores_hoy=$(journalctl -p err --since "24 hours ago" --no-pager 2>/dev/null | wc -l)
    if (( errores_hoy > 50 )); then
        fail "Errores en las últimas 24h: $errores_hoy (alto)"
    elif (( errores_hoy > 10 )); then
        warn "Errores en las últimas 24h: $errores_hoy"
    else
        pass "Errores en las últimas 24h: $errores_hoy (normal)" 0
    fi

    _imprimir ""

    # Intentos de login fallidos
    info "Intentos de login fallidos recientes:"
    journalctl --since "24 hours ago" --no-pager 2>/dev/null | \
        grep -i "failed\|invalid\|Failed password" | tail -5 | \
        awk '{printf "    %s\n", $0}' || echo "    Ninguno encontrado"

    _imprimir ""

    # Actividad sudo reciente
    info "Actividad sudo reciente:"
    journalctl --since "24 hours ago" --no-pager 2>/dev/null | \
        grep "sudo" | tail -5 | \
        awk '{printf "    %s\n", $0}' || echo "    Sin actividad sudo"

    _imprimir ""

    # Últimos reinicios
    info "Últimos reinicios:"
    last reboot 2>/dev/null | head -3 | \
        awk '{printf "    %s\n", $0}'

    _imprimir ""

    # Archivos de log más grandes
    info "Top 5 archivos de log más grandes:"
    find /var/log -type f -exec du -sh {} \; 2>/dev/null | \
        sort -rh | head -5 | \
        awk '{printf "    %-10s %s\n", $1, $2}'

    _imprimir ""

    # Espacio total de logs
    local log_size
    log_size=$(du -sh /var/log 2>/dev/null | cut -f1)
    info "Espacio total en /var/log: $log_size"
}

# =============================================================================
# REPORTE FINAL
# =============================================================================
generar_reporte() {
    _imprimir ""
    _imprimir "${CYAN}${BOLD}$(printf '━%.0s' $(seq 1 52))${RESET}"
    _imprimir "${CYAN}${BOLD}  RESULTADO FINAL${RESET}"
    _imprimir "${CYAN}${BOLD}$(printf '━%.0s' $(seq 1 52))${RESET}"
    _imprimir ""

    _imprimir "  $(printf '%-20s' 'Verificaciones:') $TOTAL_CHECKS"
    _imprimir "  ${VERDE}$(printf '%-20s' 'Pasaron:')$CHECKS_PASS${RESET}"
    _imprimir "  ${AMARILLO}$(printf '%-20s' 'Advertencias:')$CHECKS_WARN${RESET}"
    _imprimir "  ${ROJO}$(printf '%-20s' 'Fallaron:')$CHECKS_FAIL${RESET}"
    _imprimir ""

    # Rating
    local rating color emoji
    if (( SCORE < 40 )); then
        rating="CRÍTICO";   color="$ROJO";    emoji="🔴"
    elif (( SCORE < 60 )); then
        rating="INSEGURO";  color="$ROJO";    emoji="🟠"
    elif (( SCORE < 80 )); then
        rating="MEJORABLE"; color="$AMARILLO"; emoji="🟡"
    elif (( SCORE < 90 )); then
        rating="BUENO";     color="$VERDE";   emoji="🟢"
    else
        rating="EXCELENTE"; color="$CYAN";    emoji="🔵"
    fi

    _imprimir "  ${BOLD}Score: ${color}${SCORE}/100${RESET}"
    _imprimir "  ${BOLD}Rating: ${color}${emoji} ${rating}${RESET}"
    _imprimir ""

    if [[ -n "$OUTPUT_FILE" ]]; then
        _imprimir "${VERDE}  Reporte guardado en: $OUTPUT_FILE${RESET}"
    fi
    _imprimir ""
}

# =============================================================================
# PARSEO DE FLAGS
# =============================================================================
while getopts ":usnflo:avh" opt; do
    case "$opt" in
        u) MOD_USUARIOS=true;  MOD_ALL=false ;;
        s) MOD_SERVICIOS=true; MOD_ALL=false ;;
        n) MOD_RED=true;       MOD_ALL=false ;;
        f) MOD_FIREWALL=true;  MOD_ALL=false ;;
        l) MOD_LOGS=true;      MOD_ALL=false ;;
        a) MOD_ALL=true ;;
        o) OUTPUT_FILE="$OPTARG" ;;
        v) VERBOSE=true ;;
        h) mostrar_ayuda; exit 0 ;;
        :) die "-$OPTARG requiere argumento" ;;
        \?) die "Opción desconocida: -$OPTARG" ;;
    esac
done

# =============================================================================
# MAIN
# =============================================================================
[[ -n "$OUTPUT_FILE" ]] && > "$OUTPUT_FILE"

header

[[ "$VERBOSE" == true ]] && verb "Verbose activado."
[[ -n "$OUTPUT_FILE" ]] && verb "Guardando en: $OUTPUT_FILE"

if [[ "$MOD_ALL" == true ]]; then
    auditar_usuarios
    auditar_servicios
    auditar_red
    auditar_firewall
    auditar_logs
else
    [[ "$MOD_USUARIOS"  == true ]] && auditar_usuarios
    [[ "$MOD_SERVICIOS" == true ]] && auditar_servicios
    [[ "$MOD_RED"       == true ]] && auditar_red
    [[ "$MOD_FIREWALL"  == true ]] && auditar_firewall
    [[ "$MOD_LOGS"      == true ]] && auditar_logs
fi

generar_reporte
