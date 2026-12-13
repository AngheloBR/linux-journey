#!/usr/bin/env bash
# Evaluación local. No ejecuta la entrada del alumno ni guarda respuestas.
set -eu
if [[ $# != 1 || ! ${1:-} =~ ^[0-7]$ ]]; then
    echo 'Uso desde la raíz del curso: bash lab/evaluar.sh NIVEL (0, 1, 2, 3, 4, 5, 6 o 7)'
    exit 2
fi
nivel=$1
puntos=0
n=0
pregunta() {
    local letra
    n=$((n+1))
    printf '\n%d/3 · %s\n a) %s\n b) %s\n c) %s\n' "$n" "$1" "$2" "$3" "$4"
    while true; do
        printf 'Elige a, b, c o q para salir > '
        if ! IFS= read -r letra; then echo 'Prueba interrumpida.'; exit 1; fi
        letra=${letra,,}
        case $letra in
            q) echo 'Prueba cancelada.'; exit 0 ;;
            a|b|c) break ;;
            *) echo 'Prueba con una sola letra.' ;;
        esac
    done
    if [[ $letra == "$5" ]]; then
        puntos=$((puntos+1))
        echo '¡Correcto!'
    else
        printf 'Respuesta correcta: %s.\n' "$5"
    fi
    printf '%s\n' "$6"
}
case $nivel in
    0)
        pregunta 'Tras reiniciar ves otra vez el selector de idioma del instalador. ¿Qué revisas primero?' 'La prioridad de arranque y la ISO' 'La versión de Bash' 'El nombre de usuario' a 'Comprueba si la VM arrancó desde el lector virtual. Reinstalar podría sobrescribir el sistema ya instalado.'
        pregunta 'El instalador ofrece dos discos y esperabas uno. ¿Cómo sigues?' 'Elijo el más grande' 'Elijo el primero' 'Retrocedo y reviso la configuración de la VM' c 'Antes de escribir necesitas identificar el destino sin dudas.'
        pregunta 'Tras abrir otra terminal falta la variable carpeta. ¿Qué demuestra eso?' 'El disco fue borrado' 'Esta sesión no tiene ese valor' 'Falló la descarga' b 'La dirección guardada en una variable puede desaparecer aunque el archivo siga en su sitio.'
        ;;
    1)
        pregunta 'Dos nombres tienen el mismo inodo en el mismo directorio. Modificas uno escribiendo al final. ¿Qué verá el otro?' 'El texto anterior' 'También la línea nueva' 'Un error de DNS' b 'Ambos nombres hacen referencia al mismo archivo. Añadir al final conserva el inodo.'
        pregunta 'Renombras el destino de un enlace simbólico y el enlace deja de abrir. ¿Qué muestra readlink?' 'El texto del archivo' 'La nueva dirección por arte de magia' 'La ruta guardada en el enlace' c 'El enlace conserva la ruta original hasta que lo cambies.'
        pregunta 'GNU grep devuelve 2 mientras imprime varias coincidencias. ¿Entregas el resultado como completo?' 'No, reviso los errores y los archivos leídos' 'Sí, porque hay coincidencias' 'Sí, porque 2 cuenta resultados' a 'Puede haber leído solo una parte de los archivos. Separa los diagnósticos con 2> y comprueba el estado.'
        ;;
    2)
        pregunta 'APT enumera seis dependencias y la simulación no propone instalar ninguna. ¿Qué comprobarías?' 'Si falta DNS' 'Si ya están satisfechas' 'Si debo quitar las seis' b 'Una relación de dependencia puede estar satisfecha por paquetes ya instalados.'
        pregunta 'En un plan simulado aparece Remv editor. ¿Qué significa?' 'Se propone retirar editor' 'Ya se eliminó editor' 'Solo cambia una etiqueta' a 'El plan todavía no se aplicó. Investiga quién necesita ese paquete antes de actuar.'
        pregunta 'Una tarea breve terminó con estado 0 y no sigue activa. ¿Qué concluyes?' 'El sistema se apagó' 'Siempre hay que reiniciarla' 'Es compatible con una tarea que ya terminó bien' c 'Contrasta el código de salida con el propósito de la tarea y revisa el resultado que debía producir.'
        ;;
    3)
        pregunta 'Coinciden rutas /0, /16 y /24 en una tabla normal. ¿Qué prefijo tiene prioridad?' /0 /16 /24 c 'El prefijo más largo describe el destino con más precisión en este caso.'
        pregunta 'Una VM responde con HTTP 404. ¿Qué has demostrado?' 'Un servidor HTTP contestó a la petición' 'El proceso estaba apagado' 'El navegador perdió la red' a 'Revisa la ruta solicitada y el contenido servido antes de investigar conectividad.'
        pregunta 'La página solo escucha en 127.0.0.1 de la VM. ¿Dónde la pruebas sin modificar la red?' 'En el móvil' 'Dentro de esa VM' 'En cualquier otra VM' b 'Cada máquina tiene su propio retorno local.'
        ;;
    4)
        pregunta 'El servicio está habilitado pero lo acabas de detener. ¿Qué esperas ahora?' 'Puede seguir habilitado e inactivo' 'Se borró su archivo' 'Responderá siempre con 200' a 'Habilitar prepara un inicio futuro. El estado actual y la respuesta HTTP se comprueban por separado.'
        pregunta 'La web responde con 200 pero enseña la versión antigua. ¿Qué compruebas primero?' 'El tamaño de la memoria swap' 'La carpeta servida y el contenido de index.html' 'La contraseña del usuario' b 'Una respuesta HTTP correcta puede entregar datos distintos de los previstos.'
        pregunta 'Quedan gigabytes libres y df -i indica 100 % de uso en ese montaje. ¿Qué investigas?' 'El color de la terminal' 'El estado de DNS' 'La cantidad de archivos pequeños y los inodos' c 'En un sistema con inodos limitados pueden agotarse antes que los bloques de datos.'
        ;;
    5)
        pregunta 'La carpeta es 700 y la nota 640. ¿Puede otra cuenta ordinaria del grupo atravesar esa carpeta sin permisos adicionales?' 'Sí, porque el archivo tiene lectura de grupo' 'No, le falta acceso de recorrido al directorio' 'Sí, si conoce el nombre' b 'El acceso por una ruta requiere poder atravesar cada directorio.'
        pregunta 'La simulación de APT no propone cambios y desconoces la antigüedad del catálogo. ¿Qué registras?' 'Todo está actualizado con certeza' 'El sistema se actualizó solo' 'El plan local está vacío y queda revisar la vigencia del catálogo' c 'La simulación usa información local y no aplica actualizaciones.'
        pregunta 'Recuperaste un archivo de ayer mientras el sitio actual sigue en uso. ¿Qué haces antes de reemplazarlo?' 'Verifico la copia aparte y conservo la versión actual' 'Sobrescribo el sitio inmediatamente' 'Cambio la referencia para que coincida' a 'Conserva la posibilidad de volver atrás y verifica tanto la integridad como la versión solicitada.'
        ;;
    6)
        pregunta 'El servidor devuelve HTTP 200 con la frase de ayer. ¿Qué comprobarías primero?' 'La memoria swap' 'El directorio servido y el archivo solicitado' 'La contraseña de la cuenta' b 'Una respuesta válida puede proceder de otra versión. Contrasta la ruta con el archivo esperado.'
        pregunta 'Ya lees la entrada de una copia pero la carpeta de destino pertenece a tu cuenta y tiene modo 500. ¿Qué falta para crear el informe?' 'Escritura para el dueño del directorio' 'Lectura para todo el mundo' 'Permiso de ejecución en la nota' a '500 da lectura y recorrido. En el caso del taller, 700 añade escritura al dueño.'
        pregunta 'El primer error de una tarea cambió al corregir la entrada. ¿Cuándo cerrarías la incidencia?' 'En cuanto desaparezca el primer mensaje' 'Cuando se pueda abrir la terminal' 'Después de repetir la tarea y verificar el resultado' c 'Una tarea puede fallar por más de una causa. Comprueba su efecto final.'
        ;;
    7)
        pregunta 'Desde Lector, ¿cómo pides la página de Aula en dos VM separadas?' 'Con el retorno local de Lector' 'Con el nombre del archivo en la laptop' 'Con la dirección de laboratorio de Aula y el puerto de la prueba' c 'El retorno local de Lector solo alcanza a Lector. Confirma también la petición en el registro de Aula.'
        pregunta '¿Qué evidencia confirma mejor la recuperación después del cambio?' 'Lector recibe el mensaje esperado desde Aula' 'La reserva existe' 'El servidor tiene un proceso en ejecución' a 'Comprobar desde el cliente pone a prueba el trayecto y el contenido.'
        pregunta 'La reserva está fuera del directorio publicado pero en el mismo disco. ¿Qué falta cubrir?' 'El nombre del servidor' 'La pérdida de la máquina completa' 'La longitud del mensaje' b 'Para esa pérdida necesitas una copia independiente y una prueba de recuperación.'
        ;;
esac
printf '\nNivel %s · %d/3\n' "$nivel" "$puntos"
if (( puntos == 3 )); then
    echo 'Teoría completada. Comprueba también las dos entregas en tu VM.'
else
    printf 'Repasa los talleres %02d y %02d antes del siguiente intento.\n' "$((2*nivel+1))" "$((2*nivel+2))"
fi
