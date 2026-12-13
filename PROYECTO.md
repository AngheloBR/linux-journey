# Entrega final · El tablón de Aula

[Mapa del curso](README.md) · [Montaje](talleres/15.md) · [Recuperación](talleres/16.md)

Tu objetivo es que otra persona pueda levantar un servicio, reconocer una publicación errónea y recuperar la versión correcta. Copia esta hoja en tus notas. Usa alias al compartir las evidencias.

## Mi diseño

- Modalidad utilizada y distribución de cada equipo…
- Función de Aula y de Lector…
- Cómo identifiqué la interfaz y comprobé la ruta…
- Directorio publicado, ubicación de la reserva y motivo de la separación…
- Dependencias necesarias antes de aislar la red…
- Pasos para reconstruir el laboratorio con direcciones nuevas…

## Mi registro de pruebas

Anota el código del script inmediatamente después de cada ejecución con `echo "$?"`. Distingue ese código del estado HTTP que imprime el programa.

| Momento | Hora | Estado HTTP o fallo de transporte | Código del script | Evidencia en Aula | Decisión |
|---|---|---|---|---|---|
| Antes del cambio | | | | | |
| Publicación incorrecta | | | | | |
| Versión restaurada | | | | | |
| Parada voluntaria | | | | | |

## Mi revisión

- ¿Cuánto duró la incidencia y cómo calculé el tiempo?
- ¿Qué habría pasado si la reserva hubiera estado dentro del directorio publicado?
- ¿Dónde guardaría una copia que sobreviviera a la pérdida de la VM?
- ¿Qué tendría que cambiar antes de usar esto fuera de un aula?

## Criterios de cierre

Marca solo lo observado. Un ensayo local deja pendiente la prueba entre dos VM.

- [ ] Dos máquinas independientes se comunicaron en la red aislada.
- [ ] Pude demostrar que la respuesta correspondía a mi servicio.
- [ ] Detecté el contenido incorrecto incluso con HTTP 200.
- [ ] Recuperé el contenido correcto sin perder la versión fallida.
- [ ] Confirmé la recuperación desde Lector y después la parada.
- [ ] Repetí el montaje a partir de mis notas y registré las diferencias.

[Evaluación del nivel 7](talleres/examen.md#nivel-7) · [Volver a mi hoja de trabajo](talleres/progreso.md)
