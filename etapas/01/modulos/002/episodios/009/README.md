# 009 · ¿Falta el programa o está mal la ruta?

[Ver video](https://youtu.be/aS-qEFifE3A)

[Volver al módulo](../../README.md)

Vamos a provocar un fallo en el comando manual. La aplicación administrada por el sistema sigue disponible hasta que tú la detengas. Entra desde el anfitrión con `./lab ssh`.

```bash
hostname
cd /opt/tienda
pwd
./tienda
echo $?
command -v tienda
ls
ls bin
test -x ./bin/tienda && echo Ejecutable
```

Bash devuelve 127 porque en este caso no existe /opt/tienda/tienda. Que command -v no muestre nada solo indica que no encuentra el comando por su nombre. ls revela la carpeta bin y dentro está tienda. La prueba -x comprueba el permiso de ejecución para tu usuario. El arranque siguiente comprueba el usuario real del servicio.

**Terminal 1, dentro de la VM**. Libera el puerto antes de iniciar otra copia.

```bash
systemctl is-active tienda
sudo systemctl stop tienda
systemctl is-active tienda
sudo -u tienda ./bin/tienda
```

El estado cambia de active a inactive. El último comando mantiene el servidor en primer plano. Déjalo abierto.

**Terminal 2**. Abre la carpeta lab en el anfitrión y entra en la misma máquina.

```bash
./lab ssh
curl -i http://127.0.0.1:8080/api/estado
exit
```

Espera HTTP 200 y los datos de la compra. En la terminal 1 pulsa Ctrl+C y devuelve el control a systemd.

```bash
sudo systemctl start tienda
systemctl is-active tienda
curl -s http://localhost/api/estado
exit
```

La segunda consulta pasa por Nginx en el puerto 80. Si solo funciona la primera, comprueba Nginx. Si ves «Address already in use», verifica si otra instancia ya escucha en 8080 antes de arrancar una más. Si el archivo existe pero el arranque falla, revisa permisos y el intérprete de la primera línea. En Kubernetes comprobarás también la ruta y el directorio de trabajo configurados para el contenedor. [Continúa al 010](../010/README.md).

### El servicio figura activo y aún recibo 502

En Debian, prueba una lectura con reintentos acotados mientras termina el arranque.

```bash
curl -fsS --retry 5 --retry-delay 1 --retry-connrefused http://127.0.0.1/api/estado
echo $?
```

Con una respuesta correcta verás el resumen y código de salida 0. Si persiste el fallo, compara la lectura directa del puerto 8080 con la entrada de Nginx por el 80 y consulta el diario de tienda. Una unidad activa puede estar inicializándose. No repitas una compra para medir disponibilidad.
