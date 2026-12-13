#!/usr/bin/env bash
# Informe local de lectura. No requiere privilegios ni acceso a internet.
export LC_ALL=C
printf 'Linux Journey 2027 · %s\n' "$(date -Is)"
# Lee solo la etiqueta del sistema, sin ejecutar el contenido del archivo.
if [[ -r /etc/os-release ]]; then
    grep '^PRETTY_NAME=' /etc/os-release
else
    echo 'Distribución pendiente'
fi
if estado=$(dpkg-query -W -f='${Status} | ${Version}' bash 2>/dev/null); then
    printf 'Paquete bash · %s\n' "$estado"
else
    echo 'Paquete bash pendiente de comprobar'
fi
if catalogo=$(apt-cache policy bash 2>/dev/null) && [[ $catalogo == *Candidate:* ]]; then
    printf '%s\n' "$catalogo" | grep 'Candidate:' | head -n 1
else
    echo 'Candidata pendiente de comprobar'
fi
# Los contenedores no siempre inician systemd.
inicio=$(ps -p 1 -o comm= 2>/dev/null)
printf 'PID 1 · %s\n' "${inicio:-pendiente}"
if [[ $inicio == systemd ]] && command -v systemctl >/dev/null; then
    diario=$(systemctl is-active systemd-journald.service 2>/dev/null)
    printf 'Diario · %s\n' "${diario:-pendiente}"
else
    echo 'Diario de systemd pendiente'
fi
if espacio=$(df -h --output=avail "$HOME" 2>/dev/null); then
    printf 'Disponible en el sistema de archivos personal · %s\n' "${espacio##*$'\n'}"
else
    echo 'Espacio pendiente'
fi
# Indica si existe una ruta sin revelar la puerta de enlace.
if ruta=$(ip -4 route show default 2>/dev/null); then
    if [[ -n $ruta ]]; then
        echo 'Ruta IPv4 por defecto en tabla principal presente'
    else
        echo 'Sin ruta IPv4 por defecto visible en tabla principal'
    fi
else
    echo 'Ruta IPv4 pendiente'
fi
echo 'Completa a mano · restauración, interpretación y próximo paso.'
