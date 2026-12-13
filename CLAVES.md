# Guía del instructor · Evidencia mínima

[Proyecto](clases/18.md) · [Inicio](README.md)

Pide al alumno que prediga el resultado antes de usar la herramienta. Los valores dependen de la máquina. Premia una observación verificable incluso cuando el laboratorio difiera del ejemplo.

| Punto | Prueba independiente | Pregunta para profundizar |
|---|---|---|
| 1 | `cat /etc/os-release` y `date -Is` | ¿El nombre de usuario distingue la laptop de la VM? |
| 2 | `dpkg-query -W bash` y `apt-cache policy bash` | ¿Una candidata diferente demuestra que ya se actualizó? |
| 3 | `ps -p 1 -o comm=` y, con systemd, `systemctl status systemd-journald.service --no-pager` | ¿Podría una unidad static estar activa? |
| 4 | `findmnt -T "$HOME"` y `df -h "$HOME"` | ¿Por qué el tamaño de la carpeta medido por du es diferente? |
| 5 | `ip -4 route show default` | ¿Podría existir una ruta más específica para ese destino? |
| 6 | Desde el taller de la clase 17, extraer en un directorio vacío y usar `cmp` antes de añadir la tercera línea | ¿Qué versión se recuperó y dónde estaría a salvo? |

## Prueba de transferencia

Repite el informe en una segunda VM o después de reiniciar la de práctica. Compara solo evidencias resumidas. Es normal que cambien la fecha, el espacio disponible y los mensajes del diario. Si cambia la distribución, comprueba qué consola abriste. Si falta la carpeta temporal, vuelve a crear los datos de la práctica.

Un informe que se limita a pegar la salida del script está incompleto. La última columna de [la entrega](ENTREGA.md) es la que permite evaluar el razonamiento.
