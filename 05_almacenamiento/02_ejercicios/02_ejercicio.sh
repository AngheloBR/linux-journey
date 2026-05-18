#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — Montar y desmontar
# =============================================================================

# INSTRUCCIONES:
# Practica el montaje de sistemas de archivos:
#
# 1. Crea un archivo de imagen de disco de prueba con dd:
#    dd if=/dev/zero of=/tmp/disco_prueba.img bs=1M count=50
#    (crea un archivo de 50MB lleno de ceros)
#
# 2. Formatea la imagen con ext4:
#    mkfs.ext4 /tmp/disco_prueba.img
#    (mkfs.ext4 puede formatear archivos directamente)
#
# 3. Monta la imagen en /mnt/prueba:
#    sudo mkdir -p /mnt/prueba
#    sudo mount -o loop /tmp/disco_prueba.img /mnt/prueba
#
# 4. Verifica que está montada:
#    mount | grep prueba
#    df -h /mnt/prueba
#
# 5. Crea algunos archivos dentro:
#    sudo touch /mnt/prueba/archivo1.txt
#    echo "hola desde la imagen" | sudo tee /mnt/prueba/hola.txt
#    ls /mnt/prueba/
#
# 6. Desmonta:
#    sudo umount /mnt/prueba
#
# 7. Vuelve a montar y verifica que los archivos persisten.
#
# 8. Desmonta y limpia:
#    sudo umount /mnt/prueba
#    rm /tmp/disco_prueba.img
#
# NOTA: mkfs.ext4 puede no estar disponible en todos los sistemas.
# Alternativa: mkfs.vfat /tmp/disco_prueba.img
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
