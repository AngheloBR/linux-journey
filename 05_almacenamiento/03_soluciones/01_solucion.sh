#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

echo "1. Discos y particiones:"
lsblk
echo ""
lsblk -f
echo ""

echo "2. Espacio del sistema:"
df -h | grep -v tmpfs | grep -v udev
echo ""
echo "Filesystem con menos espacio libre:"
df -h | grep -v tmpfs | grep -v udev | grep -v Filesystem | \
    sort -k4 -h | head -1
echo ""

echo "3. Filesystem de /:"
df -T / | tail -1
echo ""

echo "4. Tamaño de directorios principales:"
for dir in /usr /var /home /tmp; do
    printf "  %-8s %s\n" "$(du -sh "$dir" 2>/dev/null | cut -f1)" "$dir"
done
echo ""

echo "5. Archivos más grandes en /var/log:"
find /var/log -type f -exec du -sh {} \; 2>/dev/null | sort -rh | head -5
echo ""

echo "6. Swap:"
swapon --show 2>/dev/null || echo "  Sin swap activo"
free -h | grep Swap
echo ""

echo "7. UUID de la partición raíz:"
root_dev=$(df / | tail -1 | awk '{print $1}')
sudo blkid "$root_dev" 2>/dev/null | grep -o 'UUID="[^"]*"' || \
    lsblk -o NAME,UUID | grep "$(basename "$root_dev")"
echo ""

echo "8. /etc/fstab comentado:"
while IFS= read -r linea; do
    if [[ "$linea" =~ ^# || -z "$linea" ]]; then
        echo "$linea"
    else
        dispositivo=$(echo "$linea" | awk '{print $1}')
        montaje=$(echo "$linea" | awk '{print $2}')
        tipo=$(echo "$linea" | awk '{print $3}')
        echo "$linea  # → $dispositivo se monta en $montaje como $tipo"
    fi
done < /etc/fstab
