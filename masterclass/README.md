# ¿Tiene Bash mi servidor?

[← Linux Journey](../README.md) · Nivel inicial · Una terminal de Debian o Ubuntu

**Objetivo.** Contestar con pruebas, aunque la computadora tenga otra versión o esté sin internet. Guarda tus respuestas en una nota. Cada bloque se ejecuta en la misma terminal, una línea por vez.

## 01 · El mapa de la casa

Abre la aplicación Terminal. Si estás en una máquina virtual, ábrela **dentro** de la máquina. Al final de la línea verás un símbolo como `$` o `❯`. Es la señal de que puedes escribir. Pulsa **Enter** después de cada instrucción.

![Recorrido de Ana por el sistema de archivos](demo.gif)

Imagina una casa con habitaciones dentro de otras. Una carpeta es una habitación. Una ruta es la dirección para llegar. Todas las rutas que empiezan por `/` parten de la raíz, la entrada de esa casa.

| Escribe | Qué observa Ana | Qué significa |
|---|---|---|
| `pwd` | `/home/ana` | Imprime la ruta actual. La tuya puede ser distinta. |
| `cd /etc` | Vuelve el indicador | Entra en la carpeta de configuración. El silencio es normal. |
| `pwd` | `/etc` | Comprueba el cambio. |
| `cd ..` | Vuelve el indicador | Sube un nivel. |
| `pwd` | `/` | Estás en la raíz. |

**Predice.** Desde `/`, ¿adónde llegarás si ejecutas `cd etc` sin la primera barra? Prueba y comprueba con `pwd`. Luego ejecuta `cd` sin argumentos y otra vez `pwd`.

<details><summary>Ver la explicación</summary>

Desde la raíz, `etc` es una carpeta hija y terminas en `/etc`. Desde `/home/ana`, la misma orden buscaría `/home/ana/etc`. Eso es una ruta relativa. Con `cd` a secas vuelves a tu carpeta personal, aunque te hayas perdido.

</details>

## 02 · ¿En qué máquina estoy?

Tu laptop puede ejecutar Fedora y la máquina virtual Debian. Las dos tienen una carpeta `/etc`. ¿Cómo averiguas cuál estás usando?

```sh
cat /etc/os-release
```

`cat` muestra el contenido del archivo. Busca la línea que comienza con `ID=`. Lee también `PRETTY_NAME`, la etiqueta pensada para personas. Por ejemplo, en Debian podrías leer `ID=debian`. Copia **tu** resultado.

- **debian o ubuntu** · Sigue al siguiente paso.
- **fedora** · Estás en un sistema que normalmente usa DNF. Abre la terminal de tu Debian virtual y repite la comprobación.
- **Otro resultado** · Puedes resolver el caso escrito del final sin ejecutar los comandos de APT.

## 03 · El catálogo y la mochila

Una biblioteca puede tener un libro en el catálogo sin que tú lo lleves en la mochila. Un **paquete** reúne archivos e instrucciones para instalarlos. Un **repositorio** es el lugar del que se obtienen paquetes. APT consulta una copia local del catálogo. La base de datos de dpkg registra el estado de los paquetes en esta máquina.

```sh
apt-cache policy bash
```

Lee la salida despacio. Este ejemplo está abreviado y las versiones son ilustrativas.

```text
bash:
  Installed: 5.2-1
  Candidate: 5.2-2
```

- **Installed / Instalados** indica la versión instalada. Aquí es `5.2-1`.
- **Candidate / Candidato** indica la que APT elegiría según sus reglas y la información local. Aquí es `5.2-2`.

**Tu turno.** Si hay una candidata más reciente, ¿ya cambió el programa? Compruébalo preguntándole a dpkg.

```sh
dpkg-query -W -f='${Status} | ${Version}\n' bash
```

`-W` consulta el paquete. Con `-f` eliges qué mostrar. Las comillas simples dejan que dpkg reciba los nombres de los campos intactos. La barra vertical separa los datos en pantalla y `\n` termina la línea.

Si lees `install ok installed`, el paquete figura instalado. Anota la versión. Si ves otro estado, cópialo tal cual. Una ficha en el catálogo por sí sola no demuestra que esté instalado.

<details><summary>¿Por qué no aparece ninguna candidata?</summary>

Puede faltar información local o no existir una versión elegible para tu configuración. Revisa la ortografía. Si la consulta de dpkg sí confirma la instalación, conserva esa evidencia. Un catálogo incompleto no borra los programas de la máquina.

</details>

## 04 · Ensayar antes de instalar

Un compañero te dice que ejecutes `apt update` para instalar Bash. Antes de seguir, distingue tres acciones.

| Acción | Qué hace |
|---|---|
| `apt update` | Actualiza la información local de los repositorios. |
| `apt install bash` | Solicita instalar Bash o actualizar ese paquete si corresponde. |
| `apt upgrade` | Solicita actualizar los paquetes instalados que puedan actualizarse. |

Hoy solo vamos a **simular**. Escribe la línea completa, incluida la opción `-s`.

```sh
apt-get -s install bash
```

APT calcula un plan sin aplicarlo. Busca las líneas que empiezan por `Inst` (instalación o actualización), `Conf` (configuración) y `Remv` (retirada). Si ya tienes la versión candidata, es normal que no haya acciones para Bash. Si la simulación falla, registra el mensaje. Los permisos de lectura y el estado del catálogo pueden afectar al resultado.

**Comprueba.** Repite la consulta de dpkg del paso anterior. ¿Qué versión figura ahora? Debería ser la misma si nadie cambió el sistema durante la prueba.

## 05 · El mensaje para el siguiente turno

Ana encuentra estos datos de ejemplo en otra máquina.

```text
ID=ubuntu
tree:
  Installed: (none)
  Candidate: 2.1.1-1
```

¿Puede asegurar que el paquete `tree` está instalado? ¿Qué comando usarías para ensayar su instalación? ¿Cómo comprobarías el estado real después?

<details><summary>Leer la nota de Ana</summary>

«Estoy en Ubuntu. APT propone la versión 2.1.1-1 de tree y muestra que el paquete no está instalado. Puedo ensayar con `apt-get -s install tree` y consultar su estado con `dpkg-query -W -f='${Status}\n' tree`. Si dpkg no conoce el paquete, puede responder con un error. La simulación por sí sola no lo instala».

</details>

Ahora escribe tu propia nota con la distribución, el paquete Bash, la versión instalada, la candidata y lo que propuso la simulación. Si no puedes comprobar algo, explica qué dato falta.

## Práctica interactiva

Desde la carpeta raíz del repositorio descargado ejecuta `bash masterclass/reto.sh`. También funciona en Fedora con Bash. El juego usa ejemplos fijos y no instala nada.

**Para avanzar**, intenta explicar a otra persona por qué un paquete puede tener dos versiones distintas en la pantalla de APT. Luego vuelve mañana e intenta obtener las dos sin mirar esta página.

Para investigar en tu terminal puedes consultar `man apt-cache`, `man dpkg-query` y `man apt-get` si tienes los manuales instalados. Pulsa `q` para salir.

[Volver al inicio](../README.md)
