# Comandos del curso

[Inicio](README.md) · [Temario](TEMARIO.md) · [Episodio 420](etapas/08/modulos/084/episodios/420/README.md)

Esta referencia crece con los episodios. Las salidas son ejemplos abreviados y simulados. Los nombres reales varían. El episodio 001 no utiliza terminal.

## Manolito Shop · Módulo 1

### Consulta de un pedido y su movimiento

En el [episodio 003](etapas/01/modulos/001/episodios/003/README.md) ejecutamos esta consulta de lectura sobre los registros de prueba.

```sql
SELECT p.id AS pedido, c.id AS cobro, c.importe
FROM pedidos p JOIN cobros c ON c.pedido=p.id
ORDER BY p.id;
```

`SELECT` elige las columnas que devuelve PostgreSQL. `p` y `c` son alias para las tablas de pedidos y cobros. `JOIN ... ON c.pedido=p.id` enlaza cada movimiento con su pedido. `ORDER BY p.id` ordena las filas por número de pedido. En la salida de la práctica, `1048 | 731 | 45` vincula el pedido 1048 con el cobro 731 por $45. La aplicación presenta esa última referencia como `MOV-731`.

### Peticiones HTTP del laboratorio de compra

| Petición | Cómo se lee | Resultado del ensayo |
|---|---|---|
| `GET /api/estado` | Pide el resumen de registros de la tienda. | Después de la compra de Ana, un pedido, un cobro y dos pares en inventario. |
| `POST /api/pedidos` con `Idempotency-Key: ana-01` | Envía la intención de compra. Repetir la misma clave permite reconocer la intención anterior. | Los dos intentos devolvieron `200 OK`, pedido `1048` y `MOV-731`. El resumen final conserva un solo cobro ficticio. |

Consulta los [datos crudos del ensayo](etapas/01/modulos/001/episodios/003/evidencia.json) y el [ejercicio del episodio 005](etapas/01/modulos/001/episodios/005/README.md). La ruta de catálogo mostrada en la recreación pertenece al ejemplo visual.

## Linux · laboratorio del módulo 2

En la [práctica opcional de la bienvenida](BIENVENIDA.md) interpretamos una terminal simulada. Estos ejemplos usan Linux con GNU coreutils. Tu carpeta y tus archivos pueden ser distintos.

| Comando | Para qué se utilizó | Salida del ejemplo |
|---|---|---|
| `pwd` | Averiguar desde dónde se busca el programa. | `/home/ana/laboratorio` |
| `ls` | Consultar los nombres visibles en la carpeta actual. | `bin    datos` |
| `ls bin` | Revisar la carpeta `bin` sin cambiar de ubicación. | `tienda` |
| `ls --help` | Leer cómo usar `ls`. | La ayuda comienza con la sintaxis del comando y enumera opciones. |
| `./tienda` | En la simulación se intentó iniciar el programa en la carpeta actual. | Archivo no encontrado. |

El prefijo `./` indica la carpeta actual. En el ejemplo, el archivo aparece en `./bin/tienda`. La bienvenida solo pide interpretar la salida. No hace falta instalar ni ejecutar programas para resolverla.


## Kubernetes · consultas del episodio 420

### Identificar los nodos de trabajo

```bash
kubectl get nodes -l role=worker
```

`get` lista objetos. `nodes` consulta nodos del clúster. `-l` filtra por etiqueta. La tienda usa la etiqueta personalizada `role=worker`. No todos los clústeres la tienen.

```text
NAME      STATUS
nodo-01   Ready
nodo-02   Ready
nodo-03   Ready
```

En la primera alerta los nodos están listos. Esto no demuestra que los contenedores estén sanos. Si la lista aparece vacía, comprueba el contexto y las etiquetas antes de concluir que no hay nodos.

### Investigar el pod original

```bash
kubectl describe pod -n tienda shop-2
```

`describe` detalla un recurso y los eventos disponibles. `pod` es el tipo, `-n tienda` selecciona el namespace y `shop-2` es el nombre. En la primera alerta buscamos el último estado del contenedor.

```text
Last State: Terminated
  Reason: OOMKilled
```

El proceso anterior terminó por falta de memoria. Contrasta el límite configurado, el consumo y los eventos del nodo. En la segunda alerta la misma consulta muestra otro problema.

```text
Node:    nodo-02
Status:  Failed
Reason:  Evicted
Message: Pod ephemeral local storage usage exceeds limit: 100Mi
```

El pod terminó por almacenamiento efímero. Limitar la RAM no borra los archivos conservados en emptyDir tras reiniciar un contenedor. Si el objeto ya se eliminó, la consulta puede devolver NotFound.

### Seguir el reemplazo

```bash
kubectl describe pod -n tienda shop-4
```

Cambia el nombre consultado. Primero interesa la razón por la que el scheduler no puede asignarlo.

```text
Node:   <none>
Status: Pending
Warning  FailedScheduling  0/3 nodes are available:
1 node(s) were unschedulable, 2 Insufficient memory.
```

Tras recuperar capacidad en el nodo 03, repite la consulta.

```text
Node: nodo-03
Scheduled   Assigned to nodo-03
Pulled      Image available
Created     Container pedidos
Started     Container pedidos
```

El proceso arrancó. Comprueba después la condición Ready y el recorrido de una compra. El evento Started por sí solo no garantiza disponibilidad.

## Kubernetes · acciones del episodio 420

Usa solo un laboratorio que administras. Verifica el contexto y anota el estado inicial. No habilites un nodo que otro operador haya retirado.

### Suspender nuevas asignaciones ordinarias

```bash
kubectl cordon nodo-02
```

```text
node/nodo-02 cordoned
```

Marca el nodo como no programable. No apaga el servidor ni expulsa los pods existentes. Un nodo puede seguir Ready y mostrar SchedulingDisabled. En el episodio se aísla para revisar el disco.

### Volver a habilitar el nodo

```bash
kubectl uncordon nodo-02
```

```text
node/nodo-02 uncordoned
```

Después de verificar disco, salud y versión de la aplicación, vuelve a admitir asignaciones. Comprueba el estado con la primera consulta. Esto no mueve automáticamente shop-4 desde el nodo 03.

## Ejemplo adicional · listar pods por namespace

Complemento de la guía, fuera de la terminal del video.

```bash
kubectl get pods -n tienda
```

`kubectl` es el cliente de Kubernetes. `get pods` lista pods. `-n` abrevia `--namespace` y requiere un nombre, en este caso `tienda`. Si lo omites se usa el namespace del contexto activo o default.

```text
NAME     READY   STATUS    RESTARTS   AGE
shop-1   1/1     Running   0          20m
shop-3   1/1     Running   0          20m
shop-4   0/1     Running   0          8s
```

El tercer pod está en ejecución pero su contenedor todavía no figura listo. Contrasta la columna READY con STATUS y consulta el detalle de shop-4. Una lista vacía, un error de permisos y un objeto inesperado son síntomas distintos.

## Linux, Docker y otras herramientas

Se añadirán cuando aparezcan en los episodios. Cada entrada incluirá la clase de origen, propósito, parámetros, salida de ejemplo, interpretación, fallos habituales y forma de revertir los cambios cuando corresponda.

## Módulo 02 · Linux y recuperación

[Laboratorio y requisitos](etapas/01/modulos/002/README.md). En el anfitrión ejecuta el asistente desde la carpeta lab. Dentro de la VM comprueba el nombre antes de modificar un servicio.

| Dónde | Comando | Uso y resultado de referencia |
|---|---|---|
| Anfitrión | `test -r /dev/kvm && test -w /dev/kvm && echo OK` | OK confirma acceso de lectura y escritura |
| Anfitrión | `./lab crear` | Verifica la imagen de Debian y prepara 12 GiB de disco virtual |
| Anfitrión | `./lab iniciar` y `./lab ssh` | Arranca y abre una sesión en tienda-lab |
| VM | `hostname`, `systemd-detect-virt`, `nproc` | tienda-lab, kvm y 2 |
| VM | `pwd`, `mkdir -p laboratorio/bin laboratorio/datos`, `cd laboratorio` | Crea las dos carpetas y entra en /home/debian/laboratorio |
| VM | `ls bin`, `echo $?`, `ls --help` | Un listado vacío puede ser correcto. El código 0 confirma éxito. La ayuda muestra las opciones |
| VM | `cd ..`, `exit` | Sube una carpeta y cierra la sesión respectivamente |
| Anfitrión | `./lab apagar`, `./lab guardar limpio` | Apaga y guarda Linux sin la aplicación |
| Anfitrión | `./lab instalar` | Con la VM encendida instala la tienda y devuelve el estado inicial |
| VM | `systemctl is-active nginx tienda postgresql redis-server` | Espera cuatro líneas active |
| Anfitrión | `./lab guardar lista`, `./lab restaurar lista` | Con la VM apagada, guarda o recupera el estado anterior a la compra |
| VM | `command -v tienda`, `ls bin`, `test -x ./bin/tienda && echo Ejecutable` | En /opt/tienda, distingue la búsqueda por nombre de la ruta real |
| VM | `sudo systemctl stop tienda`, `sudo -u tienda ./bin/tienda` | Libera 8080 y ejecuta la tienda en primer plano |
| VM | `curl -i http://127.0.0.1:8080/api/estado` | HTTP 200 indica que la API respondió |
| VM | `sudo systemctl start tienda` | Tras Ctrl+C devuelve la aplicación a systemd |
| Anfitrión | `curl -s http://127.0.0.1:8086/api/estado` | Consulta pedidos, cobros, total y pares a través de Nginx |
| Anfitrión | `python3 pruebas.py` | Desde lista espera tres compras y cero pares al finalizar |

### 009 · Disponibilidad tras el arranque

Dentro de Debian, ejecuta `curl -fsS --retry 5 --retry-delay 1 --retry-connrefused http://127.0.0.1/api/estado`. La opción `-f` marca como fallo las respuestas HTTP de error, `-sS` oculta el progreso y conserva los errores. Se permiten cinco reintentos de errores transitorios con un segundo de espera y se incluye el rechazo de conexión. Un resultado correcto muestra el resumen de la tienda. Consulta `echo $?` enseguida. El 0 confirma que curl terminó correctamente. Compara también las cifras de la respuesta.

## Procesos y servicios · [Módulo 04](etapas/01/modulos/004/README.md)

Las salidas de esta sección son extractos del ensayo en Debian. El PID puede variar. Las variables de unidad se crean dentro de ensayo.sh.

| Orden o fragmento | Cómo se lee | Resultado observado |
|---|---|---|
| `systemctl cat tienda` | Abre la definición de la unidad. | User=tienda y ExecStart=/opt/tienda/bin/tienda |
| `systemctl is-active tienda` | Consulta si la unidad está activa. | active |
| `systemctl show tienda -p MainPID` | Selecciona la propiedad del proceso principal. | MainPID=497 |
| `ps -p 497 -o pid,user,comm,args` | Elige tu PID y las columnas de identidad y argumentos. | Python ejecuta el archivo tienda con la cuenta tienda. |
| `sudo ss -ltnp '( sport = :8080 )'` | Escuchas TCP, números, procesos y filtro por puerto local. | LISTEN en 127.0.0.1:8080, pid=497, fd=3 |
| `curl -i -sS http://127.0.0.1:8080/api/estado` | Incluye cabeceras y conserva los errores sin progreso. | HTTP/1.0 200 OK y el inventario |
| `systemd-run` | El ayudante crea una unidad temporal con Type=exec y User=tienda. | Started no garantiza que el puerto ya esté listo. |
| `sudo systemctl kill --kill-whom=main --signal=SIGTERM "$unit.service"` | Solicita la salida del proceso principal de la práctica. | El diario confirma la señal y el cierre. |
| `sudo journalctl --no-pager -u "$unit.service" -n 6 -o cat` | Últimos seis mensajes de esa unidad sin paginador ni prefijos. | Se esperaba el puerto de ensayo 18080 |
| `systemctl is-failed "$unit.service"` | Consulta si la unidad falló. | failed |
| `sudo systemctl reset-failed "$unit.service"` | Limpia el estado fallido. | Hay que corregir el argumento al crear de nuevo la unidad. |
| `sudo systemctl restart "$unit.service"` | Reinicia la unidad de ensayo ya corregida. | Se verifica con get y MainPID. |
