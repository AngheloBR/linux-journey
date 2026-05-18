#!/usr/bin/env bash
# =============================================================================
# 02_mount_fstab.sh
# Montar sistemas de archivos — mount, umount, fstab
# =============================================================================

# -----------------------------------------------------------------------------
# mount — montar sistemas de archivos
# -----------------------------------------------------------------------------
echo "=== mount ==="
echo ""

echo "--- Sistemas de archivos montados actualmente ---"
mount | grep -v "^cgroup\|^proc\|^sys\|^dev\|^run\|^tmpfs\|^udev" | \
    grep -v "^sysfs\|^securityfs\|^pstore\|^bpf\|^tracefs\|^debugfs" | \
    head -15
echo ""

echo "--- Formato legible ---"
findmnt --real 2>/dev/null | head -15
echo ""

cat << 'EOF'
MONTAR MANUALMENTE:
  sudo mount /dev/sdb1 /mnt/usb          → montar en /mnt/usb
  sudo mount -t ext4 /dev/sdb1 /mnt/usb  → especificar filesystem
  sudo mount -o ro /dev/sdb1 /mnt/usb    → solo lectura
  sudo mount -o remount,rw /             → remontar raíz como rw

MONTAR IMAGEN ISO:
  sudo mount -o loop archivo.iso /mnt/iso

MONTAR CARPETA SAMBA/NFS:
  sudo mount -t cifs //servidor/share /mnt/share -o user=anghelo
  sudo mount -t nfs servidor:/export /mnt/nfs

DESMONTAR:
  sudo umount /mnt/usb
  sudo umount /dev/sdb1
  sudo umount -l /mnt/usb    → lazy (desmonta cuando no hay actividad)
  sudo umount -f /mnt/nfs    → forzar (NFS colgado)

Ver qué está usando el punto de montaje:
  lsof /mnt/usb              → archivos abiertos
  fuser /mnt/usb             → procesos usando el mount
EOF
echo ""

# -----------------------------------------------------------------------------
# /etc/fstab — montaje automático
# -----------------------------------------------------------------------------
echo "=== /etc/fstab ==="
echo ""
cat /etc/fstab
echo ""

cat << 'EOF'
FORMATO DE /etc/fstab:
  dispositivo  punto_montaje  tipo_fs  opciones  dump  pass

  /dev/sda1    /              ext4     defaults  0     1
  UUID=abc123  /home          btrfs    defaults  0     2
  /dev/sdb1    /mnt/datos     xfs      defaults  0     2
  tmpfs        /tmp           tmpfs    defaults  0     0

COLUMNAS:
  1. Dispositivo: /dev/sda1, UUID=xxx, LABEL=xxx
  2. Punto de montaje: /, /home, /mnt/usb
  3. Tipo: ext4, btrfs, xfs, vfat, swap, tmpfs
  4. Opciones: defaults, ro, noexec, nosuid, noatime
  5. dump: 0=no backup con dump, 1=sí
  6. pass: orden de fsck (0=no, 1=raíz, 2=otros)

OPCIONES COMUNES:
  defaults   → rw, suid, dev, exec, auto, nouser, async
  noatime    → no actualizar tiempo de acceso (mejor rendimiento)
  nosuid     → ignorar SUID/SGID bits
  noexec     → no permitir ejecutables
  ro         → solo lectura
  rw         → lectura y escritura
  auto/noauto → montar/no montar con mount -a

USAR UUID EN VEZ DE /dev/:
  Los nombres /dev/sdX pueden cambiar entre reinicios.
  Los UUID son fijos.
  Ver UUID: sudo blkid

PROBAR SIN REINICIAR:
  sudo mount -a     → montar todo lo de fstab que no esté montado
  sudo mount -fav   → simular (dry-run) montaje de fstab
EOF
