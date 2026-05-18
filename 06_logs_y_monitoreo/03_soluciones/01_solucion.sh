#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

echo "1. Espacio de logs:"
du -sh /var/log 2>/dev/null
echo "Archivos más grandes:"
find /var/log -type f -exec du -sh {} \; 2>/dev/null | sort -rh | head -5
echo ""

echo "2. Último reinicio:"
last reboot 2>/dev/null | head -3
echo ""

echo "3. Errores del kernel:"
dmesg --level=err 2>/dev/null | tail -10 || \
    dmesg | grep -i "error" 2>/dev/null | tail -10 || \
    echo "  Sin errores recientes"
echo ""

echo "4. journalctl:"
echo "a) Últimos 20 mensajes:"
journalctl -n 20 --no-pager 2>/dev/null | tail -20
echo ""

echo "b) Errores últimas 2 horas:"
journalctl -p err --since "2 hours ago" --no-pager 2>/dev/null | head -10 || \
    echo "  Sin errores recientes"
echo ""

echo "c) Logs SSH:"
journalctl -u ssh --no-pager 2>/dev/null | tail -5 || \
journalctl -u sshd --no-pager 2>/dev/null | tail -5 || \
    echo "  SSH no encontrado"
echo ""

echo "d) Espacio del journal:"
journalctl --disk-usage 2>/dev/null
echo ""

echo "5. Actividad sudo:"
journalctl | grep sudo 2>/dev/null | tail -10 || \
    grep sudo /var/log/auth.log 2>/dev/null | tail -10 || \
    echo "  Sin registros de sudo accesibles"
echo ""

echo "6. Intentos fallidos:"
journalctl | grep -i "failed\|invalid" 2>/dev/null | tail -10 || \
    echo "  Sin registros accesibles"
echo ""

echo "7. Últimos paquetes instalados:"
if [[ -f /var/log/pacman.log ]]; then
    grep "installed" /var/log/pacman.log | tail -5
elif [[ -f /var/log/dpkg.log ]]; then
    grep "install " /var/log/dpkg.log | tail -5
else
    echo "  Log de paquetes no encontrado"
fi
