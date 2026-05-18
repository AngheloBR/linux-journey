#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — iptables básico
# =============================================================================

# INSTRUCCIONES:
# Practica iptables en un entorno seguro (sin afectar el sistema real).
# Usa iptables-save antes de cualquier cambio para poder revertir.
#
# 1. Guarda las reglas actuales:
#    sudo iptables-save > /tmp/iptables_backup.rules
#    echo "Backup guardado"
#
# 2. Muestra las reglas actuales:
#    sudo iptables -L -n -v --line-numbers
#
# 3. Agrega estas reglas de prueba (sin cambiar la política por defecto):
#    a) Permitir loopback:
#       sudo iptables -A INPUT -i lo -j ACCEPT
#    b) Permitir conexiones establecidas:
#       sudo iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT
#    c) Loggear paquetes nuevos entrantes:
#       sudo iptables -A INPUT -m state --state NEW -j LOG --log-prefix "NUEVO: "
#
# 4. Muestra las reglas después de agregar:
#    sudo iptables -L INPUT -n -v --line-numbers
#
# 5. Elimina la regla de LOG por número:
#    sudo iptables -D INPUT [número]
#
# 6. ¿Cuántos paquetes han coincidido con la regla de loopback?
#    sudo iptables -L INPUT -v | grep "lo"
#
# 7. Restaura las reglas originales:
#    sudo iptables-restore < /tmp/iptables_backup.rules
#    sudo iptables -L -n | head -10
#    echo "Reglas restauradas"
#
# 8. ¿Cuál es la diferencia entre DROP y REJECT?
#    Explica qué experimenta el atacante en cada caso.
#    ¿Cuándo usarías cada uno?
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
