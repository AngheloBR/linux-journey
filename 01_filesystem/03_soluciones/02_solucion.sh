#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

echo "1. Logs modificados en últimos 7 días:"
find /var/log -name "*.log" -mtime -7 2>/dev/null | head -5
echo ""

echo "2. Archivos en /etc legibles por otros:"
find /etc -maxdepth 1 -perm -o=r -type f 2>/dev/null | head -5
echo ""

echo "3. Directorios vacíos en /tmp:"
find /tmp -maxdepth 2 -empty -type d 2>/dev/null | head -5
echo ""

echo "4. Archivos en /usr/bin mayores de 5MB:"
find /usr/bin -size +5M -type f 2>/dev/null | head -5
echo ""

echo "5. Symlinks en /usr/bin:"
find /usr/bin -type l 2>/dev/null | head -5
echo ""

echo "6. Crear árbol de prueba:"
mkdir -p /tmp/find_test/{a,b,c}
echo "datos" > /tmp/find_test/a/archivo1.txt
echo "log"   > /tmp/find_test/a/archivo2.log
echo "#!/usr/bin/env bash" > /tmp/find_test/b/script.sh
echo "col1,col2" > /tmp/find_test/b/datos.csv
echo "notas"  > /tmp/find_test/c/notas.txt

echo "a) Permisos de todos los archivos:"
find /tmp/find_test -type f -exec ls -l {} \;
echo ""

echo "b) chmod 755 a los .sh:"
find /tmp/find_test -name "*.sh" -exec chmod 755 {} \;
ls -l /tmp/find_test/b/script.sh
echo ""

echo "7. Limpieza:"
rm -rf /tmp/find_test
echo "Eliminado."
