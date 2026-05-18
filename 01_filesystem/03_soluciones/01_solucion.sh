#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

echo "1. Archivos de configuración en /etc:"
ls /etc | head -10
echo ""

echo "2. Modelo de CPU:"
grep "model name" /proc/cpuinfo | head -2
echo ""

echo "3. Espacio en /var/log:"
du -sh /var/log 2>/dev/null
echo "Archivo más grande:"
find /var/log -type f 2>/dev/null | xargs ls -lS 2>/dev/null | head -3
echo ""

echo "4. Crear estructura:"
mkdir -p /tmp/lj_ejercicio/{docs,scripts,config}
ls /tmp/lj_ejercicio/
echo ""

echo "5. Crear archivos:"
touch /tmp/lj_ejercicio/docs/{notas.txt,manual.md,referencia.txt}
ls /tmp/lj_ejercicio/docs/
echo ""

echo "6. Copiar .txt a config/:"
cp /tmp/lj_ejercicio/docs/*.txt /tmp/lj_ejercicio/config/
ls /tmp/lj_ejercicio/config/
echo ""

echo "7. Renombrar manual.md:"
mv /tmp/lj_ejercicio/docs/manual.md /tmp/lj_ejercicio/docs/guia.md
ls /tmp/lj_ejercicio/docs/
echo ""

echo "8. Buscar archivos .md:"
find /tmp/lj_ejercicio -name "*.md"
echo ""

echo "9. Eliminar todo:"
rm -rf /tmp/lj_ejercicio
echo "Eliminado."
echo ""

echo "10. Diferencia /bin vs /usr/bin:"
ls -la /bin | head -3
echo "En sistemas modernos /bin es un symlink a /usr/bin."
echo "La separación histórica era para el arranque del sistema."
echo "Hoy están unificados en la mayoría de distros."
