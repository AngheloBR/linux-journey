#!/usr/bin/env bash
# La carpeta es nueva y privada. No se borra contenido del alumno.
set -eu
umask 077
dir=$(mktemp -d) || exit 1
cd "$dir"
printf 'agua\n' > nota.txt
printf '%s\n' '09:00 OK' '09:02 ERROR disco' '09:05 OK' > eventos.txt
printf 'En otra terminal entra con esta orden\ncd %q\n' "$dir"
reto(){
    local instruccion=$1 pista=$2 respuesta
    shift 2
    printf '\n%s\n' "$instruccion"
    while true; do
        printf 'Enter para comprobar · p para pista · q para salir > '
        IFS= read -r respuesta || exit 0
        case $respuesta in
            q) exit 0 ;;
            p) printf '%s\n' "$pista"; continue ;;
        esac
        if "$@" 2>/dev/null; then
            echo '✓ Objetivo comprobado.'
            return
        fi
        echo 'Todavía falta algo. Revisa el nombre y el contenido. Pide una pista con p.'
    done
}
copia(){
    [[ -f turno.txt && ! -L turno.txt && ! nota.txt -ef turno.txt ]] &&
        cmp -s nota.txt turno.txt && cmp -s nota.txt <(printf 'agua\n')
}
lineas(){
    cmp -s turno.txt <(printf 'agua\npan\n') && cmp -s nota.txt <(printf 'agua\n')
}
permiso(){
    [[ -f turno.txt && ! -L turno.txt && $(stat -c %a turno.txt) == 400 ]] && lineas
}
filtro(){
    cmp -s fallo.txt <(printf '09:02 ERROR disco\n')
}
reto '1/4 · Crea una copia independiente de nota.txt llamada turno.txt.' 'cp nota.txt turno.txt' copia
reto '2/4 · Añade una línea con pan al final de turno.txt. Conserva el agua.' 'echo pan >> turno.txt' lineas
reto '3/4 · Guarda solo la línea ERROR de eventos.txt en fallo.txt.' 'grep ERROR eventos.txt > fallo.txt' filtro
reto '4/4 · Deja turno.txt en solo lectura para su dueño, sin otros permisos.' 'chmod 400 turno.txt' permiso
printf '\n4/4 · Completaste el laboratorio. Tus archivos temporales siguen en %s\n' "$dir"
