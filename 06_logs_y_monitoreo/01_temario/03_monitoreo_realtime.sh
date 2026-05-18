#!/usr/bin/env bash
# =============================================================================
# 03_monitoreo_realtime.sh
# Monitoreo en tiempo real — top, htop, vmstat, iotop, watch
# =============================================================================

# -----------------------------------------------------------------------------
# top — monitor clásico
# -----------------------------------------------------------------------------
echo "=== top ==="
cat << 'EOF'
top muestra procesos en tiempo real.

ATAJOS DENTRO DE top:
  q         → salir
  k         → matar proceso (pide PID)
  r         → cambiar prioridad (renice)
  M         → ordenar por memoria
  P         → ordenar por CPU (default)
  T         → ordenar por tiempo
  1         → ver cada CPU por separado
  H         → ver threads
  u         → filtrar por usuario
  f         → configurar campos visibles

CABECERA DE top:
  load average: X Y Z → carga promedio 1, 5, 15 minutos
  Si load > nro_cpus → sistema saturado

  Tasks: X running, Y sleeping, Z stopped, W zombie
  %Cpu: us=usuario, sy=sistema, ni=nice, id=idle, wa=I/O wait
  
  id (idle) bajo → CPU ocupada
  wa (iowait) alto → cuello de botella en disco

USO NO INTERACTIVO:
  top -bn1             → una sola iteración (para scripts)
  top -bn1 -u anghelo  → filtrar por usuario
  top -bn3 -d 1        → 3 iteraciones, cada 1 segundo
EOF
echo ""

echo "--- Snapshot de top ---"
top -bn1 | head -15
echo ""

# -----------------------------------------------------------------------------
# vmstat — estadísticas del sistema
# -----------------------------------------------------------------------------
echo "=== vmstat ==="
cat << 'EOF'
vmstat muestra memoria, procesos, I/O, CPU en una línea.

  vmstat 2 5       → cada 2 segundos, 5 veces
  vmstat -s        → resumen de estadísticas
  vmstat -d        → estadísticas de disco
  vmstat -m        → uso de slab memory

COLUMNAS:
  procs: r=en cola, b=bloqueados esperando I/O
  memory: swpd=swap usado, free=libre, buff=buffers, cache=caché
  io: bi=bloques leídos/s, bo=bloques escritos/s
  cpu: us, sy, id, wa, st (steal en VMs)

  wa alto → el sistema está esperando mucho al disco
  r alto  → hay más procesos que CPUs disponibles
EOF
echo ""
echo "--- vmstat 1 vez ---"
vmstat 1 3 2>/dev/null
echo ""

# -----------------------------------------------------------------------------
# watch — ejecutar comando periódicamente
# -----------------------------------------------------------------------------
echo "=== watch ==="
cat << 'EOF'
watch ejecuta un comando cada N segundos y muestra la salida.

  watch -n 2 df -h              → df cada 2 segundos
  watch -n 1 'ss -tlnp'        → puertos en escucha cada segundo
  watch -d free -h              → resalta diferencias (-d = differences)
  watch -n 0.5 'ps aux --sort=-%cpu | head -6'  → top 5 por CPU

Salir: Ctrl+C
EOF
echo ""

# -----------------------------------------------------------------------------
# Otras herramientas
# -----------------------------------------------------------------------------
echo "=== Otras herramientas de monitoreo ==="
cat << 'EOF'
htop          → top mejorado con interfaz visual y mouse
              → sudo pacman -S htop / sudo apt install htop

iotop         → top para I/O de disco (requiere root)
              → sudo iotop

iftop         → top para tráfico de red (requiere root)
              → sudo iftop

nethogs       → tráfico de red por proceso
              → sudo nethogs

nmon          → monitor completo (CPU, mem, disco, red)
              → nmon

glances       → monitor todo-en-uno con web UI opcional
              → glances

atop          → histórico de recursos del sistema
              → atop

free -h       → uso de memoria en formato legible
uptime        → carga del sistema y tiempo encendido
sar           → historical resource stats (sysstat package)
EOF
echo ""

echo "--- free -h ---"
free -h
echo ""

echo "--- uptime ---"
uptime
echo ""

echo "--- Carga del sistema ---"
cat /proc/loadavg
echo "(procesos_running/procesos_totales pid_ultimo_proceso)"
