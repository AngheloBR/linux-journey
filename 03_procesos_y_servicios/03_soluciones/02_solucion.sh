#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

echo "1. Servicios activos:"
systemctl list-units --type=service --state=running --no-pager | tail -3
echo ""

echo "2. Estado de servicios clave:"
for srv in ssh sshd NetworkManager cron crond; do
    if systemctl list-units --no-pager 2>/dev/null | grep -q "$srv"; then
        echo "  --- $srv ---"
        systemctl status "$srv" --no-pager -l 2>/dev/null | head -5
        echo ""
    fi
done

echo "3. Servicios fallidos:"
systemctl list-units --type=service --state=failed --no-pager 2>/dev/null
echo ""

echo "4. Timers activos:"
systemctl list-timers --no-pager 2>/dev/null | head -10
echo ""

echo "5. Dependencias de NetworkManager:"
systemctl list-dependencies NetworkManager --no-pager 2>/dev/null | head -10
echo ""

echo "6. Tiempo de arranque:"
systemd-analyze 2>/dev/null
echo ""
echo "Top 10 servicios más lentos:"
systemd-analyze blame 2>/dev/null | head -10
echo ""

echo "7. Target actual:"
target=$(systemctl get-default 2>/dev/null)
echo "  Target: $target"
case "$target" in
    multi-user.target)  echo "  → Modo multiusuario sin interfaz gráfica" ;;
    graphical.target)   echo "  → Modo gráfico (incluye multi-user)" ;;
    rescue.target)      echo "  → Modo de rescate (single user)" ;;
    *)                  echo "  → Target personalizado o desconocido" ;;
esac
