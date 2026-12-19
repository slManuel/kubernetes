# Episodio 8 — Construye tu primera imagen con Docker y ejecútala en Kubernetes

**Curso Kubernetes · Módulo 2 · ManolitoAprende**

En este laboratorio construirás una API en Python, crearás una imagen con Docker, ejecutarás dos contenedores locales y transferirás la misma imagen a un clúster de Kubernetes creado con kind.

## Objetivo

Comprobar que la misma imagen `manolito-api:v1` devuelve HTTP 200 y el mismo documento JSON tanto en Docker como en Kubernetes.

```json
{"mensaje": "Hola desde Manolito", "version": "v1"}
```

Al finalizar podrás distinguir un proceso, una imagen, un contenedor y una máquina virtual, interpretar un Dockerfile y comprobar dónde se ejecuta tu aplicación.

## 1. Abre el laboratorio

Utiliza el [repositorio oficial del curso](https://github.com/slManuel/kubernetes) que encontrarás en el enlace de la descripción del episodio.

Si todavía no tienes el repositorio, ejecuta en Bash:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes
```

Desde la raíz del repositorio, entra en la carpeta del episodio 8:

```bash
cd episodios/08-cmxtn1l5e00051eiebp5atkab
pwd
ls
ls app
```

Encontrarás estos archivos:

```text
.
├── README.md
├── Dockerfile
├── build.sh
└── app/
    └── main.py
```

Ejecuta los comandos de construcción desde esta carpeta. Si Docker indica que no encuentra el Dockerfile, comprueba primero `pwd` y `ls`.

## 2. Requisitos y comprobaciones previas

Necesitas las siguientes herramientas:

- Una terminal Bash, por ejemplo en Linux, macOS o WSL en Windows.
- Git para clonar el repositorio.
- Docker con el motor iniciado y configurado para contenedores Linux.
- kind utilizando Docker como proveedor.
- kubectl configurado para tu clúster local.
- curl para realizar solicitudes HTTP.
- Acceso a Internet para descargar las imágenes base si todavía no están disponibles localmente.

No necesitas instalar Python en tu computadora. El intérprete está incluido en la imagen base.

Comprueba las herramientas:

```bash
docker version
kind version
kubectl version --client
curl --version
```

En `docker version` deben aparecer las secciones `Client` y `Server`. Si aparece `Cannot connect to the Docker daemon`, inicia Docker Desktop o el servicio de Docker de tu sistema y repite la comprobación.

Consulta las instrucciones oficiales de instalación y compatibilidad cuando necesites actualizar alguna herramienta:

- [Docker](https://docs.docker.com/get-started/get-docker/)
- [kind](https://kind.sigs.k8s.io/docs/user/quick-start/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [curl](https://curl.se/download.html)

### Identifica tu clúster

```bash
kind get clusters
kubectl config current-context
kubectl get nodes
```

En la demostración utilizamos un clúster llamado `kind`, cuyo contexto es `kind-kind`. El resultado esperado incluye un nodo como este:

```text
NAME                 STATUS   ROLES           AGE   VERSION
kind-control-plane   Ready    control-plane   ...   ...
```

Si todavía no tienes ningún clúster de kind, créalo con Docker como proveedor:

```bash
KIND_EXPERIMENTAL_PROVIDER=docker kind create cluster --name kind
kubectl config current-context
kubectl get nodes
```

Si tu clúster tiene otro nombre, sustituye `kind` en los argumentos `--name kind` de este laboratorio. El contexto correspondiente normalmente se llama `kind-` seguido del nombre del clúster.

**Antes de continuar**, confirma que el contexto corresponde a tu laboratorio local y que los nodos están en `Ready`. Si apunta a otro entorno, detente y selecciona el contexto correcto. Para el clúster de la demostración puedes ejecutar:

```bash
kubectl config use-context kind-kind
kubectl get nodes
```

Los comandos de Kubernetes utilizarán el namespace del contexto actual. Mantén el mismo contexto y namespace durante toda la práctica.

Comprueba también que los nombres del ejercicio están disponibles:

```bash
docker ps -a --filter name=api-local
docker ps -a --filter name=api-alt
kubectl get pod api-demo api-demo-v2 --ignore-not-found
```

Si encuentras recursos existentes, identifica su origen antes de continuar. Utiliza los comandos de limpieza únicamente sobre los recursos que hayas creado para este ejercicio.

## 3. Comprende qué vas a construir

| Concepto | Ejemplo en este laboratorio |
|---|---|
| Proceso | El intérprete ejecutando `python main.py 8080`, con PID, memoria y tiempo de CPU. |
| Imagen | `manolito-api:v1`, que contiene Python, el código y la configuración de arranque. |
| Contenedor | Una instancia de la imagen con su propio ciclo de vida y espacio de escritura. |
| Máquina virtual | Un entorno virtualizado con su propio sistema operativo y kernel. |
| Pod | La unidad de Kubernetes que alojará nuestro contenedor de prueba. |

Los contenedores Linux comparten el kernel del entorno Linux donde se ejecutan. Docker Desktop puede proporcionar ese entorno mediante una máquina virtual.

El recorrido de nuestra aplicación será el siguiente:

```text
app/main.py + Dockerfile
          |
     docker build
          |
   manolito-api:v1
          |
          +-- docker run --> api-local --> HTTP 8080
          |
          +-- docker run --> api-alt ----> HTTP 9090
          |
          +-- kind load --> nodo --> Pod api-demo
                                        |
                                  port-forward
                                        |
                                    HTTP 8081
```

## 4. Examina la API en Python

```bash
cat app/main.py
```

La aplicación utiliza exclusivamente la biblioteca estándar de Python.

- `json` convierte el diccionario de respuesta en JSON.
- `sys.argv[1]` recibe el puerto de escucha.
- `BaseHTTPRequestHandler` permite procesar las solicitudes HTTP.
- `HTTPServer` mantiene el servidor escuchando.
- `0.0.0.0` permite recibir conexiones por todas las interfaces IPv4 del contenedor.

El contrato de la API es el siguiente:

| Solicitud | Estado esperado | Contenido |
|---|---|---|
| `GET /` | `200 OK` | JSON con el mensaje y la versión `v1` |
| `GET /otra` | `404 Not Found` | Página de error del servidor HTTP |

El mensaje de arranque se imprime inmediatamente gracias a `flush=True`, lo que permite consultarlo mediante los registros de Docker y Kubernetes.

Este servidor utiliza `http.server` con fines educativos. Para una aplicación de producción debes utilizar un servidor apropiado para ese entorno. Consulta la [documentación oficial de http.server](https://docs.python.org/3/library/http.server.html).

## 5. Examina el Dockerfile

```bash
cat Dockerfile
```

| Instrucción | Función |
|---|---|
| `FROM python:3.12-slim` | Selecciona una imagen base que incluye Python. |
| `WORKDIR /app` | Establece el directorio de trabajo dentro de la imagen. |
| `COPY app/ ./` | Copia el contenido de `app/` en `/app/`. |
| `USER 10001:10001` | Configura el UID y GID para ejecutar la aplicación sin privilegios de root. |
| `EXPOSE 8080` | Documenta el puerto predeterminado de la aplicación. |
| `ENTRYPOINT ["python", "main.py"]` | Define el programa que se ejecutará al arrancar. |
| `CMD ["8080"]` | Proporciona el argumento predeterminado del puerto. |

Al combinar `ENTRYPOINT` y `CMD`, Docker ejecutará:

```text
python main.py 8080
```

El archivo `/app/main.py` debe ser legible por el usuario `10001`. Nuestra API únicamente necesita leer el código y abrir el puerto de escucha.

`EXPOSE` documenta el puerto. Para publicarlo en tu computadora utilizaremos la opción `-p` de `docker run`.

### Capas y caché

Docker organiza los cambios del sistema de archivos en capas reutilizables. La imagen base proporciona el intérprete y sus archivos. `COPY` incorpora nuestro código.

Instrucciones como `USER`, `ENTRYPOINT` y `CMD` también configuran la imagen mediante metadatos.

Cuando cambias únicamente `main.py`, Docker puede reutilizar los resultados anteriores a `COPY` que tenga almacenados en caché.

## 6. Construye la imagen

Ejecuta el comando de construcción manual:

```bash
docker build -t manolito-api:v1 .
```

- `-t` asigna el nombre y la etiqueta.
- `manolito-api` identifica el repositorio de la imagen.
- `v1` identifica la etiqueta utilizada en el ejercicio.
- `.` indica que la carpeta actual es el contexto de construcción.

Al finalizar, Docker debe haber creado la imagen `manolito-api:v1`.

### Automatiza la construcción

Examina el script incluido:

```bash
cat build.sh
```

Ejecútalo con Bash:

```bash
bash build.sh
```

El script se detiene ante errores, se coloca en el directorio donde está guardado, construye la imagen y consulta su identificador.

Al final aparecerá un identificador con este formato:

```text
sha256:...
```

El valor concreto dependerá de tu construcción.

### Inspecciona la imagen

```bash
docker image ls manolito-api
```

Busca la etiqueta `v1`:

```text
REPOSITORY     TAG   IMAGE ID   CREATED   SIZE
manolito-api   v1    ...        ...       ...
```

Consulta su configuración de ejecución:

```bash
docker image inspect manolito-api:v1 \
  --format '{{.Config.User}} {{.Config.Entrypoint}} {{.Config.Cmd}}'
```

Resultado esperado:

```text
10001:10001 [python main.py] [8080]
```

Puedes consultar también el directorio de trabajo y el historial de construcción:

```bash
docker image inspect manolito-api:v1 --format '{{.Config.WorkingDir}}'
docker image history manolito-api:v1
```

El directorio debe ser `/app`.

### Observa la caché

Sin modificar ningún archivo, vuelve a ejecutar:

```bash
bash build.sh
```

Dependiendo del constructor y de la caché disponible, podrás encontrar pasos marcados como `CACHED`.

La construcción también es válida si Docker necesita procesar nuevamente los pasos.

## 7. Ejecuta la API en Docker

Inicia el primer contenedor en segundo plano:

```bash
docker run -d --name api-local \
  -p 127.0.0.1:8080:8080 \
  manolito-api:v1
```

Docker devolverá el identificador del contenedor.

La publicación `127.0.0.1:8080:8080` se interpreta así:

| Valor | Significado |
|---|---|
| `127.0.0.1` | Dirección local de tu computadora. |
| Primer `8080` | Puerto publicado en tu computadora. |
| Segundo `8080` | Puerto donde escucha Python dentro del contenedor. |

Comprueba el estado:

```bash
docker ps -a --filter name=api-local
```

Debes encontrar `api-local` en estado `Up` y una publicación similar a `127.0.0.1:8080->8080/tcp`.

### Comprueba la respuesta HTTP

Espera a que arranque el servidor y ejecuta:

```bash
curl -i http://127.0.0.1:8080/
```

Respuesta esperada, omitiendo las cabeceras variables:

```http
HTTP/1.0 200 OK
Content-Type: application/json

{"mensaje": "Hola desde Manolito", "version": "v1"}
```

Comprueba también una ruta inexistente:

```bash
curl -i http://127.0.0.1:8080/otra
```

Debes recibir `404 Not Found`.

### Consulta los registros

```bash
docker logs api-local
```

Encontrarás el mensaje de arranque y las solicitudes recibidas. Una salida representativa es:

```text
API escuchando en 8080
... "GET / HTTP/1.1" 200 -
... "GET /otra HTTP/1.1" 404 -
```

### Verifica el usuario de ejecución

```bash
docker exec api-local id -u
docker exec api-local id -g
docker exec api-local pwd
```

Resultados esperados, en orden:

```text
10001
10001
/app
```

Cada `docker exec` inicia un proceso adicional dentro del contenedor existente. El servidor Python continúa atendiendo solicitudes.

## 8. Cambia CMD sin reconstruir la imagen

Crea una segunda instancia utilizando la misma imagen y proporciona el argumento `9090` después de la referencia de la imagen:

```bash
docker run -d --name api-alt \
  -p 127.0.0.1:9090:9090 \
  manolito-api:v1 9090
```

El argumento sustituye el valor predeterminado de `CMD`. El programa de arranque se conserva y la orden resultante es:

```text
python main.py 9090
```

Cuando haya arrancado, consulta las dos instancias:

```bash
curl -i http://127.0.0.1:8080/
curl -i http://127.0.0.1:9090/
```

Ambas deben responder HTTP 200 con el mismo JSON de la versión `v1`.

Comprueba los argumentos de arranque de cada una:

```bash
docker inspect api-local --format '{{.Path}} {{.Args}}'
docker inspect api-alt --format '{{.Path}} {{.Args}}'
```

Resultado esperado:

```text
python [main.py 8080]
python [main.py 9090]
```

Has creado dos contenedores independientes desde una sola imagen.

## 9. Elimina los contenedores locales y conserva la imagen

```bash
docker stop api-local api-alt
docker rm api-local api-alt
docker image ls manolito-api
```

Los dos contenedores deben desaparecer y la imagen `manolito-api:v1` debe seguir disponible.

Puedes comprobar que el servidor local ha dejado de responder:

```bash
curl -i http://127.0.0.1:8080/
```

En este punto se espera un error de conexión si ningún otro proceso utiliza ese puerto.

## 10. Comprende el registro de imágenes

Un registro permite almacenar y distribuir imágenes. `docker push` publica una imagen y `docker pull` permite descargarla.

Una referencia ilustrativa sería:

```text
registro.example.com/curso/manolito-api:v1
```

| Parte | Significado |
|---|---|
| `registro.example.com` | Registro de imágenes. |
| `curso/manolito-api` | Repositorio dentro del registro. |
| `v1` | Etiqueta de la imagen. |

Una etiqueta puede apuntar a contenido diferente con el tiempo. Un digest identifica contenido concreto.

Para este ejercicio transferiremos la imagen directamente desde Docker hacia kind sin publicar nuestra API en un registro.

## 11. Carga la imagen en kind

Los nodos de kind tienen su propio almacenamiento de imágenes. Que `docker image ls` muestre nuestra imagen en la computadora no garantiza que el runtime de cada nodo pueda utilizarla.

Confirma el destino antes de cargarla:

```bash
kind get clusters
kubectl config current-context
kubectl get nodes
```

Carga la imagen en el clúster de la demostración:

```bash
kind load docker-image manolito-api:v1 --name kind
```

Si utilizas otro nombre de clúster, sustituye el valor de `--name`.

kind indicará que está cargando la imagen o que ya está disponible en los nodos.

### Comprueba el almacenamiento del nodo

```bash
kind get nodes --name kind
```

En un clúster con un único nodo llamado `kind-control-plane`, ejecuta:

```bash
docker exec kind-control-plane crictl images | grep manolito-api
```

Resultado representativo:

```text
docker.io/library/manolito-api   v1   ...   ...
```

Si tienes varios nodos, puedes comprobarlos todos con este bloque de Bash:

```bash
for node in $(kind get nodes --name kind); do
  echo "Nodo: $node"
  docker exec "$node" crictl images | grep manolito-api
done
```

Debes encontrar `manolito-api` con la etiqueta `v1` en cada nodo del laboratorio.

## 12. Ejecuta la imagen en Kubernetes

Crea un Pod temporal llamado `api-demo`:

```bash
kubectl run api-demo \
  --image=manolito-api:v1 \
  --image-pull-policy=Never \
  --restart=Never
```

Resultado esperado:

```text
pod/api-demo created
```

Las dos opciones `Never` tienen funciones diferentes:

- `--image-pull-policy=Never` obliga a utilizar la imagen disponible en el nodo y evita descargarla desde un registro.
- `--restart=Never` indica que el contenedor no debe reiniciarse automáticamente si termina.

El mensaje `created` confirma que Kubernetes aceptó la creación. Ahora espera a que el Pod esté preparado:

```bash
kubectl wait --for=condition=Ready pod/api-demo --timeout=60s
kubectl get pod api-demo
```

Salida esperada:

```text
pod/api-demo condition met
NAME       READY   STATUS    RESTARTS   AGE
api-demo   1/1     Running   0          ...
```

Si vence el tiempo de espera, consulta los eventos antes de continuar:

```bash
kubectl describe pod api-demo
```

Si aparece `ErrImageNeverPull`, revisa la etiqueta y comprueba que hayas cargado la imagen en el clúster correcto. Repite la carga si falta y vuelve a consultar el estado.

## 13. Comprueba la API dentro de Kubernetes

### Terminal A — Mantén abierto el reenvío de puertos

```bash
kubectl port-forward pod/api-demo 8081:8080
```

Salida representativa:

```text
Forwarding from 127.0.0.1:8081 -> 8080
Forwarding from [::1]:8081 -> 8080
```

El puerto `8081` pertenece a tu computadora. El puerto `8080` corresponde al servidor dentro del Pod.

Deja esta terminal abierta. Si el puerto local está ocupado, selecciona otro puerto libre y actualiza la dirección utilizada por curl.

### Terminal B — Realiza la petición HTTP

Abre otra terminal Bash en la carpeta del episodio y comprueba que utiliza el mismo contexto de Kubernetes.

```bash
kubectl config current-context
curl -i http://127.0.0.1:8081/
```

Resultado esperado, omitiendo las cabeceras variables:

```http
HTTP/1.0 200 OK
Content-Type: application/json

{"mensaje": "Hola desde Manolito", "version": "v1"}
```

Comprueba el origen de la respuesta:

```bash
kubectl logs api-demo
kubectl get pod api-demo
```

Los registros deben incluir:

```text
API escuchando en 8080
... "GET / HTTP/1.1" 200 -
```

Los contenedores locales ya fueron eliminados. La solicitud acaba de llegar al proceso Python que se ejecuta dentro del Pod.

### Comparación del resultado

| Entorno | Dirección utilizada | HTTP | Versión |
|---|---|---|---|
| Docker, `api-local` | `http://127.0.0.1:8080/` | 200 | `v1` |
| Docker, `api-alt` | `http://127.0.0.1:9090/` | 200 | `v1` |
| Kubernetes, `api-demo` | `http://127.0.0.1:8081/` | 200 | `v1` |

El objetivo principal queda cumplido cuando las tres ejecuciones devuelven el mismo mensaje y la misma versión.

## 14. Reto práctico — Ejecuta v1 y v2 simultáneamente

Mantén abierto el reenvío de `api-demo` en la terminal A. Trabaja desde la terminal B, dentro de la carpeta del episodio.

### Paso 1. Modifica la respuesta de la API

Abre `app/main.py` en tu editor y cambia esta línea:

```python
data = {'mensaje': 'Hola desde Manolito', 'version': 'v1'}
```

Por esta otra, conservando la indentación original:

```python
data = {'mensaje': 'Hola desde Manolito', 'version': 'v2'}
```

Guarda el archivo y verifica el cambio:

```bash
grep "'version'" app/main.py
```

### Paso 2. Construye una imagen con la nueva etiqueta

```bash
docker build -t manolito-api:v2 .
docker image ls manolito-api
```

Ahora debes encontrar las etiquetas `v1` y `v2`.

El script `build.sh` está preparado para construir `v1`. Durante este reto utiliza el comando manual con `:v2` para conservar la etiqueta anterior.

### Paso 3. Carga v2 en kind

```bash
kind load docker-image manolito-api:v2 --name kind
```

### Paso 4. Crea el segundo Pod

```bash
kubectl run api-demo-v2 \
  --image=manolito-api:v2 \
  --image-pull-policy=Never \
  --restart=Never

kubectl wait --for=condition=Ready pod/api-demo-v2 --timeout=60s
kubectl get pod api-demo api-demo-v2
```

Ambos Pods deben aparecer en `Running` y `1/1`.

### Paso 5. Abre un segundo reenvío

En una tercera terminal, la terminal C, ejecuta:

```bash
kubectl port-forward pod/api-demo-v2 8082:8080
```

Mantén abiertos los dos reenvíos de puertos.

### Paso 6. Compara las respuestas

Desde la terminal B:

```bash
curl -s http://127.0.0.1:8081/
echo
curl -s http://127.0.0.1:8082/
echo
```

Resultado esperado:

```json
{"mensaje": "Hola desde Manolito", "version": "v1"}
{"mensaje": "Hola desde Manolito", "version": "v2"}
```

Puedes comprobar automáticamente los dos cuerpos de respuesta con Bash:

```bash
if respuesta_v1=$(curl -fsS http://127.0.0.1:8081/) &&
   respuesta_v2=$(curl -fsS http://127.0.0.1:8082/) &&
   [[ "$respuesta_v1" == '{"mensaje": "Hola desde Manolito", "version": "v1"}' ]] &&
   [[ "$respuesta_v2" == '{"mensaje": "Hola desde Manolito", "version": "v2"}' ]]; then
  echo 'RETO COMPLETADO: v1 y v2 responden simultáneamente'
else
  echo 'Revisa las respuestas, las etiquetas y los reenvíos de puertos' >&2
fi
```

**Criterio de éxito:** el puerto `8081` sigue devolviendo `v1` mientras el puerto `8082` devuelve `v2`. Ambos Pods permanecen preparados. Modificar el archivo de código local y construir otra imagen conserva la ejecución anterior.

Si ambas respuestas muestran `v1`, comprueba que guardaste el archivo, construiste la etiqueta correcta y cargaste la nueva imagen en kind. Si necesitas repetir el reto, detén el reenvío de la terminal C, elimina únicamente el Pod `api-demo-v2` del ejercicio y repite los pasos desde la construcción.

```bash
kubectl delete pod api-demo-v2 --ignore-not-found
```

## 15. Diagnóstico rápido

| Síntoma | Qué comprobar |
|---|---|
| `Cannot connect to the Docker daemon` | Inicia el motor de Docker y repite `docker version`. |
| Docker no encuentra el Dockerfile | Ejecuta `pwd`, `ls` y confirma que el comando termina en `.`. |
| `COPY` falla | Comprueba que existe `app/main.py` dentro del contexto de construcción. |
| `No such image` | Revisa `docker image ls manolito-api` y la etiqueta utilizada. |
| El nombre del contenedor ya existe | Revisa `docker ps -a` e identifica la instancia antes de sustituirla. |
| `curl: (7) Failed to connect` | Comprueba el estado del contenedor, sus registros, el puerto publicado y la escucha en `0.0.0.0`. |
| El contenedor aparece como `Exited` | Consulta `docker logs api-local` o `docker logs api-alt`. |
| El UID o GID devuelve `0` | Revisa `USER 10001:10001`, reconstruye la imagen y crea una instancia nueva. |
| `ErrImageNeverPull` | Comprueba el nombre del clúster, la etiqueta y `crictl images` en el nodo. |
| `kubectl wait` supera los 60 segundos | Revisa `kubectl describe pod api-demo` y los eventos del Pod. |
| `address already in use` | Selecciona un puerto local libre y actualiza la dirección de curl. |
| El reenvío dejó de responder | Comprueba que la terminal de `kubectl port-forward` sigue abierta y que el Pod permanece en ejecución. |

## 16. Limpieza del laboratorio

### Detén los reenvíos

Pulsa `Ctrl+C` en las terminales A y C que mantienen abiertos los reenvíos de puertos.

### Elimina los Pods temporales

Verifica que sigues en el contexto del laboratorio y elimina los Pods que hayas creado:

```bash
kubectl config current-context
kubectl delete pod api-demo api-demo-v2 --ignore-not-found
```

La opción `--ignore-not-found` permite ejecutar la limpieza aunque hayas omitido el reto de `v2`.

### Revisa los contenedores locales

Si completaste el paso 9, los contenedores ya quedaron eliminados. Si interrumpiste la práctica antes, comprueba cuáles permanecen:

```bash
docker ps -a --filter name=api-local
docker ps -a --filter name=api-alt
```

Para retirar únicamente las instancias del ejercicio que todavía existan, ejecuta:

```bash
for container in api-local api-alt; do
  if docker container inspect "$container" >/dev/null 2>&1; then
    docker stop "$container"
    docker rm "$container"
  fi
done
```

### Elimina las imágenes locales de forma opcional

Si deseas recuperar espacio en Docker:

```bash
docker image rm manolito-api:v1
```

Si completaste el reto, puedes eliminar también la segunda imagen:

```bash
docker image rm manolito-api:v2
```

Si Docker indica que alguna imagen sigue en uso, revisa `docker ps -a` antes de continuar.

Eliminar las imágenes de Docker en tu computadora no elimina automáticamente las copias cargadas en los nodos de kind.

### Restaura el código del ejercicio

Si realizaste el reto, cambia de nuevo el campo `version` de `v2` a `v1` en `app/main.py` para dejar el ejemplo preparado para otra ejecución.

```bash
grep "'version'" app/main.py
```

### Comprueba el estado final

```bash
kubectl get pod api-demo api-demo-v2 --ignore-not-found
docker ps -a --filter name=api-local
docker ps -a --filter name=api-alt
kubectl get nodes
```

Resultado esperado:

- No aparecen los Pods `api-demo` ni `api-demo-v2`.
- Las consultas de Docker no muestran filas de los contenedores del ejercicio.
- Los nodos del clúster continúan en estado `Ready`.

**Conserva tu clúster de kind.** Lo utilizarás durante los siguientes episodios del módulo.

## 17. Comprueba lo aprendido

Intenta responder estas preguntas antes de continuar:

1. ¿Por qué puedes eliminar un contenedor y volver a ejecutar su imagen?
2. ¿Qué revisarías si Docker muestra el contenedor activo, pero curl no recibe respuesta?
3. ¿Por qué una imagen disponible en Docker puede faltar en los nodos de kind?
4. ¿Qué parte de la orden cambia cuando proporcionas `9090` después del nombre de la imagen?
5. ¿Cómo demostraste que `v1` y `v2` pueden ejecutarse al mismo tiempo?

## Referencias oficiales

- [Referencia de Dockerfile](https://docs.docker.com/reference/dockerfile/)
- [Caché de construcción de Docker](https://docs.docker.com/build/cache/)
- [Ejecución de contenedores con Docker](https://docs.docker.com/reference/cli/docker/container/run/)
- [Carga de imágenes en kind](https://kind.sigs.k8s.io/docs/user/quick-start/#loading-an-image-into-your-cluster)
- [Imágenes y políticas de descarga en Kubernetes](https://kubernetes.io/docs/concepts/containers/images/)
- [Referencia de kubectl run](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_run/)
- [Referencia de kubectl wait](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_wait/)
- [Reenvío de puertos con kubectl](https://kubernetes.io/docs/tasks/access-application-cluster/port-forward-access-application-cluster/)

En el episodio 9 aprenderás a identificar el clúster al que estás conectado y a evitar ejecutar comandos en el entorno equivocado.
