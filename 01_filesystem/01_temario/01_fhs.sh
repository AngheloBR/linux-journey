#!/usr/bin/env bash
# =============================================================================
# 01_fhs.sh
# Filesystem Hierarchy Standard — la estructura de directorios en Linux
# =============================================================================
# En Linux todo es un archivo. El FHS define dónde va cada cosa.
# Conocer el FHS es fundamental para moverse con confianza en cualquier distro.

echo "=== Raíz del sistema: / ==="
echo ""

# -----------------------------------------------------------------------------
# DIRECTORIOS PRINCIPALES
# -----------------------------------------------------------------------------
cat << 'EOF'
/           → raíz del sistema, todo parte de aquí
├── bin     → binarios esenciales del sistema (ls, cp, mv, bash)
├── sbin    → binarios del sistema para root (fdisk, iptables)
├── etc     → archivos de configuración del sistema
├── home    → directorios personales de los usuarios (/home/anghelo)
├── root    → directorio home del usuario root
├── var     → datos variables (logs, bases de datos, colas de correo)
├── tmp     → archivos temporales (se borran al reiniciar)
├── usr     → programas y datos de usuarios
│   ├── bin     → binarios de aplicaciones instaladas
│   ├── lib     → librerías compartidas
│   ├── local   → software instalado manualmente (no por el gestor)
│   └── share   → datos compartidos (documentación, iconos)
├── lib     → librerías esenciales del sistema
├── dev     → archivos de dispositivos (discos, teclado, /dev/null)
├── proc    → sistema de archivos virtual — info de procesos y kernel
├── sys     → sistema de archivos virtual — info del hardware
├── mnt     → punto de montaje temporal para sistemas de archivos
├── media   → montaje automático de dispositivos removibles (USB, CD)
├── opt     → software opcional de terceros
├── boot    → archivos de arranque (kernel, GRUB)
├── run     → datos de runtime desde el arranque
└── srv     → datos de servicios (web, FTP)
EOF

echo ""

# -----------------------------------------------------------------------------
# DIRECTORIOS CLAVE PARA EL DÍA A DÍA
# -----------------------------------------------------------------------------
echo "=== Directorios más usados ==="
printf "  %-20s %s\n" "/etc/passwd"       "Lista de usuarios del sistema"
printf "  %-20s %s\n" "/etc/shadow"       "Contraseñas hasheadas (solo root)"
printf "  %-20s %s\n" "/etc/hosts"        "Resolución local de nombres"
printf "  %-20s %s\n" "/etc/fstab"        "Sistemas de archivos a montar"
printf "  %-20s %s\n" "/var/log/"         "Todos los logs del sistema"
printf "  %-20s %s\n" "/proc/cpuinfo"     "Info del procesador"
printf "  %-20s %s\n" "/proc/meminfo"     "Info de la memoria"
printf "  %-20s %s\n" "/dev/null"         "Agujero negro — descarta todo"
printf "  %-20s %s\n" "/dev/zero"         "Genera ceros infinitos"
printf "  %-20s %s\n" "/dev/random"       "Genera bytes aleatorios"
echo ""

# -----------------------------------------------------------------------------
# EXPLORAR EL FILESYSTEM
# -----------------------------------------------------------------------------
echo "=== Explorando / ==="
ls -la / | head -20
echo ""

echo "=== Tamaño de directorios principales ==="
du -sh /etc /var/log /tmp /usr 2>/dev/null | sort -h
echo ""

echo "=== Sistemas de archivos montados ==="
df -hT | grep -v tmpfs | grep -v udev
