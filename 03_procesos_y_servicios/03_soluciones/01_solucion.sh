#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

echo "1. Total de procesos:"
total=$(ps aux | wc -l)
echo "  $(( total - 1 )) procesos corriendo"
echo ""

echo "2. Proceso con más CPU:"
ps aux --sort=-%cpu --no-headers | head -1 | \
    awk '{printf "  PID:%-8s Usuario:%-12s CPU:%-6s %s\n", $2, $1, $3, $11}'
echo ""

echo "3. Proceso con más memoria:"
ps aux --sort=-%mem --no-headers | head -1 | \
    awk '{printf "  PID:%-8s Usuario:%-12s MEM:%-6s VSZ:%-8s RSS:%-8s %s\n", $2, $1, $4, $5, $6, $11}'
echo ""

echo "4. Procesos de mi usuario:"
ps aux --no-headers -u "$(whoami)" | wc -l
echo ""

echo "5. Árbol de procesos:"
ps --forest -u "$(whoami)" | head -20
echo ""

echo "6. Lanzar, verificar y matar proceso:"
sleep 120 &
PID=$!
echo "  PID lanzado: $PID"

if kill -0 "$PID" 2>/dev/null; then
    echo "  Proceso existe: ✓"
fi

kill -15 "$PID" 2>/dev/null
sleep 0.2

if ! kill -0 "$PID" 2>/dev/null; then
    echo "  Proceso terminado: ✓"
fi
echo ""

echo "7. PID 1:"
ps -p 1 -o pid,comm,args --no-headers
echo ""

echo "8. Procesos de mi usuario con pgrep:"
pgrep -u "$(whoami)" -l | head -10
