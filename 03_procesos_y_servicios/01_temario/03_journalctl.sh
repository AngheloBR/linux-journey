#!/usr/bin/env bash
# =============================================================================
# 03_journalctl.sh
# journalctl — logs del sistema con systemd
# =============================================================================
# journalctl es la interfaz para el journal de systemd.
# Centraliza todos los logs del sistema en un solo lugar.

echo "=== journalctl — comandos esenciales ==="
cat << 'EOF'
VER LOGS:
  journalctl                        → todos los logs (paginado)
  journalctl -n 50                  → últimas 50 líneas
  journalctl -f                     → follow (como tail -f)
  journalctl --no-pager             → sin paginación

POR SERVICIO:
  journalctl -u ssh                 → logs de ssh
  journalctl -u nginx -u mysql      → múltiples servicios
  journalctl -u ssh -f              → follow de ssh

POR TIEMPO:
  journalctl --since "2024-05-17"
  journalctl --since "1 hour ago"
  journalctl --since "09:00" --until "10:00"
  journalctl -b                     → desde el arranque actual
  journalctl -b -1                  → arranque anterior
  journalctl --list-boots           → lista de arranques

POR PRIORIDAD:
  journalctl -p err                 → solo errores
  journalctl -p warning             → warnings y superior
  journalctl -p 0..3                → emergencia hasta error
  Niveles: 0=emerg 1=alert 2=crit 3=err 4=warn 5=notice 6=info 7=debug

POR PROCESO/PID:
  journalctl _PID=1234
  journalctl _UID=1000              → logs del usuario con UID 1000

FORMATO:
  journalctl -o json                → formato JSON
  journalctl -o json-pretty         → JSON legible
  journalctl -o short-iso           → timestamp ISO
  journalctl -o cat                 → solo el mensaje

MANTENIMIENTO:
  journalctl --disk-usage           → espacio usado
  sudo journalctl --vacuum-size=500M  → reducir a 500MB
  sudo journalctl --vacuum-time=7d    → eliminar logs de más de 7 días
EOF
echo ""

# -----------------------------------------------------------------------------
# EJEMPLOS REALES
# -----------------------------------------------------------------------------
echo "=== Ejemplos en vivo ==="
echo ""

echo "--- Últimas 10 líneas del journal ---"
journalctl -n 10 --no-pager 2>/dev/null | head -10
echo ""

echo "--- Errores recientes ---"
journalctl -p err --since "1 hour ago" --no-pager 2>/dev/null | head -10
echo ""

echo "--- Espacio del journal ---"
journalctl --disk-usage 2>/dev/null
echo ""

echo "--- Logs de SSH (si existe) ---"
journalctl -u ssh --since "today" --no-pager 2>/dev/null | tail -5 || \
journalctl -u sshd --since "today" --no-pager 2>/dev/null | tail -5 || \
echo "  (servicio SSH no encontrado)"
echo ""

# -----------------------------------------------------------------------------
# COMPARACIÓN: journalctl vs archivos de log tradicionales
# -----------------------------------------------------------------------------
echo "=== Journal vs logs tradicionales ==="
cat << 'EOF'
journalctl (systemd):
  ✓ Centralizado — todos los logs en un lugar
  ✓ Filtrado potente por servicio, tiempo, prioridad
  ✓ Binario — no se puede modificar fácilmente
  ✓ Metadatos enriquecidos (PID, UID, etc.)
  ✗ No persistente por defecto (ver /etc/systemd/journald.conf)

Logs tradicionales en /var/log/:
  /var/log/syslog o /var/log/messages  → log general
  /var/log/auth.log o /var/log/secure  → autenticación y sudo
  /var/log/kern.log                    → kernel
  /var/log/dmesg                       → mensajes de arranque
  ✓ Texto plano — fácil de procesar con grep/awk
  ✓ Persistente siempre
  ✗ Descentralizado

En la práctica: usar journalctl para lo reciente y /var/log para histórico.
EOF
