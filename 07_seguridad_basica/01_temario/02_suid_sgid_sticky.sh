#!/usr/bin/env bash
# =============================================================================
# 02_suid_sgid_sticky.sh
# SUID, SGID, Sticky bit — permisos especiales y riesgos de seguridad
# =============================================================================

# -----------------------------------------------------------------------------
# SUID — Set User ID
# -----------------------------------------------------------------------------
echo "=== SUID ==="
cat << 'EOF'
El bit SUID hace que un ejecutable corra con los permisos del DUEÑO
del archivo, no del usuario que lo ejecuta.

Ejemplo:
  -rwsr-xr-x  root  /usr/bin/passwd
   ^
   La 's' en lugar de 'x' del owner = SUID activado

Cuando anghelo ejecuta passwd, corre como root porque passwd
necesita escribir en /etc/shadow (que solo root puede escribir).

BUSCAR ARCHIVOS SUID:
  find / -perm -4000 -type f 2>/dev/null

RIESGO DE SEGURIDAD:
  Un binario SUID root vulnerable puede ser explotado para escalar
  privilegios. Por ejemplo, si un binario SUID root tiene un bug
  de buffer overflow, un atacante puede obtener shell como root.

BINARIOS SUID LEGÍTIMOS COMUNES:
  /usr/bin/passwd  → cambiar contraseñas
  /usr/bin/sudo    → ejecutar como root
  /usr/bin/su      → cambiar usuario
  /usr/bin/ping    → enviar ICMP (necesita raw sockets)
  /usr/bin/mount   → montar sistemas de archivos

AGREGAR/QUITAR SUID:
  chmod u+s archivo    → agregar SUID
  chmod u-s archivo    → quitar SUID
  chmod 4755 archivo   → rwsr-xr-x
EOF
echo ""

echo "--- Archivos SUID en el sistema ---"
find /usr/bin /usr/sbin /bin /sbin -perm -4000 -type f 2>/dev/null | \
    while read -r f; do
        ls -la "$f"
    done
echo ""

# -----------------------------------------------------------------------------
# SGID — Set Group ID
# -----------------------------------------------------------------------------
echo "=== SGID ==="
cat << 'EOF'
En archivos: ejecuta con los permisos del GRUPO del archivo.
En directorios: los archivos nuevos heredan el grupo del directorio.

Ejemplo en directorio:
  drwxrws---  devs  /srv/proyecto/
       ^
       La 's' en group = SGID en directorio

Cualquier archivo creado en /srv/proyecto/ pertenecerá al grupo "devs",
sin importar qué usuario lo creó. Útil para trabajo colaborativo.

BUSCAR SGID:
  find / -perm -2000 -type f 2>/dev/null   → archivos SGID
  find / -perm -2000 -type d 2>/dev/null   → directorios SGID
EOF
echo ""

echo "--- Demo de SGID en directorio ---"
mkdir -p /tmp/sgid_demo
chmod g+s /tmp/sgid_demo
ls -la /tmp/ | grep sgid_demo
echo "  La 's' en group indica SGID activo"
rm -rf /tmp/sgid_demo
echo ""

# -----------------------------------------------------------------------------
# STICKY BIT
# -----------------------------------------------------------------------------
echo "=== Sticky Bit ==="
cat << 'EOF'
En directorios world-writable: solo el dueño de un archivo puede
eliminarlo, aunque otros tengan permiso de escritura en el directorio.

Ejemplo: /tmp
  drwxrwxrwt  root  /tmp
           ^
           La 't' en others = sticky bit activo

Sin sticky bit: cualquiera podría borrar archivos de otros en /tmp.
Con sticky bit: solo el dueño puede borrar sus propios archivos.

BUSCAR DIRECTORIOS CON STICKY BIT:
  find / -perm -1000 -type d 2>/dev/null

AGREGAR STICKY BIT:
  chmod +t directorio
  chmod 1777 directorio   → rwxrwxrwt (como /tmp)
EOF
echo ""

echo "--- Verificar /tmp ---"
ls -ld /tmp
echo ""

echo "--- Directorios con sticky bit ---"
find /tmp /var/tmp -perm -1000 -type d 2>/dev/null | head -5
