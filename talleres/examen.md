# Evaluación sin terminal

[Volver al mapa de niveles](README.md)

Elige una opción antes de abrir cada solución. Apunta tus aciertos y explica las demás opciones con tus palabras.

## Nivel 0

### Tras reiniciar ves otra vez el selector de idioma del instalador. ¿Qué revisas primero?

- a) La prioridad de arranque y la ISO
- b) La versión de Bash
- c) El nombre de usuario

<details><summary>Ver explicación</summary>

**a)** Comprueba si la VM arrancó desde el lector virtual. Reinstalar podría sobrescribir el sistema ya instalado.

</details>

### El instalador ofrece dos discos y esperabas uno. ¿Cómo sigues?

- a) Elijo el más grande
- b) Elijo el primero
- c) Retrocedo y reviso la configuración de la VM

<details><summary>Ver explicación</summary>

**c)** Antes de escribir necesitas identificar el destino sin dudas.

</details>

### Tras abrir otra terminal falta la variable carpeta. ¿Qué demuestra eso?

- a) El disco fue borrado
- b) Esta sesión no tiene ese valor
- c) Falló la descarga

<details><summary>Ver explicación</summary>

**b)** La dirección guardada en una variable puede desaparecer aunque el archivo siga en su sitio.

</details>

## Nivel 1

### Dos nombres tienen el mismo inodo en el mismo directorio. Modificas uno escribiendo al final. ¿Qué verá el otro?

- a) El texto anterior
- b) También la línea nueva
- c) Un error de DNS

<details><summary>Ver explicación</summary>

**b)** Ambos nombres hacen referencia al mismo archivo. Añadir al final conserva el inodo.

</details>

### Renombras el destino de un enlace simbólico y el enlace deja de abrir. ¿Qué muestra readlink?

- a) El texto del archivo
- b) La nueva dirección por arte de magia
- c) La ruta guardada en el enlace

<details><summary>Ver explicación</summary>

**c)** El enlace conserva la ruta original hasta que lo cambies.

</details>

### GNU grep devuelve 2 mientras imprime varias coincidencias. ¿Entregas el resultado como completo?

- a) No, reviso los errores y los archivos leídos
- b) Sí, porque hay coincidencias
- c) Sí, porque 2 cuenta resultados

<details><summary>Ver explicación</summary>

**a)** Puede haber leído solo una parte de los archivos. Separa los diagnósticos con `2>` y comprueba el estado.

</details>

## Nivel 2

### APT enumera seis dependencias y la simulación no propone instalar ninguna. ¿Qué comprobarías?

- a) Si falta DNS
- b) Si ya están satisfechas
- c) Si debo quitar las seis

<details><summary>Ver explicación</summary>

**b)** Una relación de dependencia puede estar satisfecha por paquetes ya instalados.

</details>

### En un plan simulado aparece Remv editor. ¿Qué significa?

- a) Se propone retirar editor
- b) Ya se eliminó editor
- c) Solo cambia una etiqueta

<details><summary>Ver explicación</summary>

**a)** El plan todavía no se aplicó. Investiga quién necesita ese paquete antes de actuar.

</details>

### Una tarea breve terminó con estado 0 y no sigue activa. ¿Qué concluyes?

- a) El sistema se apagó
- b) Siempre hay que reiniciarla
- c) Es compatible con una tarea que ya terminó bien

<details><summary>Ver explicación</summary>

**c)** Contrasta el código de salida con el propósito de la tarea y revisa el resultado que debía producir.

</details>

## Nivel 3

### Coinciden rutas /0, /16 y /24 en una tabla normal. ¿Qué prefijo tiene prioridad?

- a) /0
- b) /16
- c) /24

<details><summary>Ver explicación</summary>

**c)** El prefijo más largo describe el destino con más precisión en este caso.

</details>

### Una VM responde con HTTP 404. ¿Qué has demostrado?

- a) Un servidor HTTP contestó a la petición
- b) El proceso estaba apagado
- c) El navegador perdió la red

<details><summary>Ver explicación</summary>

**a)** Revisa la ruta solicitada y el contenido servido antes de investigar conectividad.

</details>

### La página solo escucha en 127.0.0.1 de la VM. ¿Dónde la pruebas sin modificar la red?

- a) En el móvil
- b) Dentro de esa VM
- c) En cualquier otra VM

<details><summary>Ver explicación</summary>

**b)** Cada máquina tiene su propio retorno local.

</details>
