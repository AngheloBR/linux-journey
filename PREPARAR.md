# Antes de tocar la terminal

[Mapa](README.md) · [Saltar a la clase 01](clases/01.md)

## Elige dónde aprender

- **Ya tengo Debian o Ubuntu en una VM.** Arráncala y abre la consola con una cuenta normal. Si tiene systemd, podrás seguir las lecciones de servicios y registros.
- **Mi equipo usa Fedora.** Puedes conservarlo y abrir Debian en KVM con virt-manager o GNOME Boxes. Fedora utiliza habitualmente DNF. Los ejemplos de paquetes de este curso están pensados para APT.
- **Todavía no tengo VM.** Descarga una imagen del [instalador de Debian](https://www.debian.org/distrib/) o de [Ubuntu Server](https://ubuntu.com/download/server). Utiliza la arquitectura de tu equipo. En la mayoría de laptops con Ryzen o Intel de 64 bits es amd64.

## Una VM de práctica

1. En tu gestor de máquinas virtuales elige crear una máquina desde una imagen ISO. Selecciona la imagen descargada.
2. Para empezar con una instalación de texto puedes probar dos CPU virtuales, 2 GB de RAM y un disco virtual nuevo de 20 GB. Ajusta según la imagen y los recursos libres. Una instalación con escritorio puede necesitar más memoria.
3. Usa la red virtual NAT del gestor para que la VM pueda descargar paquetes. No hace falta redirigir puertos ni usar una red puente.
4. Instala dentro de la VM. Antes de aceptar el particionado verifica que el destino sea el disco virtual nuevo. Si aparecen discos físicos del anfitrión, detente y revisa la configuración.
5. Crea una cuenta ordinaria. En Debian puedes elegir las utilidades estándar del sistema y prescindir del escritorio. El servidor SSH es opcional. Retira la ISO virtual si el instalador vuelve a aparecer al arrancar.
6. Una vez que puedas iniciar sesión, apaga la VM y toma una instantánea si tu gestor lo permite. Así podrás volver a ese punto tras una práctica.

## ¿Tengo lo necesario?

Abre la terminal dentro de la VM. Ejecuta cada línea por separado. Puedes completar la mayoría del recorrido sin conexión una vez instalado el sistema.

```sh
whoami
cat /etc/os-release
command -v bash
command -v ip
command -v systemctl
```

Si una herramienta no aparece, consulta el paquete que la proporciona. La clase 06 enseña a comprobarlo. Los ejercicios opcionales se pueden resolver leyendo los ejemplos.

| Órdenes | Paquete habitual en Debian y Ubuntu |
|---|---|
| ip, ss | iproute2 |
| ps, free, uptime | procps |
| lsblk, findmnt, namei, swapon | util-linux o paquetes relacionados de la distribución |
| ssh, ssh-keygen | openssh-client |
| getfacl | acl |
| logger | bsdutils |
| cmp | diffutils |

## Descarga opcional

Para leer las clases basta GitHub. Para usar los dos programas entra en la página principal de esta rama, elige **Code → Download ZIP**, extrae el archivo y abre una terminal dentro de la carpeta que contiene README.md y lab. Otra opción, si tienes Git, es ejecutar lo siguiente en la VM.

```sh
git clone --single-branch --branch masterclass https://github.com/AngheloBR/linux-journey.git linux-journey-2027
cd linux-journey-2027
ls
```

Si ya usaste ese nombre, entra en la copia existente o elige otro directorio. Cuando abras una nueva terminal recuerda que las variables de la sesión anterior desaparecen. Las clases con carpetas temporales incluyen un bloque para empezar de nuevo.

[Empezar →](clases/01.md)
