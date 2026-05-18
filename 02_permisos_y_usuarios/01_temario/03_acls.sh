#!/usr/bin/env bash
# =============================================================================
# 03_acls.sh
# ACLs — Access Control Lists y permisos avanzados
# =============================================================================
# Los permisos tradicionales (rwx para owner/group/others) a veces no son
# suficientes. Las ACLs permiten permisos granulares por usuario o grupo.

# -----------------------------------------------------------------------------
# ¿CUÁNDO USAR ACLs?
# -----------------------------------------------------------------------------
# Situación: tienes un directorio de proyecto donde:
# - anghelo (owner) tiene rwx
# - grupo "devs" tiene r-x
# - maria (sin ser del grupo devs) necesita rw-
#
# Con permisos tradicionales no puedes darle permisos solo a maria.
# Con ACLs sí.

echo "=== Verificar soporte de ACLs ==="
if command -v getfacl &>/dev/null; then
    echo "  getfacl disponible ✓"
else
    echo "  Instalar: sudo pacman -S acl  o  sudo apt install acl"
fi
echo ""

# -----------------------------------------------------------------------------
# getfacl — ver ACLs
# -----------------------------------------------------------------------------
echo "=== getfacl — ver ACLs de un archivo ==="
mkdir -p /tmp/lj_acl
touch /tmp/lj_acl/proyecto.txt

echo "ACLs por defecto (sin ACL extendida):"
getfacl /tmp/lj_acl/proyecto.txt 2>/dev/null || ls -la /tmp/lj_acl/proyecto.txt
echo ""

# -----------------------------------------------------------------------------
# setfacl — establecer ACLs
# -----------------------------------------------------------------------------
echo "=== setfacl — establecer ACLs ==="
cat << 'EOF'
SINTAXIS:
  setfacl -m u:usuario:permisos archivo    → ACL para usuario específico
  setfacl -m g:grupo:permisos archivo      → ACL para grupo específico
  setfacl -m o::permisos archivo           → ACL para others
  setfacl -x u:usuario archivo             → eliminar ACL de usuario
  setfacl -b archivo                       → eliminar todas las ACLs
  setfacl -R -m u:usuario:rwx directorio/  → recursivo

PERMISOS:
  r   lectura
  w   escritura
  x   ejecución
  -   sin permiso

EJEMPLOS:
  setfacl -m u:maria:rw- archivo.txt      → maria puede leer y escribir
  setfacl -m g:devs:r-x proyecto/         → grupo devs puede leer y ejecutar
  setfacl -m u:deploy:rwx /var/www/html/  → usuario deploy tiene control total

ACLs POR DEFECTO (directorios):
  setfacl -d -m u:maria:rw directorio/
  Los archivos NUEVOS dentro heredarán estas ACLs.
EOF
echo ""

# Demo si getfacl está disponible
if command -v setfacl &>/dev/null; then
    setfacl -m u:root:rw /tmp/lj_acl/proyecto.txt 2>/dev/null
    echo "ACL después de setfacl:"
    getfacl /tmp/lj_acl/proyecto.txt
    echo ""
    echo "ls -la muestra + cuando hay ACLs extendidas:"
    ls -la /tmp/lj_acl/proyecto.txt
fi

# -----------------------------------------------------------------------------
# ATRIBUTOS EXTENDIDOS — chattr / lsattr
# -----------------------------------------------------------------------------
echo ""
echo "=== chattr / lsattr — atributos extendidos ==="
cat << 'EOF'
chattr permite atributos que van más allá de los permisos normales.

ATRIBUTOS IMPORTANTES:
  i   immutable — nadie puede modificar/eliminar/renombrar el archivo
                  (ni root, hasta que se quite el atributo)
  a   append-only — solo se puede agregar al final, no modificar/borrar
                    (ideal para logs)
  e   extent format — usa extents (normalmente ya activado)

COMANDOS:
  sudo chattr +i archivo.txt     → hacer inmutable
  sudo chattr -i archivo.txt     → quitar inmutable
  sudo chattr +a /var/log/app.log → solo append
  lsattr archivo.txt              → ver atributos

CASOS DE USO:
  sudo chattr +i /etc/resolv.conf     → evitar que se sobreescriba
  sudo chattr +a /var/log/critico.log → proteger logs de auditoría
EOF
echo ""

echo "Demo lsattr:"
lsattr /tmp/lj_acl/proyecto.txt 2>/dev/null || echo "  (lsattr no disponible)"

# Limpieza
rm -rf /tmp/lj_acl
