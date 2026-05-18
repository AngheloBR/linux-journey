#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"; RESET="\033[0m"

echo "=== 1. USUARIOS ==="
echo "a) Usuarios con shell válida:"
grep -v "/nologin\|/false\|/sync" /etc/passwd | awk -F: '{print "  "$1, $7}'
echo ""

echo "b) Usuarios con UID 0:"
awk -F: '$3 == 0 {print "  "$1}' /etc/passwd
echo ""

echo "c) Usuarios sin contraseña:"
sudo awk -F: '$2 == "" {print "  "$1}' /etc/shadow 2>/dev/null || echo "  (requiere sudo)"
echo ""

echo "=== 2. PERMISOS ==="
echo "a) /etc/shadow:"
stat /etc/shadow 2>/dev/null | grep -E "Access:|Uid:"
echo ""
echo "b) /etc/passwd:"
stat /etc/passwd | grep -E "Access:|Uid:"
echo ""
echo "c) /tmp sticky bit:"
ls -ld /tmp
echo ""

echo "=== 3. SUID/SGID ==="
echo "Binarios SUID:"
find /usr/bin /usr/sbin /bin /sbin -perm -4000 -type f 2>/dev/null | \
    while read -r f; do printf "  %s\n" "$f"; done
echo ""

echo "=== 4. PUERTOS ==="
ss -tlnp 2>/dev/null
echo ""

echo "=== 5. SERVICIOS HABILITADOS ==="
systemctl list-unit-files --state=enabled --type=service --no-pager 2>/dev/null | \
    grep -v "^UNIT\|^$\|listed" | head -15
echo ""

echo "=== 6. SSH ==="
if [[ -f /etc/ssh/sshd_config ]]; then
    grep -E "^PermitRootLogin|^PasswordAuthentication|^Port" \
        /etc/ssh/sshd_config 2>/dev/null || echo "  Opciones no configuradas explícitamente"
    echo ""
    echo "Evaluación:"
    root_login=$(grep "^PermitRootLogin" /etc/ssh/sshd_config 2>/dev/null | awk '{print $2}')
    pw_auth=$(grep "^PasswordAuthentication" /etc/ssh/sshd_config 2>/dev/null | awk '{print $2}')
    [[ "$root_login" == "no" ]] && echo -e "  ${VERDE}[OK]${RESET} PermitRootLogin no" || echo -e "  ${ROJO}[WARN]${RESET} PermitRootLogin: ${root_login:-no configurado}"
    [[ "$pw_auth" == "no" ]] && echo -e "  ${VERDE}[OK]${RESET} PasswordAuthentication no" || echo -e "  ${AMARILLO}[WARN]${RESET} PasswordAuthentication: ${pw_auth:-no configurado}"
else
    echo "  SSH no instalado"
fi
