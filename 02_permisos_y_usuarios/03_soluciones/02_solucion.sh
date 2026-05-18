#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

echo "1. Usuarios con shell válida:"
grep -v "/nologin\|/false\|/sync" /etc/passwd | wc -l
echo ""

echo "2. Total de grupos:"
wc -l < /etc/group
echo ""

echo "3. Mis grupos con GIDs:"
id
echo ""

echo "4. Usuarios humanos (UID 1000-1999):"
awk -F: '$3 >= 1000 && $3 < 2000 {printf "  %-15s UID:%-6s Home:%-20s Shell:%s\n", $1, $3, $6, $7}' /etc/passwd
echo ""

echo "5. Últimos logins:"
last -n 5 "$(whoami)" 2>/dev/null | head -5
echo ""

echo "6. Usuarios conectados ahora:"
who
echo ""

echo "7. Permisos sudo:"
sudo -l 2>/dev/null | tail -10 || echo "  Sin acceso sudo configurado"
echo ""

echo "8. Últimas líneas de /etc/passwd y /etc/group:"
echo "--- /etc/passwd (últimas 3) ---"
tail -3 /etc/passwd
echo ""
echo "--- /etc/group (últimas 3) ---"
tail -3 /etc/group
