#!/usr/bin/env bash
# Comprueba una sola página conocida de tu laboratorio. No sigue redirecciones.
set -u
uso() {
    echo 'Usa la dirección IPv4 privada de tu VM Aula o 127.0.0.1 para el ensayo.' >&2
    exit 2
}
[[ $# == 1 && $1 =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]] || uso
IFS=. read -r a b c d <<< "$1"
for octeto in "$a" "$b" "$c" "$d"; do
    [[ $octeto == 0 || $octeto != 0* ]] && ((octeto <= 255)) || uso
done
[[ $1 == 127.0.0.1 ]] || (( a==10 || (a==172 && b>=16 && b<=31) || (a==192 && b==168) )) || uso
command -v curl >/dev/null && command -v cmp >/dev/null || { echo 'Necesitas curl y cmp.' >&2; exit 2; }
respuesta=$(mktemp) || exit 2
trap 'rm -f -- "$respuesta"' EXIT
if ! estado=$(curl -q --noproxy '*' --silent --show-error --max-time 5 --max-filesize 65536 \
    -o "$respuesta" -w '%{http_code}' "http://$1:8787/estado.txt"); then
    echo 'No se completó la transferencia. Revisa el servidor y la conexión.' >&2
    exit 3
fi
if [[ $estado != 200 ]]; then
    echo "HTTP $estado. Revisa la ruta y el nombre de la página." >&2
    exit 4
fi
if ! printf 'turno-azul\n' | cmp -s - "$respuesta"; then
    echo 'HTTP 200, pero el contenido no corresponde al turno azul.' >&2
    exit 5
fi
echo 'HTTP 200 · turno-azul verificado.'
