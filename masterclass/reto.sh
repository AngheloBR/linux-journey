#!/usr/bin/env bash
# Práctica local. Las respuestas se comparan como texto.
score=0
total=0
pregunta() {
    local respuesta intento=1
    ((total+=1))
    printf '\n%d · %s\n  a) %s\n  b) %s\n' "$total" "$1" "$2" "$3"
    while true; do
        printf 'Tu elección [a/b, q para salir] > '
        IFS= read -r respuesta || exit 0
        case ${respuesta,,} in
            q) exit 0 ;;
            a|b)
                if [[ ${respuesta,,} == "$4" ]]; then
                    if ((intento == 1)); then ((score+=1)); fi
                    printf '¡Bien! %s\n' "$6"
                    break
                fi
                intento=2
                printf 'Pista · %s\n' "$5"
                ;;
            *) printf 'Elige a o b.\n' ;;
        esac
    done
}
pregunta 'Estás en /home/ana. ¿Cómo llegas a /etc?' 'cd etc' 'cd /etc' b '¿Qué símbolo marca la raíz?' 'La barra inicial fija el punto de partida.'
pregunta '¿Qué dato identifica Debian dentro de una VM?' 'ID=debian en /etc/os-release' 'El color del escritorio' a 'Dos sistemas pueden tener el mismo tema.' 'Lee el archivo dentro de la VM.'
pregunta 'Installed: 2 y Candidate: 3. ¿Qué versión figura instalada?' 2 3 a 'La candidata todavía es una propuesta.' 'La versión 2 sigue instalada.'
pregunta '¿Cómo ensayas una instalación?' 'apt update' 'apt-get -s install tree' b 'Busca la opción de simulación.' 'La opción -s pide un plan sin aplicarlo.'
pregunta '¿Qué demuestra que dpkg registra Bash como instalado?' 'Una candidata disponible' 'El estado install ok installed' b 'Piensa en la mochila.' 'El catálogo puede incluir programas que aún no tienes.'
printf "\nAciertos al primer intento: %d/%d. Has resuelto las %d preguntas.\\n" "$score" "$total" "$total"
