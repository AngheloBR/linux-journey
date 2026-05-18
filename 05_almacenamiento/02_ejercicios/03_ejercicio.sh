#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Script de análisis de almacenamiento
# =============================================================================

# INSTRUCCIONES:
# Crea un script "disk_report.sh" que genere un reporte de almacenamiento.
#
# Uso: ./disk_report.sh [-w <umbral>] [-c <umbral>] [-o <archivo>] [-h]
#   -w <n>   Umbral warning en % (default: 70)
#   -c <n>   Umbral critical en % (default: 85)
#   -o <f>   Guardar reporte en archivo (default: solo pantalla)
#   -h       Ayuda
#
# El reporte incluye:
#
# 1. RESUMEN DEL SISTEMA
#    - Hostname, fecha
#    - Total de discos físicos (lsblk -d)
#    - Espacio total del sistema
#
# 2. USO POR FILESYSTEM
#    Para cada filesystem (sin tmpfs/udev):
#    - Nombre del dispositivo
#    - Punto de montaje
#    - Tipo de filesystem
#    - Tamaño total / usado / libre
#    - % de uso con barra visual tipo:
#      [████████░░░░░░░░░░░░] 42%
#    - Color: verde <70%, amarillo 70-85%, rojo >85%
#
# 3. TOP 5 DIRECTORIOS MÁS GRANDES
#    del filesystem con más uso
#    usa du -sh directorio/* 2>/dev/null | sort -rh | head -5
#
# 4. SWAP
#    - Estado (activo/inactivo)
#    - Tamaño y uso si está activo
#
# 5. ALERTAS
#    Lista todos los filesystems que superan el umbral warning o critical
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
