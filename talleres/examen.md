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

## Nivel 4

### El servicio está habilitado pero lo acabas de detener. ¿Qué esperas ahora?

- a) Puede seguir habilitado e inactivo
- b) Se borró su archivo
- c) Responderá siempre con 200

<details><summary>Ver explicación</summary>

**a)** Habilitar prepara un inicio futuro. El estado actual y la respuesta HTTP se comprueban por separado.

</details>

### La web responde con 200 pero enseña la versión antigua. ¿Qué compruebas primero?

- a) El tamaño de la memoria swap
- b) La carpeta servida y el contenido de index.html
- c) La contraseña del usuario

<details><summary>Ver explicación</summary>

**b)** Una respuesta HTTP correcta puede entregar datos distintos de los previstos.

</details>

### Quedan gigabytes libres y df -i indica 100 % de uso en ese montaje. ¿Qué investigas?

- a) El color de la terminal
- b) El estado de DNS
- c) La cantidad de archivos pequeños y los inodos

<details><summary>Ver explicación</summary>

**c)** En un sistema con inodos limitados pueden agotarse antes que los bloques de datos.

</details>

## Nivel 5

### La carpeta es 700 y la nota 640. ¿Puede otra cuenta ordinaria del grupo atravesar esa carpeta sin permisos adicionales?

- a) Sí, porque el archivo tiene lectura de grupo
- b) No, le falta acceso de recorrido al directorio
- c) Sí, si conoce el nombre

<details><summary>Ver explicación</summary>

**b)** El acceso por una ruta requiere poder atravesar cada directorio.

</details>

### La simulación de APT no propone cambios y desconoces la antigüedad del catálogo. ¿Qué registras?

- a) Todo está actualizado con certeza
- b) El sistema se actualizó solo
- c) El plan local está vacío y queda revisar la vigencia del catálogo

<details><summary>Ver explicación</summary>

**c)** La simulación usa información local y no aplica actualizaciones.

</details>

### Recuperaste un archivo de ayer mientras el sitio actual sigue en uso. ¿Qué haces antes de reemplazarlo?

- a) Verifico la copia aparte y conservo la versión actual
- b) Sobrescribo el sitio inmediatamente
- c) Cambio la referencia para que coincida

<details><summary>Ver explicación</summary>

**a)** Conserva la posibilidad de volver atrás y verifica tanto la integridad como la versión solicitada.

</details>

## Nivel 6

### El servidor devuelve HTTP 200 con la frase de ayer. ¿Qué comprobarías primero?

- a) La memoria swap
- b) El directorio servido y el archivo solicitado
- c) La contraseña de la cuenta

<details><summary>Ver explicación</summary>

**b)** Una respuesta válida puede proceder de otra versión. Contrasta la ruta con el archivo esperado.

</details>

### Ya lees la entrada de una copia pero la carpeta de destino pertenece a tu cuenta y tiene modo 500. ¿Qué falta para crear el informe?

- a) Escritura para el dueño del directorio
- b) Lectura para todo el mundo
- c) Permiso de ejecución en la nota

<details><summary>Ver explicación</summary>

**a)** 500 da lectura y recorrido. En el caso del taller, 700 añade escritura al dueño.

</details>

### El primer error de una tarea cambió al corregir la entrada. ¿Cuándo cerrarías la incidencia?

- a) En cuanto desaparezca el primer mensaje
- b) Cuando se pueda abrir la terminal
- c) Después de repetir la tarea y verificar el resultado

<details><summary>Ver explicación</summary>

**c)** Una tarea puede fallar por más de una causa. Comprueba su efecto final.

</details>

## Nivel 7

### Desde Lector, ¿cómo pides la página de Aula en dos VM separadas?

- a) Con el retorno local de Lector
- b) Con el nombre del archivo en la laptop
- c) Con la dirección de laboratorio de Aula y el puerto de la prueba

<details><summary>Ver explicación</summary>

**c)** El retorno local de Lector solo alcanza a Lector. Confirma también la petición en el registro de Aula.

</details>

### ¿Qué evidencia confirma mejor la recuperación después del cambio?

- a) Lector recibe el mensaje esperado desde Aula
- b) La reserva existe
- c) El servidor tiene un proceso en ejecución

<details><summary>Ver explicación</summary>

**a)** Comprobar desde el cliente pone a prueba el trayecto y el contenido.

</details>

### La reserva está fuera del directorio publicado pero en el mismo disco. ¿Qué falta cubrir?

- a) El nombre del servidor
- b) La pérdida de la máquina completa
- c) La longitud del mensaje

<details><summary>Ver explicación</summary>

**b)** Para esa pérdida necesitas una copia independiente y una prueba de recuperación.

</details>
