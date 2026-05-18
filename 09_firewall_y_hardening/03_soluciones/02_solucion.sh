#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

echo "1. Backup de reglas actuales:"
sudo iptables-save > /tmp/iptables_backup.rules 2>/dev/null && \
    echo "  Backup guardado en /tmp/iptables_backup.rules" || \
    echo "  (requiere sudo)"
echo ""

echo "2. Reglas actuales:"
sudo iptables -L -n -v --line-numbers 2>/dev/null | head -20
echo ""

echo "3. Agregar reglas de prueba:"
sudo iptables -A INPUT -i lo -j ACCEPT 2>/dev/null && echo "  [+] loopback"
sudo iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT 2>/dev/null && echo "  [+] established"
sudo iptables -A INPUT -m state --state NEW -j LOG --log-prefix "NUEVO: " 2>/dev/null && echo "  [+] log NEW"
echo ""

echo "4. INPUT chain después de agregar:"
sudo iptables -L INPUT -n -v --line-numbers 2>/dev/null
echo ""

echo "5. Eliminar regla de LOG:"
log_num=$(sudo iptables -L INPUT --line-numbers -n 2>/dev/null | grep "LOG" | awk '{print $1}' | head -1)
if [[ -n "$log_num" ]]; then
    sudo iptables -D INPUT "$log_num" 2>/dev/null && echo "  Regla LOG #$log_num eliminada"
fi
echo ""

echo "6. Paquetes por loopback:"
sudo iptables -L INPUT -v 2>/dev/null | grep " lo "
echo ""

echo "7. Restaurar reglas originales:"
sudo iptables-restore < /tmp/iptables_backup.rules 2>/dev/null && \
    echo "  Reglas restauradas." || echo "  (requiere sudo)"
echo ""

echo "8. DROP vs REJECT:"
cat << 'EOF'
  DROP:
    El paquete se descarta silenciosamente.
    El atacante/usuario experimenta: timeout, conexión que "cuelga".
    Ventaja: no revela información — el host parece inexistente.
    Uso: producción, IPs bloqueadas, puertos sensibles.

  REJECT:
    El paquete se rechaza con una respuesta ICMP (port-unreachable).
    El atacante/usuario experimenta: "Connection refused" inmediato.
    Ventaja: fallo rápido para usuarios legítimos.
    Desventaja: confirma que el host existe y el puerto está cerrado.
    Uso: redes internas, durante desarrollo, para diagnóstico rápido.

  Regla general: DROP en internet, REJECT en redes internas.
EOF
