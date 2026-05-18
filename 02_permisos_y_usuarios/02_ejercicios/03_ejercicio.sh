#!/usr/bin/env bash
# =============================================================================
# 03_ejercicio.sh
# Ejercicio 3 — Auditoría de permisos
# =============================================================================

# INSTRUCCIONES:
# Crea un script "auditoria_permisos.sh" que analice el sistema y reporte:
#
# 1. ARCHIVOS SUID en el sistema:
#    find / -perm -4000 -type f 2>/dev/null
#    Imprime cuántos hay y lista los primeros 10.
#    Explica con un comentario por qué pueden ser un riesgo de seguridad.
#
# 2. ARCHIVOS SGID en el sistema:
#    find / -perm -2000 -type f 2>/dev/null
#    Igual — cuántos hay y lista los primeros 10.
#
# 3. ARCHIVOS WORLD-WRITABLE (cualquiera puede escribir):
#    find / -perm -o+w -not -path "/proc/*" -not -path "/sys/*" \
#           -type f 2>/dev/null
#    Lista los primeros 10. Estos son potencialmente peligrosos.
#
# 4. DIRECTORIOS SIN STICKY BIT que son world-writable:
#    (deberían tener sticky bit como /tmp)
#    find / -perm -o+w -not -perm -1000 -type d 2>/dev/null \
#           | grep -v proc | grep -v sys
#
# 5. ARCHIVOS SIN DUEÑO (orphaned files):
#    find / -nouser -o -nogroup 2>/dev/null | head -10
#
# El reporte debe:
# - Tener un header con fecha y hostname
# - Usar colores: rojo para hallazgos críticos, amarillo para warnings
# - Guardar el resultado en /tmp/auditoria_$(date +%Y%m%d).txt
# - Imprimir la ruta del archivo al final
#
# NOTA: Algunos find pueden tardar. Limita con -maxdepth 4 para el ejercicio.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
