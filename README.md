# Linux Journey 2027

![Linux Journey. Practica en una terminal Debian o Ubuntu y entrega tu primer informe de servidor.](arte/00.svg)

**[Empezar por la primera clase](clases/01.md)** · [Preparar mi VM](PREPARAR.md) · [Entrenar con archivos reales](lab/README.md) · [Proyecto final](talleres/15.md)

¿Por qué puedo ver una carpeta y aun así no puedo entrar? ¿Tengo el programa instalado o solo aparece en el catálogo? En este curso vas a responder preguntas como estas mirando las pruebas que deja tu propio servidor.

Elige **Debian** como laboratorio principal o sigue las clases en **Ubuntu**. Empieza con una cuenta normal. Si solo tienes una laptop, una máquina virtual es suficiente. [La guía de preparación](PREPARAR.md) te acompaña desde la primera sesión.

## Ruta práctica · Niveles 0 a 7

**[Abrir los dieciséis talleres](talleres/README.md)** · [Evaluaciones en español](talleres/examen.md) · [Registrar avances](talleres/progreso.md)

| Después de | Laboratorio | Segunda prueba |
|---|---|---|
| Clase 01 | [Instalar Debian](talleres/01.md) | [Comprobar qué sobrevive al reinicio](talleres/02.md) |
| Clase 05 | [Enlaces e inodos](talleres/03.md) | [Separar errores de resultados](talleres/04.md) |
| Clase 08 | [Comparar planes de APT](talleres/05.md) | [Investigar un servicio fallido](talleres/06.md) |
| Clase 10 | [Elegir la ruta más específica](talleres/07.md) | [Servir una página en la VM](talleres/08.md) |
| Clase 12 | [Servicio de usuario](talleres/09.md) | [Espacio y volumen de datos](talleres/10.md) |
| Clase 17 | [Revisión antes de actualizar](talleres/11.md) | [Restauración verificada](talleres/12.md) |
| Diagnóstico | [Página equivocada](talleres/13.md) | [Dos fallos de permisos](talleres/14.md) |
| Clase 18 | [Dos VM en red](talleres/15.md) | [Recuperación y entrega](talleres/16.md) |

Si ya descargaste la rama `main`, abre la carpeta principal y prueba `bash lab/evaluar.sh 0`. Para los siguientes niveles cambia el 0 por 1, 2, 3, 4, 5, 6 o 7.

## Cómo estudiar

1. Abre una clase y predice qué va a pasar antes de escribir.
2. Ejecuta las órdenes una por una. Si tu resultado es distinto, apunta la diferencia.
3. Resuelve el reto antes de desplegar la explicación. Vuelve otro día e intenta explicarlo sin mirar.
4. Usa una copia de [la bitácora](ENTREGA.md) para guardar tus propias pruebas.

Los gráficos SVG funcionan también como imágenes fijas. Cada lección incluye una descripción de lo que muestran.


### Primeros pasos

- [01 · ¿En qué máquina estoy?](clases/01.md) — La terminal responde por el sistema donde ejecutas la orden.
- [02 · Aprende a volver a casa](clases/02.md) — Cada barra separa un tramo de la dirección.
- [03 · Un cuaderno y dos copias](clases/03.md) — Copiar crea otro archivo. Renombrar cambia cómo lo encuentras.
- [04 · Encuentra una pista](clases/04.md) — Un filtro deja pasar las líneas que cumplen tu condición.

### Administrar una máquina

- [05 · ¿Quién puede entrar?](clases/05.md) — En una carpeta, la x permite atravesar la puerta.

**[Parada práctica · Cuatro pruebas con corrección automática](lab/README.md)**
- [06 · ¿Está instalado o disponible?](clases/06.md) — Una versión candidata es una propuesta. Comprueba la instalada.
- [07 · El programa que está vivo](clases/07.md) — Un programa guardado puede dar vida a varios procesos.
- [08 · ¿Arrancó el servicio?](clases/08.md) — Consulta qué ocurre ahora y después busca la historia.

### Observar el sistema

- [09 · El viaje de un mensaje](clases/09.md) — Para salir de tu red necesitas saber por dónde enviar el mensaje.
- [10 · Nombres, direcciones y puertos](clases/10.md) — Resolver un nombre y atender una conexión son tareas distintas.
- [11 · ¿Dónde quedó el espacio?](clases/11.md) — La capacidad del disco y el tamaño de tu carpeta miden cosas distintas.
- [12 · Reconstruye el turno](clases/12.md) — Ordena la evidencia antes de decidir qué ocurrió.

### Cuidar el acceso y los datos

- [13 · El permiso que faltaba](clases/13.md) — Para llegar al archivo importa cada carpeta de la ruta.
- [14 · Una visita por SSH](clases/14.md) — Primero identifica la máquina y después demuestra quién eres.
- [15 · La puerta del laboratorio](clases/15.md) — Para decidir quién debe entrar, define primero qué necesitas.
- [16 · Una tarea para mañana](clases/16.md) — Un horario indica intención. El registro confirma la ejecución.
- [17 · Recupera tu cuaderno](clases/17.md) — La prueba de una copia es recuperar y comparar los datos.

### Proyecto de cierre

[Resolver incidencias](talleres/13.md) · [Conectar dos VM](talleres/15.md) · [Acta de entrega](PROYECTO.md)

Puedes ensayar el servicio en una sola máquina. Para completar la prueba de red necesitas dos VM en una red aislada.

- [18 · Entrega el servidor](clases/18.md) — Otra persona debe poder repetir tus comprobaciones.

## Para enseñar o repasar

- [Guía de evaluación con preguntas de seguimiento](CLAVES.md)
- [Manuales y documentación para profundizar](FUENTES.md)

**Edición 2027** · Material educativo en español de [AngheloBR](https://github.com/AngheloBR). La edición identifica el curso. Las salidas, nombres y versiones de ejemplo pueden cambiar según la instalación.

[Licencia MIT](LICENSE)
