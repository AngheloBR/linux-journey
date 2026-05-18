#!/usr/bin/env bash
# =============================================================================
# 03_solucion.sh
# Solución — Ejercicio 3
# =============================================================================

mkdir -p /tmp/lj_links_test
cd /tmp/lj_links_test

echo "=== Hard Link ==="
echo "versión 1.0" > original.txt
ln original.txt hardlink.txt

echo "Inodes:"
ls -li original.txt hardlink.txt
echo ""

echo "Modificar vía hardlink:"
echo "editado vía hardlink" >> hardlink.txt
echo "Contenido de original.txt:"
cat original.txt
echo ""

echo "Eliminar original — hardlink sigue:"
rm original.txt
echo "hardlink.txt sigue existiendo:"
cat hardlink.txt
echo ""

echo "=== Symbolic Link ==="
echo "soy el destino" > destino.txt
ln -s /tmp/lj_links_test/destino.txt enlace.txt

echo "Symlink:"
ls -la enlace.txt
echo ""

echo "Leer a través del symlink:"
cat enlace.txt
echo ""

echo "Eliminar destino — symlink se rompe:"
rm destino.txt
ls -la enlace.txt
cat enlace.txt 2>&1 || true
echo ""

echo "=== Symlinks reales del sistema ==="
echo "/etc/localtime apunta a:"
ls -la /etc/localtime 2>/dev/null

echo "/bin es symlink:"
ls -la /bin 2>/dev/null | head -2

echo "Python symlinks:"
ls -la /usr/bin/python* 2>/dev/null | head -5 || echo "  (python no encontrado)"

cd ~
rm -rf /tmp/lj_links_test
echo ""
echo "Limpieza completada."
