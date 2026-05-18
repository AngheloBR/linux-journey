#!/usr/bin/env bash
# =============================================================================
# 02_navegacion.sh
# Navegación y comandos esenciales del filesystem
# =============================================================================

# -----------------------------------------------------------------------------
# RUTAS — absolutas vs relativas
# -----------------------------------------------------------------------------
echo "=== Rutas ==="
echo ""
echo "Ruta absoluta: empieza desde /  → /home/anghelo/proyectos"
echo "Ruta relativa: desde donde estás → ../proyectos  o  ./script.sh"
echo ""

printf "  %-15s %s\n" "."    "directorio actual"
printf "  %-15s %s\n" ".."   "directorio padre"
printf "  %-15s %s\n" "~"    "home del usuario actual ($HOME)"
printf "  %-15s %s\n" "-"    "directorio anterior (cd -)"
echo ""

echo "Directorio actual: $(pwd)"
echo "Home:              $HOME"
echo ""

# -----------------------------------------------------------------------------
# cd — cambiar directorio
# -----------------------------------------------------------------------------
echo "=== cd ==="
cd /tmp
echo "Ahora en: $(pwd)"
cd -   > /dev/null   # volver al anterior
echo "Después de cd -: $(pwd)"
cd ~
echo "Después de cd ~: $(pwd)"
echo ""

# -----------------------------------------------------------------------------
# ls — listar contenido
# -----------------------------------------------------------------------------
echo "=== ls ==="
echo ""
echo "--- ls básico ---"
ls /etc | head -10
echo ""

echo "--- ls -la (todo, formato largo) ---"
ls -la ~ | head -10
echo ""

echo "--- ls -lh (tamaños legibles) ---"
ls -lh /var/log | head -8
echo ""

echo "--- ls -lt (ordenado por fecha) ---"
ls -lt /tmp | head -5
echo ""

# Columnas de ls -la:
# permisos  links  dueño  grupo  tamaño  fecha  nombre
# -rw-r--r--  1  anghelo  users  1234  may 17  archivo.txt

# -----------------------------------------------------------------------------
# cp, mv, rm, mkdir, touch
# -----------------------------------------------------------------------------
echo "=== Operaciones básicas ==="

# Crear directorios de prueba
mkdir -p /tmp/lj_test/subdir
touch /tmp/lj_test/archivo1.txt
touch /tmp/lj_test/archivo2.txt
echo "contenido de prueba" > /tmp/lj_test/archivo1.txt

echo "--- mkdir -p (crea árbol completo) ---"
ls /tmp/lj_test/
echo ""

echo "--- cp (copiar) ---"
cp /tmp/lj_test/archivo1.txt /tmp/lj_test/archivo1_copia.txt
cp -r /tmp/lj_test/subdir /tmp/lj_test/subdir_copia    # -r para directorios
ls /tmp/lj_test/
echo ""

echo "--- mv (mover o renombrar) ---"
mv /tmp/lj_test/archivo2.txt /tmp/lj_test/renombrado.txt
ls /tmp/lj_test/
echo ""

echo "--- touch (crear o actualizar timestamp) ---"
touch /tmp/lj_test/nuevo.txt
ls -l /tmp/lj_test/nuevo.txt
echo ""

echo "--- rm (eliminar) ---"
rm /tmp/lj_test/archivo1_copia.txt
rm -r /tmp/lj_test/subdir_copia    # -r para directorios
ls /tmp/lj_test/
echo ""

# -----------------------------------------------------------------------------
# find — buscar archivos
# -----------------------------------------------------------------------------
echo "=== find ==="

echo "--- Buscar por nombre ---"
find /etc -name "*.conf" 2>/dev/null | head -5
echo ""

echo "--- Buscar por tipo ---"
find /tmp/lj_test -type f    # solo archivos
find /tmp/lj_test -type d    # solo directorios
echo ""

echo "--- Buscar por tamaño ---"
find /var/log -size +1M 2>/dev/null | head -5
echo ""

echo "--- Buscar por fecha de modificación ---"
find /tmp -mtime -1 2>/dev/null | head -5   # modificados en las últimas 24h
echo ""

# Limpieza
rm -rf /tmp/lj_test
