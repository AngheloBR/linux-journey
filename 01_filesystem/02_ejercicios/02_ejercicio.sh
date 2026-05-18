#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — find avanzado
# =============================================================================

# INSTRUCCIONES:
# Usa find para responder cada pregunta. Imprime el comando y su salida.
#
# 1. Encuentra todos los archivos .log en /var/log
#    que fueron modificados en los últimos 7 días
#
# 2. Encuentra todos los archivos en /etc
#    que sean legibles por todos (otros) — pista: -perm -o=r
#
# 3. Encuentra directorios vacíos en /tmp
#    pista: -empty -type d
#
# 4. Encuentra archivos en /usr/bin que pesen más de 5MB
#
# 5. Encuentra todos los symlinks en /usr/bin
#    pista: -type l
#
# 6. Crea este árbol en /tmp/find_test:
#    /tmp/find_test/
#    ├── a/archivo1.txt
#    ├── a/archivo2.log
#    ├── b/script.sh
#    ├── b/datos.csv
#    └── c/notas.txt
#
#    Luego usa find con -exec para:
#    a) Listar todos los archivos con sus permisos (find ... -exec ls -l {} \;)
#    b) Cambiar permisos de todos los .sh a 755
#       (find ... -name "*.sh" -exec chmod 755 {} \;)
#
# 7. Al final elimina /tmp/find_test
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
