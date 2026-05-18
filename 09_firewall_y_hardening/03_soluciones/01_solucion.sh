#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

VERDE="\033[32m"; AMARILLO="\033[33m"; CYAN="\033[36m"; RESET="\033[0m"

echo "1. Estado actual de UFW:"
sudo ufw status 2>/dev/null || echo "  (requiere sudo)"
echo ""

echo "2-6. Configurar UFW (si no está activo):"
if sudo ufw status 2>/dev/null | grep -q "inactive"; then
    sudo ufw default deny incoming
    sudo ufw default allow outgoing
    sudo ufw allow ssh
    sudo ufw allow 80/tcp
    sudo ufw allow 443/tcp
    sudo ufw limit ssh
    echo "  Reglas configuradas. Para activar: sudo ufw enable"
else
    echo "  UFW ya está activo."
fi
echo ""

echo "7. Estado final:"
sudo ufw status verbose 2>/dev/null
echo ""
sudo ufw status numbered 2>/dev/null
echo ""

echo "8. Denegar IP de prueba:"
sudo ufw deny from 10.10.10.10 2>/dev/null && echo "  Regla agregada."
sudo ufw status numbered 2>/dev/null | grep "10.10.10.10"
# Obtener número y eliminar
num=$(sudo ufw status numbered 2>/dev/null | grep "10.10.10.10" | grep -o '^\[ *[0-9]*\]' | tr -d '[] ')
[[ -n "$num" ]] && sudo ufw delete "$num" <<< "y" 2>/dev/null && echo "  Regla eliminada."
echo ""

echo "9. deny vs reject:"
cat << 'EOF'
  deny   → DROP silencioso. El paquete se descarta sin respuesta.
           El atacante no sabe si el host existe — conexión simplemente "cuelga".
           Más seguro porque no revela información del sistema.

  reject → REJECT con respuesta ICMP "port unreachable".
           El atacante sabe que el host existe pero el puerto está cerrado.
           Más amigable para usuarios legítimos, pero revela más info.

  Usar deny en producción para puertos sensibles.
  Reject puede ser útil en redes internas para diagnóstico más rápido.
EOF
echo ""

echo "10. Resumen de reglas UFW:"
echo -e "${CYAN}Puerto          Protocolo   Acción      Desde${RESET}"
echo "──────────────────────────────────────────────"
sudo ufw status 2>/dev/null | grep -v "^Status\|^$\|^To\|^--" | \
    awk '{printf "%-16s %-12s %-12s %s\n", $1, $2, $3, $4}' | head -15
