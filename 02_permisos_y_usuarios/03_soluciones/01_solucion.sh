#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

mkdir -p /tmp/perm_test
cd /tmp/perm_test

# 1. Crear archivos con permisos
touch publico.txt privado.txt ejecutable.sh config.conf secreto.key

chmod 666 publico.txt
chmod 600 privado.txt
chmod 750 ejecutable.sh
chmod 640 config.conf
chmod 400 secreto.key

echo "=== Permisos iniciales ==="
ls -l
echo ""

# 2. Notación simbólica
chmod a-w publico.txt          # quita escritura a todos
chmod u+x privado.txt          # agrega ejecución al owner
chmod g+rw config.conf         # da rw completo al grupo

echo "=== Después de cambios simbólicos ==="
ls -l publico.txt privado.txt config.conf
echo ""

# 3. Cálculos manuales
cat << 'EOF'
=== Cálculos de permisos ===

chmod 4755:
  4 = SUID → -rwsr-xr-x
  7 = rwx (owner)
  5 = r-x (group)
  5 = r-x (others)
  Resultado: -rwsr-xr-x

chmod 1777:
  1 = sticky bit → drwxrwxrwt
  7 = rwx (owner)
  7 = rwx (group)
  7 = rwx (others)
  Resultado: drwxrwxrwt (como /tmp)

rwxr-x--- en octal:
  rwx = 4+2+1 = 7
  r-x = 4+0+1 = 5
  --- = 0+0+0 = 0
  Resultado: 750
EOF
echo ""

# 4. umask
echo "=== umask ==="
echo "umask actual: $(umask)"
echo "Archivo nuevo tendría: $(( 666 - 8#$(umask) )) → $(printf '%o\n' $(( 8#666 & ~8#$(umask) )))"
echo "Directorio nuevo tendría: $(printf '%o\n' $(( 8#777 & ~8#$(umask) )))"
echo ""

# 5. Limpieza
cd ~
rm -rf /tmp/perm_test
echo "Limpieza completada."
