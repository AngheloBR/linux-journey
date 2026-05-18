#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================
set -euo pipefail

IMAGEN="/tmp/disco_prueba.img"
MONTAJE="/mnt/prueba"

echo "1. Crear imagen de disco (50MB):"
dd if=/dev/zero of="$IMAGEN" bs=1M count=50 2>&1 | tail -1
ls -lh "$IMAGEN"
echo ""

echo "2. Formatear con ext4:"
mkfs.ext4 "$IMAGEN" 2>&1 | tail -3
echo ""

echo "3. Montar imagen:"
sudo mkdir -p "$MONTAJE"
sudo mount -o loop "$IMAGEN" "$MONTAJE"
echo "  Montada en $MONTAJE"
echo ""

echo "4. Verificar montaje:"
mount | grep prueba
df -h "$MONTAJE"
echo ""

echo "5. Crear archivos:"
sudo touch "$MONTAJE/archivo1.txt"
echo "hola desde la imagen" | sudo tee "$MONTAJE/hola.txt"
ls -la "$MONTAJE/"
echo ""

echo "6. Desmontar:"
sudo umount "$MONTAJE"
echo "  Desmontada."
echo ""

echo "7. Remontar y verificar persistencia:"
sudo mount -o loop "$IMAGEN" "$MONTAJE"
echo "  Archivos persistidos:"
ls -la "$MONTAJE/"
echo ""

echo "8. Limpieza:"
sudo umount "$MONTAJE"
rm -f "$IMAGEN"
echo "  Todo limpio."
