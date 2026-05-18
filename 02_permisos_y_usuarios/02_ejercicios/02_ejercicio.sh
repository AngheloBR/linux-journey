#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — Usuarios, grupos e información del sistema
# =============================================================================

# INSTRUCCIONES:
# Responde cada pregunta ejecutando el comando correspondiente:
#
# 1. ¿Cuántos usuarios tienen shell válida en este sistema?
#    (pista: grep que excluya /nologin y /false en /etc/passwd)
#
# 2. ¿Cuántos grupos existen en el sistema?
#    (pista: wc -l sobre /etc/group)
#
# 3. Muestra todos los grupos a los que perteneces con sus GIDs
#    (pista: id)
#
# 4. ¿Qué usuarios tienen UID entre 1000 y 1999?
#    (son los usuarios humanos en la mayoría de distros)
#    Muestra: usuario:UID:home:shell
#    pista: awk -F: '$3 >= 1000 && $3 < 2000' /etc/passwd
#
# 5. ¿Cuándo fue el último login de tu usuario?
#    (pista: last -n 5 $(whoami))
#
# 6. ¿Quién más está conectado al sistema ahora mismo?
#    (pista: who o w)
#
# 7. ¿Qué puede hacer tu usuario con sudo?
#    (pista: sudo -l)
#
# 8. Muestra las 3 últimas líneas de /etc/passwd y /etc/group
#    usando tail, con una cabecera que indique cuál es cuál.
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
