#!/usr/bin/env bash
# =============================================================================
# 01_procesos.sh
# Procesos en Linux — ps, top, htop, kill
# =============================================================================

# -----------------------------------------------------------------------------
# ¿QUÉ ES UN PROCESO?
# -----------------------------------------------------------------------------
# Un proceso es un programa en ejecución.
# Cada proceso tiene:
#   PID   → Process ID (único)
#   PPID  → Parent Process ID
#   UID   → usuario que lo lanzó
#   Estado → R(running) S(sleeping) Z(zombie) T(stopped) D(uninterruptible)

echo "=== Info del proceso actual ==="
printf "  %-12s %s\n" "PID:"    "$$"
printf "  %-12s %s\n" "PPID:"   "$PPID"
printf "  %-12s %s\n" "Usuario:" "$(whoami)"
echo ""

# -----------------------------------------------------------------------------
# ps — snapshot de procesos
# -----------------------------------------------------------------------------
echo "=== ps ==="
echo ""

echo "--- ps aux (todos los procesos) ---"
echo "Columnas: USER PID %CPU %MEM VSZ RSS TTY STAT START TIME COMMAND"
ps aux | head -6
echo ""

echo "--- ps -ef (formato estándar) ---"
ps -ef | head -6
echo ""

echo "--- ps --forest (árbol de procesos) ---"
ps --forest -u "$(whoami)" | head -15
echo ""

echo "--- Buscar proceso específico ---"
ps aux | grep -v grep | grep "bash"
echo ""

echo "--- Ordenar por CPU ---"
ps aux --sort=-%cpu | head -6
echo ""

echo "--- Ordenar por memoria ---"
ps aux --sort=-%mem | head -6
echo ""

# -----------------------------------------------------------------------------
# ESTADOS DE UN PROCESO
# -----------------------------------------------------------------------------
echo "=== Estados de procesos ==="
cat << 'EOF'
STAT  Significado
────  ──────────────────────────────────────────
R     Running — ejecutándose o listo para ejecutar
S     Sleeping — esperando evento (interruptible)
D     Disk sleep — esperando I/O (no interruptible)
Z     Zombie — terminó pero el padre no lo recogió
T     Stopped — detenido (Ctrl+Z o SIGSTOP)
I     Idle — kernel thread inactivo

Modificadores:
<     alta prioridad
N     baja prioridad
L     páginas bloqueadas en memoria
s     session leader
l     multi-threaded
+     en foreground
EOF
echo ""

# -----------------------------------------------------------------------------
# pgrep y pkill
# -----------------------------------------------------------------------------
echo "=== pgrep / pkill ==="
echo ""

echo "--- pgrep (buscar PID por nombre) ---"
echo "PIDs de bash: $(pgrep bash | tr '\n' ' ')"
echo "PID más reciente de bash: $(pgrep -n bash)"
echo ""

echo "--- pgrep con usuario ---"
pgrep -u "$(whoami)" -l | head -5
echo ""

# pkill — matar por nombre (cuidado en producción)
# pkill proceso_nombre
# pkill -9 proceso_nombre   → forzar
# pkill -u usuario          → matar todos los procesos de un usuario

# -----------------------------------------------------------------------------
# kill — enviar señales
# -----------------------------------------------------------------------------
echo "=== kill — señales ==="
cat << 'EOF'
Señales más usadas:
  kill -l                → listar todas las señales
  kill PID               → SIGTERM (15) — terminar limpiamente
  kill -9 PID            → SIGKILL — forzar (no se puede ignorar)
  kill -1 PID            → SIGHUP  — recargar configuración
  kill -19 PID           → SIGSTOP — pausar
  kill -18 PID           → SIGCONT — continuar

Diferencia SIGTERM vs SIGKILL:
  SIGTERM → el proceso puede capturarla, limpiar y cerrar ordenadamente
  SIGKILL → el kernel mata el proceso inmediatamente, sin aviso
  Usar siempre SIGTERM primero. SIGKILL solo si no responde.
EOF
echo ""

echo "Demo — lanzar y matar proceso:"
sleep 60 &
TEST_PID=$!
echo "Proceso sleep lanzado: PID $TEST_PID"
kill -15 "$TEST_PID" 2>/dev/null
sleep 0.2
if ! kill -0 "$TEST_PID" 2>/dev/null; then
    echo "Proceso $TEST_PID terminado con SIGTERM ✓"
fi
