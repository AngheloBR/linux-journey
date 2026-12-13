# Taller · El cuaderno perdido

[Volver al mapa](../README.md) · [Preparar la descarga](../PREPARAR.md)

Después de la clase 05 puedes practicar con archivos reales. Se necesitan dos terminales de la misma máquina. En un escritorio puedes abrir dos pestañas. Si usas una consola de texto, entra en otra consola virtual desde el menú de tu gestor de VM o abre una segunda sesión en esa VM.

1. En la primera, desde la carpeta del curso, ejecuta `bash lab/practica.sh`.
2. Copia la orden `cd` que imprime en la segunda terminal. Revisa dónde estás con `pwd` y qué archivos tienes con `ls`.
3. Resuelve el primer reto en la segunda. Regresa a la primera y pulsa Enter. La comprobación lee los archivos que acabas de modificar.
4. Si te atascas, escribe `p` en la primera para ver una pista. Puedes volver a intentarlo o salir con `q`.

La práctica usa una carpeta temporal nueva con notas inventadas. Si cierras el taller, los archivos permanecen allí hasta que tu sistema los limpie. No guardes documentos importantes en esa ruta. Para empezar de cero, vuelve a ejecutar el programa.

## Si solo tienes una terminal

Practica por separado con las clases [03](../clases/03.md), [04](../clases/04.md) y [05](../clases/05.md). Después intenta recordar de memoria la diferencia entre copiar, filtrar, añadir y restringir la lectura.

## ¿Cómo está hecho?

- [practica.sh](practica.sh) compara el contenido y los permisos en lugar de exigir una solución escrita de una sola manera.
- [informe.sh](informe.sh) reúne observaciones para el [proyecto final](../clases/18.md). Puedes leer el código antes de ejecutarlo. Funciona con una terminal.

[Siguiente clase · Paquetes](../clases/06.md)
