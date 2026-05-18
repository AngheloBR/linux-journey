#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — SUID y permisos especiales
# =============================================================================

# INSTRUCCIONES:
# Practica con permisos especiales de forma segura en /tmp:
#
# 1. Crea /tmp/suid_lab/ y dentro:
#    - un archivo "normal.sh" con #!/usr/bin/env bash y echo "soy normal"
#    - un archivo "suid.sh" con #!/usr/bin/env bash y echo "soy SUID"
#    - un archivo "sgid.sh" con #!/usr/bin/env bash y echo "soy SGID"
#
# 2. Asigna permisos:
#    - normal.sh → 755
#    - suid.sh   → SUID + 755 (chmod 4755 o chmod u+s)
#    - sgid.sh   → SGID + 755 (chmod 2755 o chmod g+s)
#
# 3. Verifica con ls -la que los bits están activos (s en lugar de x)
#
# 4. Muestra los permisos en octal con stat:
#    stat -c "%a %n" /tmp/suid_lab/*
#
# 5. Crea un directorio /tmp/sgid_dir/ con SGID activo
#    Crea un archivo dentro y verifica que hereda el grupo del directorio.
#
# 6. Crea /tmp/sticky_dir/ con sticky bit
#    chmod 1777 /tmp/sticky_dir/
#    Verifica con ls -ld que tiene la 't'
#
# 7. Busca en /tmp todos los archivos con SUID activo:
#    find /tmp -perm -4000 2>/dev/null
#
# 8. Limpia todo: rm -rf /tmp/suid_lab /tmp/sgid_dir /tmp/sticky_dir
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
