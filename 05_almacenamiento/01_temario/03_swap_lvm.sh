#!/usr/bin/env bash
# =============================================================================
# 03_swap_lvm.sh
# Swap, LVM y gestión avanzada de almacenamiento
# =============================================================================

# -----------------------------------------------------------------------------
# SWAP — memoria de intercambio
# -----------------------------------------------------------------------------
echo "=== SWAP ==="
echo ""

echo "--- Estado actual del swap ---"
swapon --show 2>/dev/null || free -h | grep Swap
echo ""

echo "--- Uso de memoria + swap ---"
free -h
echo ""

cat << 'EOF'
SWAP EN LINUX:
El swap permite usar disco como "memoria extra" cuando la RAM se llena.
Puede ser una partición (/dev/sda2) o un archivo (/swapfile).

CREAR SWAPFILE:
  sudo fallocate -l 2G /swapfile    → crear archivo de 2GB
  sudo chmod 600 /swapfile          → permisos correctos
  sudo mkswap /swapfile             → formatear como swap
  sudo swapon /swapfile             → activar ahora
  
  Agregar a /etc/fstab para persistir:
  /swapfile none swap defaults 0 0

SWAPPINESS:
  cat /proc/sys/vm/swappiness       → ver valor actual (default: 60)
  sudo sysctl vm.swappiness=10      → cambiar en caliente
  
  Para SSDs se recomienda: vm.swappiness=10
  En /etc/sysctl.d/99-sysctl.conf:
    vm.swappiness=10

DESACTIVAR SWAP:
  sudo swapoff /swapfile
  sudo swapoff -a                   → desactivar todo el swap
EOF
echo ""

echo "--- swappiness actual ---"
cat /proc/sys/vm/swappiness 2>/dev/null
echo ""

# -----------------------------------------------------------------------------
# LVM — Logical Volume Manager
# -----------------------------------------------------------------------------
echo "=== LVM — Logical Volume Manager ==="
echo ""
cat << 'EOF'
LVM agrega una capa de abstracción entre el hardware y el filesystem.
Permite redimensionar volúmenes en caliente, snapshots, y más.

CONCEPTOS:
  PV (Physical Volume)  → disco o partición física (/dev/sdb)
  VG (Volume Group)     → agrupa varios PVs en un pool
  LV (Logical Volume)   → "partición virtual" dentro del VG

FLUJO:
  disco → PV → VG → LV → filesystem

COMANDOS:
  --- Physical Volumes ---
  sudo pvcreate /dev/sdb            → crear PV
  sudo pvdisplay                    → ver PVs
  sudo pvs                          → resumen de PVs

  --- Volume Groups ---
  sudo vgcreate mi_vg /dev/sdb      → crear VG
  sudo vgextend mi_vg /dev/sdc      → agregar disco al VG
  sudo vgdisplay                    → ver VGs
  sudo vgs                          → resumen de VGs

  --- Logical Volumes ---
  sudo lvcreate -L 20G -n datos mi_vg    → crear LV de 20GB
  sudo lvcreate -l 100%FREE -n home mi_vg → usar todo el espacio libre
  sudo lvdisplay                          → ver LVs
  sudo lvs                                → resumen de LVs

  --- Redimensionar ---
  sudo lvextend -L +10G /dev/mi_vg/datos  → ampliar 10GB
  sudo resize2fs /dev/mi_vg/datos         → resize filesystem ext4
  sudo xfs_growfs /mnt/datos              → resize filesystem xfs

  --- Snapshots ---
  sudo lvcreate -L 5G -s -n snap_datos /dev/mi_vg/datos
  sudo lvremove /dev/mi_vg/snap_datos
EOF
echo ""

echo "--- LVM instalado ---"
if command -v pvs &>/dev/null; then
    echo "LVM disponible."
    sudo pvs 2>/dev/null || echo "  (sin PVs configurados o sin sudo)"
    sudo vgs 2>/dev/null || true
    sudo lvs 2>/dev/null || true
else
    echo "  LVM no instalado (sudo pacman -S lvm2)"
fi
echo ""

# -----------------------------------------------------------------------------
# MONITOREO DE I/O
# -----------------------------------------------------------------------------
echo "=== Monitoreo de I/O ==="
cat << 'EOF'
iostat -x 1 3    → estadísticas detalladas de I/O cada segundo (3 veces)
iotop            → procesos por uso de I/O (como top para disco)
hdparm -tT /dev/sda  → benchmark de lectura del disco

Columnas importantes de iostat:
  %util  → porcentaje de tiempo que el disco está ocupado
  await  → tiempo promedio de espera (ms) — >20ms es lento
  r/s    → lecturas por segundo
  w/s    → escrituras por segundo
EOF

if command -v iostat &>/dev/null; then
    echo ""
    echo "--- iostat rápido ---"
    iostat -d 2>/dev/null | head -10
fi
