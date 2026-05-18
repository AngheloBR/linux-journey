#!/usr/bin/env bash
# =============================================================================
# 03_links_y_tipos.sh
# Links simbólicos, hard links y tipos de archivos en Linux
# =============================================================================

# -----------------------------------------------------------------------------
# TIPOS DE ARCHIVOS EN LINUX
# -----------------------------------------------------------------------------
# En Linux "todo es un archivo". Cada archivo tiene un tipo indicado
# por el primer carácter en ls -la:
#
# -   archivo regular
# d   directorio
# l   link simbólico (symlink)
# b   dispositivo de bloque (discos)
# c   dispositivo de carácter (teclado, terminal)
# p   pipe (FIFO)
# s   socket

echo "=== Tipos de archivos ==="
echo ""
echo "Ejemplos en el sistema:"
printf "  %-35s %s\n" "$(ls -ld /etc)" "→ directorio (d)"
printf "  %-35s %s\n" "$(ls -l /etc/hostname 2>/dev/null | head -1)" "→ archivo regular (-)"
ls -l /dev/sda 2>/dev/null && echo "→ dispositivo de bloque (b)" || true
ls -l /dev/tty 2>/dev/null | head -1
echo ""

# -----------------------------------------------------------------------------
# HARD LINKS
# -----------------------------------------------------------------------------
# Un hard link es otro nombre para el mismo archivo (mismo inode).
# - Ambos nombres apuntan a los mismos datos en disco
# - Eliminar uno no elimina los datos mientras exista el otro
# - No puede cruzar sistemas de archivos
# - No puede linkear directorios

echo "=== Hard Links ==="
mkdir -p /tmp/lj_links

echo "datos originales" > /tmp/lj_links/original.txt
ln /tmp/lj_links/original.txt /tmp/lj_links/hardlink.txt

echo "Inodes (deben ser iguales):"
ls -li /tmp/lj_links/
echo ""

echo "Modificar uno afecta al otro:"
echo "modificado" >> /tmp/lj_links/hardlink.txt
cat /tmp/lj_links/original.txt
echo ""

echo "Eliminar el original — el hardlink sigue con los datos:"
rm /tmp/lj_links/original.txt
cat /tmp/lj_links/hardlink.txt
echo ""

# -----------------------------------------------------------------------------
# SYMBOLIC LINKS (SYMLINKS)
# -----------------------------------------------------------------------------
# Un symlink es un archivo que apunta a otro archivo por su ruta.
# - Puede cruzar sistemas de archivos
# - Puede linkear directorios
# - Si el destino se elimina, el symlink queda "roto"
# - ls -la muestra: link -> destino

echo "=== Symbolic Links ==="

echo "datos reales" > /tmp/lj_links/real.txt
ln -s /tmp/lj_links/real.txt /tmp/lj_links/symlink.txt

echo "El symlink apunta al original:"
ls -la /tmp/lj_links/symlink.txt
echo ""

echo "Leer a través del symlink:"
cat /tmp/lj_links/symlink.txt
echo ""

echo "Eliminar el original — symlink queda roto:"
rm /tmp/lj_links/real.txt
ls -la /tmp/lj_links/symlink.txt   # muestra en rojo si está roto
cat /tmp/lj_links/symlink.txt 2>&1 || true
echo ""

# -----------------------------------------------------------------------------
# SYMLINKS EN LA PRÁCTICA
# -----------------------------------------------------------------------------
echo "=== Symlinks reales en el sistema ==="
ls -la /usr/bin/python* 2>/dev/null | head -5 || echo "  (python no instalado)"
ls -la /usr/bin/sh
echo ""

echo "=== Cómo se usan symlinks ==="
cat << 'EOF'
Casos de uso comunes:
  1. Versiones de software:
     python → python3.11
     java   → jdk-21/bin/java

  2. Configuraciones:
     /etc/localtime → /usr/share/zoneinfo/America/Lima

  3. Nginx/Apache:
     sites-enabled/mi-sitio → ../sites-available/mi-sitio

  4. Accesos rápidos:
     ln -s ~/proyectos/bash-journey ~/bj
EOF

# Limpieza
rm -rf /tmp/lj_links
