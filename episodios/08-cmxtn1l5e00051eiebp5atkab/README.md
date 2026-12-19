# Episodio 8 · Construye y ejecuta tu primera imagen de contenedor antes de Kubernetes

**ManolitoAprende | Kubernetes | Módulo 2**

## Objetivo

Construir una imagen llamada `manolito-api:v1`, ejecutar una API de Python con Docker y cargar esa misma imagen en un clúster local de Kubernetes creado con kind.

Al finalizar, deberás obtener un estado HTTP 200 y el mismo cuerpo JSON desde dos direcciones diferentes.

| Dirección | Destino |
|---|---|
| `http://127.0.0.1:8080/` | Contenedor local de Docker |
| `http://127.0.0.1:8081/` | Pod de Kubernetes mediante port-forward |
| `http://127.0.0.1:9090/` | Contenedor del reto práctico |

Respuesta esperada en los tres casos:

```json
{"mensaje":"Hola desde ManolitoAprende","version":"v1"}
```

## 1. Conceptos fundamentales

| Concepto | Qué representa en este laboratorio |
|---|---|
| Programa | Las instrucciones almacenadas en `app/main.py`. |
| Proceso | Python ejecutando el servidor HTTP y esperando solicitudes. |
| Dockerfile | Las instrucciones para construir la imagen. |
| Imagen | Las capas del sistema de archivos y la configuración necesarias para ejecutar la API. |
| Contenedor | Una instancia de la imagen con su propio entorno de ejecución y capa de escritura. |
| Máquina virtual | Un entorno con hardware virtualizado y un sistema operativo invitado con su propio kernel. |
| Registro | Un servicio que permite almacenar y distribuir imágenes. |
| Pod | El entorno de Kubernetes que alojará nuestro contenedor. |

Los contenedores Linux convencionales comparten el kernel del sistema Linux donde se ejecutan. Los namespaces de Linux separan determinadas vistas de los procesos y la red. Los cgroups permiten administrar y limitar recursos.

En macOS y Windows, Docker Desktop normalmente proporciona ese kernel mediante un entorno Linux virtualizado.

El recorrido de nuestra aplicación será el siguiente:

```text
app/main.py + Dockerfile + build.sh
                |
           docker build
                |
        manolito-api:v1
                |
       +--------+---------+
       |                  |
   docker run         kind load
       |                  |
   api-local          Nodo de kind
       |                  |
   Python :8080       Pod api-curso
       |                  |
   Docker -p          port-forward
       |                  |
  localhost:8080     localhost:8081
```

## 2. Requisitos

Utiliza el laboratorio local preparado en el módulo anterior.

- Una terminal Bash en Linux, macOS o WSL.
- Git para clonar el repositorio.
- Docker funcionando con contenedores Linux.
- kind instalado y un clúster local existente.
- kubectl configurado para acceder al clúster.
- curl disponible.
- Puertos locales `8080`, `8081` y `9090` disponibles al comenzar.
- Acceso al registro de la imagen base si Docker necesita descargarla.

Python se ejecutará dentro del contenedor. No necesitas instalar paquetes de Python en tu computadora.

Consulta las fuentes oficiales para instrucciones de instalación y compatibilidad actualizadas:

- [Docker](https://docs.docker.com/get-started/get-docker/)
- [kind](https://kind.sigs.k8s.io/docs/user/quick-start/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [curl](https://curl.se/)
- [Git](https://git-scm.com/downloads)

## 3. Descarga los archivos del episodio

Abre el [repositorio de ManolitoAprende](https://github.com/slManuel/kubernetes) desde el enlace de la descripción del episodio.

Si todavía no lo has clonado, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/08-cmxtn1l5e00051eiebp5atkab
```

Si ya tienes el repositorio, ejecuta desde su raíz:

```bash
cd episodios/08-cmxtn1l5e00051eiebp5atkab
```

Abre el `README.md` de esta carpeta y comprueba su contenido:

```bash
ls -la
ls -la app
```

La estructura del ejercicio es:

```text
.
├── README.md
├── .dockerignore
├── Dockerfile
├── build.sh
└── app
    └── main.py
```

Ejecuta los siguientes comandos desde la carpeta que contiene el Dockerfile.

## 4. Comprueba tus herramientas

```bash
docker version
kind version
kind get clusters
kubectl version --client
curl --version
```

Comprueba que `docker version` muestra las secciones `Client` y `Server`.

En este laboratorio utilizaremos un clúster llamado `kind`. La salida esperada de `kind get clusters` incluye:

```text
kind
```

Comprueba sus nodos:

```bash
kubectl --context kind-kind get nodes
```

Los nodos deben aparecer en estado `Ready`.

**Importante:** `kind` es el nombre del clúster y `kind-kind` es el contexto de kubectl correspondiente. Si tu clúster se llama `laboratorio`, sustituye `--name kind` por `--name laboratorio` y `--context kind-kind` por `--context kind-laboratorio` en todos los comandos.

Puedes consultar los contextos disponibles con:

```bash
kubectl config get-contexts
```

Utiliza exclusivamente tu clúster de prácticas. Comprueba también que los nombres `api-local`, `api-alterna`, `api-reto` y `api-curso` estén disponibles antes de crear los recursos.

```bash
docker ps -a --filter name=api-
kubectl --context kind-kind -n default get pods
```

## 5. Conoce la API

Abre el código fuente:

```bash
cat app/main.py
```

La aplicación utiliza únicamente módulos de la biblioteca estándar de Python.

- `json` convierte el mensaje en JSON.
- `sys.argv` permite recibir el puerto como argumento.
- `BaseHTTPRequestHandler` procesa las solicitudes HTTP.
- `ThreadingHTTPServer` mantiene el servidor escuchando.

El comportamiento esperado es:

| Solicitud | Resultado |
|---|---|
| `GET /` | HTTP 200 y el mensaje JSON de ManolitoAprende |
| `GET /inexistente` | HTTP 404 |

El servidor escucha en `0.0.0.0` para aceptar conexiones IPv4 por las interfaces disponibles dentro del contenedor. Su puerto predeterminado es `8080`.

Este servidor es didáctico. La [documentación oficial de http.server](https://docs.python.org/3.12/library/http.server.html) explica sus limitaciones para producción.

## 6. Comprende el Dockerfile

```bash
cat Dockerfile
```

```dockerfile
FROM python:3.12-slim
WORKDIR /app
COPY app/main.py ./main.py
USER 10001:10001
EXPOSE 8080
ENTRYPOINT ["python", "main.py"]
CMD ["8080"]
```

| Instrucción | Función |
|---|---|
| `FROM` | Utiliza la imagen base de Python 3.12 slim. |
| `WORKDIR` | Establece `/app` como directorio de trabajo dentro de la imagen. |
| `COPY` | Copia el archivo local `app/main.py` a `/app/main.py`. |
| `USER` | Configura el UID y GID `10001` para ejecutar la aplicación sin privilegios de root. |
| `EXPOSE` | Documenta el puerto previsto de la aplicación. |
| `ENTRYPOINT` | Define Python y el archivo que se ejecutará como programa principal. |
| `CMD` | Proporciona el argumento predeterminado `8080`. |

Docker combina `ENTRYPOINT` y `CMD` para ejecutar:

```text
python main.py 8080
```

### Capas y caché

La imagen base aporta capas reutilizables con el entorno Linux y Python. La instrucción `COPY` incorpora el código de la API. Instrucciones como `CMD` y `ENTRYPOINT` establecen configuración sin añadir necesariamente archivos.

Cuando cambia `main.py`, Docker puede reutilizar los resultados anteriores que continúen siendo válidos y reconstruir los pasos afectados.

El archivo `.dockerignore` limita el contexto de construcción a los archivos necesarios para esta práctica y evita incorporar accidentalmente otros archivos locales.

## 7. Construye la imagen

Revisa el script:

```bash
cat build.sh
```

Ejecuta:

```bash
bash build.sh
```

El comando equivalente es:

```bash
docker build -t manolito-api:v1 .
```

Solo necesitas ejecutar una de las dos alternativas.

- `-t` asigna el nombre y la etiqueta.
- `manolito-api` identifica el repositorio local de la imagen.
- `v1` es la etiqueta seleccionada.
- `.` indica que el directorio actual es el contexto de construcción.

El script utiliza `set -euo pipefail` para detenerse ante errores y admite una etiqueta opcional. Por ejemplo, `bash build.sh v2` construiría una imagen etiquetada como `manolito-api:v2`.

Cambiar la etiqueta por sí solo conserva el valor `v1` escrito en el código de la API. Para este ejercicio continúa utilizando `manolito-api:v1`.

### Verifica la imagen

```bash
docker image ls manolito-api
```

Debes encontrar el repositorio `manolito-api` con la etiqueta `v1`. El identificador y el tamaño pueden variar.

Inspecciona la configuración:

```bash
docker image inspect manolito-api:v1 --format '{{.Config.User}} {{json .Config.Entrypoint}} {{json .Config.Cmd}}'
```

Salida esperada:

```text
10001:10001 ["python","main.py"] ["8080"]
```

También puedes consultar el historial de construcción:

```bash
docker image history manolito-api:v1
```

En este punto tienes una imagen disponible. Todavía no has iniciado el proceso de nuestra API.

## 8. Ejecuta la API con Docker

```bash
docker run -d --name api-local -p 127.0.0.1:8080:8080 manolito-api:v1
```

Docker devolverá el identificador del contenedor.

| Opción | Significado |
|---|---|
| `-d` | Ejecuta el contenedor en segundo plano. |
| `--name api-local` | Asigna un nombre al contenedor. |
| `-p` | Publica un puerto del contenedor en el equipo local. |
| `127.0.0.1` | Restringe la publicación a la interfaz local. |
| Primer `8080` | Puerto de tu computadora. |
| Segundo `8080` | Puerto donde escucha Python dentro del contenedor. |

```text
Tu computadora                   Contenedor
127.0.0.1:8080  ------------->  0.0.0.0:8080
```

`EXPOSE 8080` documenta el puerto. La opción `-p` establece la publicación efectiva.

### Comprueba la respuesta HTTP

Cuando el servidor haya iniciado, ejecuta:

```bash
curl -i http://127.0.0.1:8080/
```

Entre los encabezados y el cuerpo encontrarás:

```text
HTTP/1.0 200 OK
Content-Type: application/json

{"mensaje":"Hola desde ManolitoAprende","version":"v1"}
```

Se han omitido otros encabezados de la respuesta en este ejemplo.

Comprueba también una ruta inexistente:

```bash
curl -s -o /dev/null -w '%{http_code}\n' http://127.0.0.1:8080/inexistente
```

Resultado esperado:

```text
404
```

## 9. Inspecciona el contenedor y su proceso

Consulta el estado del contenedor:

```bash
docker ps --filter name=api-local
```

Busca un estado `Up` y la publicación `127.0.0.1:8080->8080/tcp`.

Consulta los registros:

```bash
docker logs api-local
```

Deberás encontrar el mensaje de inicio:

```text
API escuchando en 8080
```

También aparecerán las solicitudes HTTP realizadas, con sus códigos de respuesta. La dirección de origen y la fecha pueden variar.

### Comprueba el usuario real

```bash
docker exec api-local id
```

Busca estos identificadores:

```text
uid=10001 gid=10001
```

Pueden aparecer grupos adicionales o identificadores sin nombre asociado en `/etc/passwd`.

### Comprueba el proceso principal

```bash
docker exec api-local python -c "print(open('/proc/1/cmdline','rb').read().replace(b'\x00',b' '))"
```

Salida esperada:

```text
b'python main.py 8080 '
```

La forma de lista de `ENTRYPOINT` permite iniciar directamente Python como proceso principal. `docker exec` inicia un proceso adicional para realizar la inspección mientras la API sigue funcionando.

## 10. Sustituye CMD sin reconstruir la imagen

Crea otro contenedor utilizando la misma imagen:

```bash
docker run -d --name api-alterna -p 127.0.0.1:9090:9090 manolito-api:v1 9090
```

El argumento `9090` situado después de la imagen sustituye el valor predeterminado de `CMD`. El comando efectivo será:

```text
python main.py 9090
```

Comprueba el inicio del servidor:

```bash
docker logs api-alterna
```

Resultado esperado:

```text
API escuchando en 9090
```

Cuando haya iniciado, prueba la API:

```bash
curl -i http://127.0.0.1:9090/
```

Debes recibir HTTP 200 y el mismo JSON con versión `v1`.

Ahora tienes dos contenedores independientes creados desde una imagen común.

```bash
docker ps --filter name=api-
```

Detén y elimina únicamente el contenedor alternativo:

```bash
docker stop api-alterna
docker rm api-alterna
```

Comprueba que la imagen permanece disponible y que el primer contenedor continúa funcionando:

```bash
docker image ls manolito-api
curl -i http://127.0.0.1:8080/
```

Al eliminar `api-alterna` desaparece su capa de escritura. Las capas de la imagen siguen disponibles para crear otros contenedores.

Mantén `api-local` en ejecución para compararlo posteriormente con Kubernetes.

## 11. ¿Cómo se comparte una imagen?

Un registro permite distribuir imágenes entre equipos. `docker push` publica una imagen y `docker pull` permite descargarla.

Los siguientes comandos son plantillas conceptuales. No los ejecutes durante este laboratorio. Requieren sustituir `REGISTRO` y `USUARIO` por valores reales, disponer de permisos y autenticarse cuando corresponda.

```text
docker tag manolito-api:v1 REGISTRO/USUARIO/manolito-api:v1
docker push REGISTRO/USUARIO/manolito-api:v1
docker pull REGISTRO/USUARIO/manolito-api:v1
```

Una etiqueta como `v1` puede reasignarse si el registro lo permite. Un digest identifica contenido concreto.

Ejemplos ilustrativos:

```text
registro.example/equipo/api:v1
registro.example/equipo/api@sha256:…
```

El digest del ejemplo está abreviado. El ID local de una imagen y el digest de un manifiesto de registro son identificadores distintos.

En esta práctica transferiremos la imagen directamente a kind, sin publicar la API en un registro remoto.

## 12. Carga la imagen en kind

Docker local y los nodos de kind mantienen almacenes de imágenes separados. Que una imagen aparezca en `docker image ls` no garantiza que Kubernetes pueda ejecutarla.

Comprueba nuevamente el destino:

```bash
kind get clusters
kubectl --context kind-kind get nodes
```

Importa la imagen en los nodos del clúster:

```bash
kind load docker-image manolito-api:v1 --name kind
```

Espera a que el comando termine correctamente. kind puede indicar que está cargando la imagen o que ya está presente en los nodos.

## 13. Ejecuta la imagen dentro de Kubernetes

Crea un Pod sencillo en el Namespace `default`:

```bash
kubectl --context kind-kind -n default run api-curso --image=manolito-api:v1 --restart=Never --image-pull-policy=Never
```

Resultado esperado:

```text
pod/api-curso created
```

Las opciones utilizadas tienen funciones diferentes:

- `--image=manolito-api:v1` selecciona la imagen construida.
- `--restart=Never` establece que el contenedor no se reinicie automáticamente después de terminar.
- `--image-pull-policy=Never` obliga a utilizar la imagen disponible en el nodo y evita descargarla de un registro.

Espera un máximo de 90 segundos a que el Pod esté listo:

```bash
kubectl --context kind-kind -n default wait --for=condition=Ready pod/api-curso --timeout=90s
```

Resultado esperado:

```text
pod/api-curso condition met
```

Consulta su estado y sus registros:

```bash
kubectl --context kind-kind -n default get pod api-curso
kubectl --context kind-kind -n default logs api-curso
```

Comprueba los siguientes valores:

| Campo | Resultado esperado |
|---|---|
| NAME | `api-curso` |
| READY | `1/1` |
| STATUS | `Running` |
| Mensaje de inicio | `API escuchando en 8080` |

La prueba HTTP del siguiente paso permitirá confirmar que el servidor responde correctamente.

## 14. Accede al Pod mediante port-forward

### Terminal A

Ejecuta:

```bash
kubectl --context kind-kind -n default port-forward pod/api-curso 8081:8080
```

Espera a que aparezca una línea como:

```text
Forwarding from 127.0.0.1:8081 -> 8080
```

Mantén esta terminal abierta. El reenvío permanecerá activo mientras el comando siga ejecutándose.

El puerto local `8081` evita entrar en conflicto con `api-local`, que continúa utilizando el `8080`.

### Terminal B

Abre otra terminal Bash y realiza ambas solicitudes:

```bash
curl -i http://127.0.0.1:8080/
curl -i http://127.0.0.1:8081/
```

En ambos casos debes obtener HTTP 200 y este cuerpo:

```json
{"mensaje":"Hola desde ManolitoAprende","version":"v1"}
```

### Verificación automática de ambos entornos

Ejecuta el siguiente bloque en la terminal B:

```bash
(
  set -euo pipefail
  esperado='{"mensaje":"Hola desde ManolitoAprende","version":"v1"}'
  for puerto in 8080 8081; do
    respuesta=$(curl -sS -w '\n%{http_code}' "http://127.0.0.1:${puerto}/")
    codigo=${respuesta##*$'\n'}
    cuerpo=${respuesta%$'\n'*}
    if [[ "$codigo" != "200" || "$cuerpo" != "$esperado" ]]; then
      printf 'ERROR en el puerto %s: HTTP %s, cuerpo %s\n' "$puerto" "$codigo" "$cuerpo" >&2
      exit 1
    fi
    printf 'OK: puerto %s, HTTP %s, JSON correcto\n' "$puerto" "$codigo"
  done
  echo 'Docker y Kubernetes responden con el mismo JSON.'
)
```

Salida esperada:

```text
OK: puerto 8080, HTTP 200, JSON correcto
OK: puerto 8081, HTTP 200, JSON correcto
Docker y Kubernetes responden con el mismo JSON.
```

Has ejecutado la misma imagen en Docker y Kubernetes sin modificar el código fuente.

## 15. Diagnóstico de problemas

### Docker muestra el cliente pero no el servidor

Comprueba que Docker Desktop o el servicio de Docker esté iniciado y vuelve a ejecutar:

```bash
docker version
```

### La construcción no encuentra main.py

Verifica que estás en la carpeta correcta y que existe el archivo:

```bash
pwd
ls -l Dockerfile build.sh app/main.py
```

El punto final de `docker build` establece el contexto desde el que Docker obtiene los archivos de `COPY`.

### El puerto ya está ocupado

Consulta las publicaciones de los contenedores activos:

```bash
docker ps --format 'table {{.Names}}\t{{.Ports}}'
```

Comprueba también si hay otro proceso local utilizando el puerto. Libera únicamente los recursos que pertenezcan a tu práctica.

### curl devuelve un error de conexión

Espera a que aparezca el mensaje de inicio y revisa los registros:

```bash
docker ps -a --filter name=api-local
docker logs api-local
```

Para Kubernetes, comprueba que el Pod esté listo y que la terminal del reenvío continúe abierta:

```bash
kubectl --context kind-kind -n default get pod api-curso
kubectl --context kind-kind -n default logs api-curso
```

### El Pod muestra ErrImageNeverPull

Con la política `Never`, Kubernetes necesita encontrar la imagen en el nodo donde intenta ejecutar el Pod.

Revisa los eventos y la referencia solicitada:

```bash
kubectl --context kind-kind -n default describe pod api-curso
kubectl --context kind-kind -n default get pod api-curso -o jsonpath='{.spec.containers[0].image}{"\n"}'
docker image ls manolito-api
kind get clusters
```

La referencia esperada es `manolito-api:v1`.

Si la imagen existe en Docker pero falta en el clúster, vuelve a importarla:

```bash
kind load docker-image manolito-api:v1 --name kind
```

Si el Pod del ejercicio se creó con una etiqueta incorrecta o necesitas repetir la prueba desde cero, recréalo después de cargar la imagen correcta:

```bash
kubectl --context kind-kind -n default delete pod api-curso
kubectl --context kind-kind -n default run api-curso --image=manolito-api:v1 --restart=Never --image-pull-policy=Never
kubectl --context kind-kind -n default wait --for=condition=Ready pod/api-curso --timeout=90s
kubectl --context kind-kind -n default logs api-curso
```

Si habías iniciado un reenvío hacia el Pod anterior, vuelve a ejecutar el comando de port-forward del apartado 14.

## 16. Reto práctico

Crea un contenedor llamado `api-reto` que cumpla estas condiciones:

- Utiliza la imagen existente `manolito-api:v1`.
- Publica el puerto `9090` de tu computadora únicamente en `127.0.0.1`.
- Mantiene Python escuchando en el puerto interno `8080`.
- Conserva el código fuente y la imagen originales.
- Devuelve HTTP 200 y el JSON esperado.

Antes de comenzar, asegúrate de haber eliminado `api-alterna` en el apartado 10.

Intenta resolverlo antes de abrir la solución.

<details>
<summary>Ver solución del reto</summary>

```bash
docker run -d --name api-reto -p 127.0.0.1:9090:8080 manolito-api:v1
```

Comprueba el puerto interno:

```bash
docker logs api-reto
docker port api-reto 8080/tcp
```

Resultados esperados, respectivamente:

```text
API escuchando en 8080
127.0.0.1:9090
```

Prueba la API cuando haya iniciado:

```bash
curl -i http://127.0.0.1:9090/
```

Debes obtener HTTP 200 y el cuerpo:

```json
{"mensaje":"Hola desde ManolitoAprende","version":"v1"}
```

La publicación `9090:8080` cambia el puerto de acceso desde tu computadora y conserva el argumento predeterminado de Python.

</details>

### Compara las tres ejecuciones de Docker

| Contenedor | Puerto local | Puerto interno | Argumento adicional | Comando efectivo |
|---|---:|---:|---|---|
| `api-local` | 8080 | 8080 | Ninguno | `python main.py 8080` |
| `api-alterna` | 9090 | 9090 | `9090` | `python main.py 9090` |
| `api-reto` | 9090 | 8080 | Ninguno | `python main.py 8080` |

`api-alterna` y `api-reto` utilizan el mismo puerto local en momentos diferentes.

**Criterio de éxito:** puedes acceder a `http://127.0.0.1:9090/`, recibir HTTP 200 con versión `v1` y demostrar mediante los registros que el servidor sigue escuchando internamente en `8080`.

## 17. Limpia el laboratorio

En la terminal A, presiona `Ctrl+C` para detener el reenvío de puertos.

Elimina el Pod creado durante el ejercicio:

```bash
kubectl --context kind-kind -n default delete pod api-curso
```

Elimina el contenedor local:

```bash
docker rm -f api-local
```

Si realizaste el reto, elimina también su contenedor:

```bash
docker rm -f api-reto
```

Si omitiste la eliminación de `api-alterna` en el apartado 10 y todavía existe, ejecuta:

```bash
docker rm -f api-alterna
```

Opcionalmente, elimina la imagen local:

```bash
docker image rm manolito-api:v1
```

Si construiste la etiqueta opcional `v2`, también puedes eliminarla:

```bash
docker image rm manolito-api:v2
```

Comprueba el resultado:

```bash
docker ps -a --filter name=api-
kubectl --context kind-kind -n default get pods
kubectl --context kind-kind get nodes
```

Los contenedores del ejercicio y el Pod `api-curso` deben haber desaparecido. Los nodos del clúster deben continuar en estado `Ready`.

La copia importada en kind permanece en los nodos aunque elimines la imagen de Docker local. Conserva el clúster para los siguientes episodios.

## 18. Lista de comprobación

- [ ] Construí `manolito-api:v1` mediante `bash build.sh`.
- [ ] Inspeccioné `USER`, `ENTRYPOINT` y `CMD`.
- [ ] Obtuve HTTP 200 en la ruta raíz y HTTP 404 en una ruta inexistente.
- [ ] Comprobé que Python se ejecuta con UID y GID `10001`.
- [ ] Identifiqué el proceso principal del contenedor.
- [ ] Sustituí `CMD` sin reconstruir la imagen.
- [ ] Importé la imagen en kind.
- [ ] Ejecuté el Pod con la política de descarga `Never`.
- [ ] Comparé las respuestas HTTP de Docker y Kubernetes.
- [ ] Resolví el reto utilizando la publicación `9090:8080`.
- [ ] Eliminé los recursos del ejercicio y conservé el clúster.

## 19. Preguntas de repaso

1. ¿Por qué puedes eliminar un contenedor y volver a ejecutar su imagen sin reconstruirla?
2. ¿Qué cambiarías para acceder a la API desde el puerto 9090 sin modificar el código ni el puerto interno?
3. ¿Por qué podría fallar un Pod si la imagen ya existe en el Docker de tu computadora?

## Referencias oficiales

- [Conceptos de imágenes de Docker](https://docs.docker.com/get-started/docker-concepts/the-basics/what-is-an-image/)
- [Referencia del Dockerfile](https://docs.docker.com/reference/dockerfile/)
- [Contexto de construcción y .dockerignore](https://docs.docker.com/build/concepts/context/)
- [Ejecución de contenedores con Docker](https://docs.docker.com/reference/cli/docker/container/run/)
- [Carga de imágenes en kind](https://kind.sigs.k8s.io/docs/user/quick-start/#loading-an-image-into-your-cluster)
- [Imágenes y políticas de descarga en Kubernetes](https://kubernetes.io/docs/concepts/containers/images/)
- [Referencia de kubectl run](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_run/)
- [Referencia de kubectl port-forward](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_port-forward/)

En el episodio 9 aprenderás a identificar los contextos de kubeconfig para comprobar a qué clúster envías tus comandos.
