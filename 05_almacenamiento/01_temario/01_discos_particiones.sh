#!/usr/bin/env bash
# =============================================================================
# 01_discos_particiones.sh
# Discos y particiones en Linux — lsblk, fdisk, parted
# =============================================================================

# -----------------------------------------------------------------------------
# DISPOSITIVOS DE BLOQUE EN LINUX
# -----------------------------------------------------------------------------
# Los discos aparecen en /dev/ como:
#   /dev/sda    → primer disco SATA/SCSI
#   /dev/sdb    → segundo disco
#   /dev/nvme0n1 → primer disco NVMe
#   /dev/vda    → disco virtual (KVM/VirtualBox)
#
# Las particiones se numeran:
#   /dev/sda1, /dev/sda2  → particiones de sda
#   /dev/nvme0n1p1        → primera partición de NVMe

echo "=== lsblk — listar dispositivos de bloque ==="
echo ""
lsblk
echo ""

echo "--- lsblk con filesystem ---"
lsblk -f 2>/dev/null
echo ""

echo "--- lsblk con tamaños y tipos ---"
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT,LABEL 2>/dev/null
echo ""

# -----------------------------------------------------------------------------
# df — espacio en disco
# -----------------------------------------------------------------------------
echo "=== df — espacio usado/disponible ==="
echo ""

echo "--- df -h (legible) ---"
df -h | grep -v tmpfs | grep -v udev
echo ""

echo "--- df -hT (con tipo de filesystem) ---"
df -hT | grep -v tmpfs | grep -v udev
echo ""

# -----------------------------------------------------------------------------
# du — espacio usado por archivos/directorios
# -----------------------------------------------------------------------------
echo "=== du — espacio por directorio ==="
echo ""

echo "--- Top 10 directorios más grandes en /var ---"
du -sh /var/* 2>/dev/null | sort -rh | head -10
echo ""

echo "--- du -sh (resumen de directorio) ---"
du -sh ~
echo ""

# -----------------------------------------------------------------------------
# TIPOS DE TABLAS DE PARTICIÓN
# -----------------------------------------------------------------------------
echo "=== Tablas de partición ==="
cat << 'EOF'
MBR (Master Boot Record) — legacy:
  - Máximo 4 particiones primarias (o 3 primarias + 1 extendida)
  - Máximo 2TB por disco
  - BIOS/legacy boot

GPT (GUID Partition Table) — moderno:
  - Hasta 128 particiones
  - Soporta discos de hasta 9.4 ZB
  - UEFI boot
  - Recomendado para sistemas nuevos

Ver tipo de tabla:
  sudo fdisk -l /dev/sda
  sudo parted /dev/sda print
EOF
echo ""

echo "--- fdisk -l (requiere root) ---"
sudo fdisk -l 2>/dev/null | grep -E "^Disk |^/dev/" | head -20 || \
    echo "  (requiere sudo)"
echo ""

# -----------------------------------------------------------------------------
# TIPOS DE FILESYSTEM
# -----------------------------------------------------------------------------
echo "=== Tipos de filesystem ==="
cat << 'EOF'
ext4     → estándar en Linux (Ubuntu, Debian) — journaling, maduro
xfs      → alto rendimiento, bueno con archivos grandes (RHEL, Fedora)
btrfs    → moderno, snapshots, RAID integrado, compresión (CachyOS, openSUSE)
f2fs     → optimizado para SSDs y flash
vfat     → FAT32, compatible con Windows/USB
ntfs     → Windows, montable en Linux con ntfs-3g
exfat    → USBs y tarjetas SD grandes
tmpfs    → en RAM (temporal, se pierde al reiniciar)
swap     → partición/archivo de intercambio

Ver filesystem de un dispositivo:
  file -s /dev/sda1
  blkid /dev/sda1
  lsblk -f
EOF
echo ""

echo "--- blkid (requiere root) ---"
sudo blkid 2>/dev/null | head -10 || blkid 2>/dev/null | head -10 || \
    echo "  (requiere sudo o sin dispositivos)"
