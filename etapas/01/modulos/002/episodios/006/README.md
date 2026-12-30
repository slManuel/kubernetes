# 006 · Tu primera máquina Linux

[1. Anfitrión](https://youtu.be/7edZWYmBwLA) · [2. Arranque de Debian](https://youtu.be/_c-uItFIXmc) · [3. SSH y copia limpia](https://youtu.be/pxMkltfeqoE)

[Volver al módulo](../../README.md)

Vamos a practicar sin modificar el servidor de una tienda real. Necesitas un anfitrión Linux x86-64 con virtualización habilitada, acceso a KVM, conexión a Internet, 2 GiB de RAM disponibles para la VM y espacio para el disco virtual de hasta 12 GiB y sus copias. El ejercicio se probó con QEMU/KVM. Los puertos locales 2226 y 8086 deben estar libres.

En el anfitrión, comprueba que aparecen ambas palabras y que las herramientas están instaladas.

```bash
test -r /dev/kvm && echo Lectura
test -w /dev/kvm && echo Escritura
for programa in git qemu-system-x86_64 qemu-img xorriso curl ssh ssh-keygen sha512sum python3 tar; do command -v "$programa" || echo "Falta $programa"; done
```

Si falta una palabra, revisa la virtualización y el acceso de tu usuario al grupo kvm antes de continuar. En Debian o Ubuntu puedes instalar las herramientas con `sudo apt install git qemu-system-x86 qemu-utils xorriso curl openssh-client coreutils python3 tar iproute2`. Si ya clonaste el curso, entra directamente a la carpeta lab.

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/etapas/01/modulos/002/lab
ls lab
```

En 006 A termina aquí la preparación de la carpeta y mantén apagado el invitado. Continúa con las comprobaciones en Bash del anfitrión.

### Disponibilidad de los puertos

```bash
ss -ltn '( sport = :2226 or sport = :8086 )'
unshare -Urn /usr/bin/ss -ltn '( sport = :2226 or sport = :8086 )'
ss -ltn '( sport = :2226 or sport = :8086 )'
```

La primera orden lee la red del anfitrión. El puerto 2226 se reserva para SSH y el 8086 para la web. En la columna Local Address:Port, verifica que al filtrar en el anfitrión solo obtengas el encabezado antes de arrancar. El comando con unshare compara con una red temporal separada. Si unshare falla, el contraste queda pendiente. La decisión de arranque siempre se toma con la salida del anfitrión.

### Comparar dos valores de PATH

El archivo [preparar-path.sh](../../lab/preparar-path.sh) crea una carpeta temporal con nueve enlaces y excluye qemu-img para reproducir la búsqueda fallida. Ejecuta primero el bucle de herramientas con tu PATH de partida y verifica que salgan las diez rutas. En el mismo Bash, desde la carpeta lab, carga el archivo y comprueba que la función termine bien.

```bash
source ./preparar-path.sh
preparar_path && printf '%s\n' "$ensayo"
```

Continúa cuando aparezca la ruta de ensayo. El bucle es el mismo dentro y fuera de los paréntesis. Consulta de nuevo el PATH al salir de ellos.

```bash
(
  export PATH="$ensayo"
  printf '%s\n' "$PATH"
  for programa in git qemu-system-x86_64 qemu-img xorriso curl ssh ssh-keygen sha512sum python3 tar; do
    command -v "$programa" || echo "Falta $programa"
  done
)
printf '%s\n' "$PATH"
for programa in git qemu-system-x86_64 qemu-img xorriso curl ssh ssh-keygen sha512sum python3 tar; do
  command -v "$programa" || echo "Falta $programa"
done
```

La tercera vuelta del ensayo muestra Falta qemu-img. La tercera vuelta después de recuperar PATH muestra de nuevo la ruta que apuntaste al principio. En la grabación fue /usr/bin/qemu-img.

## 006 B · Arrancar Debian

```bash
./lab crear
./lab iniciar
./lab ssh
```

La creación comprueba la suma SHA-512 de la imagen de Debian 12 y prepara el disco. El inicio espera a que termine cloud-init. Espera ver `status: done` y `tienda-lab`. Dentro de la VM ejecuta lo siguiente.

```bash
hostname
systemd-detect-virt
nproc
exit
```

Esperamos ver tienda-lab, kvm y 2. Son dos procesadores virtuales. Ya en el anfitrión, guarda un punto anterior a la instalación de la tienda.

```bash
./lab apagar
./lab guardar limpio
./lab iniciar
./lab ssh
hostname
```

Si ya existe el laboratorio, no repitas la creación. Si no arranca, consulta consola.log en el directorio de datos y verifica que los puertos estén libres. Si estás dentro de la VM puedes continuar directamente al [007](../007/README.md).
