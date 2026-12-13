#!/usr/bin/env bash
# Solo lee los datos del taller 12. No extrae archivos ni interpreta el manifiesto.
set -eu
if [[ $# != 1 || -z $1 ]]; then
    echo 'Uso: bash comprobar-copia.sh RUTA_DEL_TALLER' >&2
    exit 2
fi
cd -- "$1" || exit 2
for f in sitio/index.html recuperado/index.html jueves.sha256; do
    if [[ ! -f $f || -L $f ]]; then
        printf 'Falta un archivo normal: %s\n' "$f" >&2
        exit 2
    fi
done
if ! cmp -s sitio/index.html <(printf 'viernes\n'); then
    echo 'Revisa el sitio actual. Debía conservar el viernes.' >&2
    exit 1
fi
huella=$(printf 'jueves\n' | sha256sum)
if ! cmp -s jueves.sha256 <(printf '%s  index.html\n' "${huella%% *}"); then
    echo 'La referencia no corresponde al ejercicio del jueves.' >&2
    exit 1
fi
if ! (cd recuperado && sha256sum index.html) | cmp -s - jueves.sha256; then
    echo 'Contenido alterado o versión equivocada. Recupera el jueves en otra carpeta.' >&2
    exit 1
fi
echo 'Correcto. Recuperaste el jueves y conservaste el viernes.'
