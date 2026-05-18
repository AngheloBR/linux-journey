#!/usr/bin/env bash
# =============================================================================
# 01_permisos.sh
# Permisos en Linux — chmod, chown, umask
# =============================================================================

# -----------------------------------------------------------------------------
# SISTEMA DE PERMISOS
# -----------------------------------------------------------------------------
# Cada archivo tiene 3 grupos de permisos:
# - owner  (dueño)
# - group  (grupo)
# - others (todos los demás)
#
# Y 3 tipos de permiso:
# - r (read)    = 4
# - w (write)   = 2
# - x (execute) = 1
#
# Ejemplo: -rwxr-xr--
#           ^^^       → owner:  rwx = 7 (leer, escribir, ejecutar)
#              ^^^    → group:  r-x = 5 (leer, ejecutar)
#                 ^^^ → others: r-- = 4 (solo leer)

echo "=== Permisos de archivos de ejemplo ==="
ls -la /etc/passwd /etc/shadow /usr/bin/sudo 2>/dev/null
echo ""

# -----------------------------------------------------------------------------
# chmod — cambiar permisos
# -----------------------------------------------------------------------------
echo "=== chmod ==="
mkdir -p /tmp/lj_permisos
touch /tmp/lj_permisos/archivo.txt
touch /tmp/lj_permisos/script.sh

echo "--- Notación octal ---"
chmod 755 /tmp/lj_permisos/script.sh    # rwxr-xr-x
chmod 644 /tmp/lj_permisos/archivo.txt  # rw-r--r--
ls -l /tmp/lj_permisos/
echo ""

echo "--- Notación simbólica ---"
# u = user/owner, g = group, o = others, a = all
# + agrega, - quita, = establece exacto

chmod u+x /tmp/lj_permisos/archivo.txt   # agrega ejecución al owner
chmod go-r /tmp/lj_permisos/archivo.txt  # quita lectura a group y others
chmod a=rw /tmp/lj_permisos/archivo.txt  # todos tienen rw
ls -l /tmp/lj_permisos/archivo.txt
echo ""

echo "--- chmod -R recursivo ---"
mkdir -p /tmp/lj_permisos/subdir
touch /tmp/lj_permisos/subdir/file.txt
chmod -R 750 /tmp/lj_permisos/
ls -lR /tmp/lj_permisos/
echo ""

# -----------------------------------------------------------------------------
# chown — cambiar dueño y grupo
# -----------------------------------------------------------------------------
echo "=== chown ==="
echo "  chown usuario archivo         → cambia dueño"
echo "  chown usuario:grupo archivo   → cambia dueño y grupo"
echo "  chown :grupo archivo          → solo cambia grupo"
echo "  chown -R usuario:grupo dir/   → recursivo"
echo ""
echo "  Ejemplo (requiere root):"
echo "  sudo chown anghelo:users archivo.txt"
echo "  sudo chown -R www-data:www-data /var/www/"
echo ""

# -----------------------------------------------------------------------------
# umask — permisos por defecto
# -----------------------------------------------------------------------------
echo "=== umask ==="
echo "umask define qué permisos se QUITAN al crear archivos."
echo "Permisos base: 666 (archivos), 777 (directorios)"
echo "Permisos reales = base - umask"
echo ""
echo "umask actual: $(umask)"
echo ""

# umask 022 → archivos: 644, directorios: 755
# umask 027 → archivos: 640, directorios: 750
# umask 077 → archivos: 600, directorios: 700 (más restrictivo)

echo "Demostración:"
umask 022
touch /tmp/lj_permisos/con_022.txt
mkdir /tmp/lj_permisos/dir_022

umask 077
touch /tmp/lj_permisos/con_077.txt
mkdir /tmp/lj_permisos/dir_077 2>/dev/null || true

ls -l /tmp/lj_permisos/con_022.txt /tmp/lj_permisos/con_077.txt
ls -ld /tmp/lj_permisos/dir_022 /tmp/lj_permisos/dir_077 2>/dev/null
echo ""

# Restaurar umask normal
umask 022

# -----------------------------------------------------------------------------
# PERMISOS ESPECIALES
# -----------------------------------------------------------------------------
echo "=== Permisos especiales ==="
cat << 'EOF'
SUID (Set User ID) — bit 4:
  Ejecuta el binario con los permisos del DUEÑO, no del usuario que lo corre.
  Ejemplo: /usr/bin/passwd (necesita escribir en /etc/shadow como root)
  ls -la /usr/bin/passwd → -rwsr-xr-x (la 's' en owner execute)
  chmod u+s archivo   o   chmod 4755 archivo

SGID (Set Group ID) — bit 2:
  En archivos: ejecuta con los permisos del GRUPO del archivo.
  En directorios: nuevos archivos heredan el grupo del directorio.
  chmod g+s directorio   o   chmod 2755

Sticky bit — bit 1:
  En directorios: solo el dueño puede eliminar sus propios archivos.
  Ejemplo: /tmp (cualquiera escribe, nadie borra lo de otro)
  ls -ld /tmp → drwxrwxrwt (la 't' en others execute)
  chmod +t directorio   o   chmod 1777
EOF
echo ""

ls -la /usr/bin/passwd /tmp 2>/dev/null

# Limpieza
rm -rf /tmp/lj_permisos
