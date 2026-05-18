#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

mkdir -p /tmp/suid_lab

echo "1. Crear archivos:"
cat > /tmp/suid_lab/normal.sh << 'EOF'
#!/usr/bin/env bash
echo "soy normal"
EOF
cat > /tmp/suid_lab/suid.sh << 'EOF'
#!/usr/bin/env bash
echo "soy SUID"
EOF
cat > /tmp/suid_lab/sgid.sh << 'EOF'
#!/usr/bin/env bash
echo "soy SGID"
EOF
echo "  Archivos creados."
echo ""

echo "2. Asignar permisos:"
chmod 755 /tmp/suid_lab/normal.sh
chmod 4755 /tmp/suid_lab/suid.sh
chmod 2755 /tmp/suid_lab/sgid.sh
echo "  Permisos asignados."
echo ""

echo "3. Verificar con ls -la:"
ls -la /tmp/suid_lab/
echo ""

echo "4. Permisos en octal:"
stat -c "%a %n" /tmp/suid_lab/*
echo ""

echo "5. Directorio con SGID:"
mkdir -p /tmp/sgid_dir
chmod g+s /tmp/sgid_dir
ls -ld /tmp/sgid_dir
touch /tmp/sgid_dir/nuevo_archivo.txt
ls -la /tmp/sgid_dir/
echo ""

echo "6. Directorio con sticky bit:"
mkdir -p /tmp/sticky_dir
chmod 1777 /tmp/sticky_dir
ls -ld /tmp/sticky_dir
echo "  La 't' confirma el sticky bit"
echo ""

echo "7. Buscar SUID en /tmp:"
find /tmp -perm -4000 2>/dev/null
echo ""

echo "8. Limpieza:"
rm -rf /tmp/suid_lab /tmp/sgid_dir /tmp/sticky_dir
echo "  Todo eliminado."
