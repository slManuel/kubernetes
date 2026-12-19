# Episodio 12 — Crea tu primer Pod con kubectl run y comprueba cómo acceder a NGINX

### Antes de empezar · elige una sola ruta

Sigue con el entorno del [episodio 5](../05-montaje-de-entorno-local-kubernetes-pa/README.md). No necesitas instalar las dos herramientas.

| Herramienta | Perfil o clúster | Contexto de kubectl | Consulta local |
|---|---|---|---|
| Minikube | `laboratorio` | `laboratorio` | `minikube status -p laboratorio` |
| kind | `laboratorio` | `kind-laboratorio` | `kind get clusters` |

Ejecuta `kubectl config get-contexts` y `kubectl config current-context`. Si el destino no es el laboratorio que reconoces, detente. No ejecutes prácticas contra producción. Comprueba la configuración antes de seleccionar el contexto de tu ruta con `kubectl config use-context laboratorio` o `kubectl config use-context kind-laboratorio`. A partir de aquí los comandos de kubectl son comunes.


**Curso Kubernetes · Módulo 2 · ManolitoAprende**

En este laboratorio crearás un Pod llamado `web` con un único contenedor NGINX. Observarás su arranque, inspeccionarás su configuración y comprobarás por qué un Pod puede estar en `Running` y seguir siendo inaccesible desde tu navegador.

## Objetivos

Al finalizar podrás:

- Crear un Pod de forma imperativa con `kubectl run`.
- Interpretar los estados del Pod durante su arranque.
- Consultar su configuración, eventos y registros.
- Ejecutar comandos dentro del contenedor.
- Obtener una respuesta `HTTP/1.1 200 OK` mediante `kubectl port-forward`.
- Demostrar que declarar `containerPort` por sí solo no publica la aplicación.
- Eliminar el Pod y verificar su desaparición.

## 1. Requisitos y preparación

Necesitas:

- Un clúster Kubernetes de laboratorio funcionando, Minikube o kind.
- `kubectl` instalado y configurado para acceder al clúster.
- Permisos para consultar nodos, administrar Pods en `default`, consultar Services y utilizar `logs`, `exec` y `port-forward`.
- Acceso desde el nodo a la imagen `nginx:1.27.4`, o la imagen disponible localmente en el nodo.
- `curl`, un navegador y dos terminales abiertas en el mismo equipo.
- Los puertos locales `8080` y `9090` disponibles para las pruebas.

En Windows PowerShell, si `curl` corresponde a un alias, utiliza `curl.exe` en los comandos del laboratorio.

### Obtener el material del episodio

Abre el [repositorio oficial del curso](https://github.com/slManuel/kubernetes) desde el enlace de la descripción del video. Si todavía no lo tienes descargado, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/12-cmxsjssf1000b1e5z7xhrly3u
```

Sigue las instrucciones de este `README.md`. En este episodio trabajarás directamente con comandos imperativos. La creación del manifiesto YAML corresponde al episodio 13.

### Organización de las terminales

| Terminal | Función |
|---|---|
| A | Mantener la observación de Pods y posteriormente el reenvío de puertos. |
| B | Crear el Pod, inspeccionarlo, enviar solicitudes HTTP y realizar la limpieza. |

## 2. Confirma el contexto del laboratorio

**Terminales A y B**

Ejecuta en ambas terminales:

```bash
kubectl config current-context
```

Compara el resultado de ambas terminales con la tabla inicial. Si el destino no coincide, no crees recursos.

Vuelve a verificar el contexto en ambas terminales antes de continuar.

**Terminal B**

Comprueba que el clúster responde:

```bash
kubectl get nodes
```

Salida ilustrativa:

```text
NAME       STATUS   ROLES           AGE   VERSION
laboratorio   Ready    control-plane   ...   ...
```

Debe existir un nodo disponible en estado `Ready`. Si recibes un error de conexión, resuelve primero el acceso al clúster.

## 3. Comprueba el Namespace

**Terminal B**

Todos los recursos del ejercicio utilizarán explícitamente el Namespace `default`.

```bash
kubectl get pods -n default
```

En un entorno vacío podrías obtener:

```text
No resources found in default namespace.
```

Si aparecen otros Pods, comprueba que ninguno se llama `web`.

> Si ya existe un Pod llamado `web`, identifica a quién pertenece antes de continuar. Evita eliminar recursos ajenos. Para reproducir exactamente el ejercicio, utiliza un laboratorio donde ese nombre esté disponible.

## 4. Observa los cambios en tiempo real

**Terminal A**

```bash
kubectl get pods -n default --watch
```

La opción `--watch` mantiene abierta la observación y muestra los cambios de los Pods del Namespace.

Deja esta terminal funcionando y pasa a la terminal B.

## 5. Crea tu primer Pod

**Terminal B**

```bash
kubectl run web --image=nginx:1.27.4 --port=80 -n default
```

### ¿Qué significa cada argumento?

| Argumento | Función |
|---|---|
| `kubectl` | Cliente que se comunica con la API de Kubernetes. |
| `run` | Solicita la creación de un Pod. |
| `web` | Nombre del Pod dentro del Namespace. |
| `--image=nginx:1.27.4` | Selecciona la imagen oficial de NGINX con una etiqueta de versión concreta. |
| `--port=80` | Declara `containerPort: 80` en la definición del contenedor. |
| `-n default` | Indica el Namespace donde se creará el recurso. |

Salida esperada:

```text
pod/web created
```

La API ha aceptado la creación del recurso. El contenedor todavía podría estar preparándose.

Si repites el comando mientras exista el Pod, recibirás un error `AlreadyExists`, porque dos Pods del mismo Namespace no pueden compartir el nombre.

### ¿Por qué utilizar una imagen versionada?

La etiqueta `1.27.4` identifica la versión elegida para este ejercicio y facilita comparar resultados. Una etiqueta como `latest` puede apuntar a versiones diferentes con el tiempo.

Las etiquetas también pueden cambiar. Cuando necesites identificar exactamente el mismo contenido, puedes utilizar el digest de la imagen.

### ¿Qué hace realmente --port=80?

NGINX ya viene configurado en esta imagen para escuchar solicitudes HTTP en el puerto `80`.

El argumento `--port=80` registra ese puerto en la definición del contenedor. Por sí solo:

- No inicia un servidor HTTP.
- No modifica la configuración de NGINX.
- No reserva un puerto del nodo.
- No crea un Service.
- No abre el puerto `8080` de tu equipo.

Lo comprobaremos experimentalmente durante el laboratorio.

## 6. Observa el ciclo de arranque

**Terminal A**

Observa cómo evoluciona el Pod. Una secuencia posible es:

```text
NAME   READY   STATUS              RESTARTS   AGE
web    0/1     Pending             0          0s
web    0/1     ContainerCreating   0          1s
web    1/1     Running             0          5s
```

Los tiempos son ilustrativos. Algunos estados pueden pasar demasiado rápido para que llegues a verlos.

| Estado observado | Interpretación |
|---|---|
| `Pending` | Kubernetes ha aceptado el Pod y todavía está completando su preparación. |
| `ContainerCreating` | El nodo está preparando el contenedor, su imagen o su entorno de ejecución. |
| `Running` | En este ejercicio, el contenedor de NGINX ha comenzado a ejecutarse. |

`ContainerCreating` es una indicación que puede mostrar `kubectl` en la columna `STATUS`. Durante ese proceso, la fase del Pod puede continuar siendo `Pending`.

Cuando aparezca `1/1 Running`, presiona **Ctrl+C** en la terminal A para detener la observación.

Consulta el Pod individualmente:

```bash
kubectl get pod web -n default
```

Salida esperada:

```text
NAME   READY   STATUS    RESTARTS   AGE
web    1/1     Running   0          30s
```

### Aprende a leer las columnas

| Columna | Significado |
|---|---|
| `NAME` | Nombre del Pod. |
| `READY` | Contenedores preparados respecto al total. |
| `STATUS` | Situación que muestra kubectl para el Pod. |
| `RESTARTS` | Reinicios registrados de los contenedores. |
| `AGE` | Tiempo transcurrido desde la creación. |

**Importante:** este Pod carece de una comprobación HTTP de disponibilidad configurada. Ver `1/1 Running` todavía no demuestra que la página responda correctamente. Necesitamos realizar una solicitud HTTP real.

## 7. Inspecciona el Pod con describe

**Terminal B**

```bash
kubectl describe pod web -n default
```

Localiza las secciones `Name`, `Namespace`, `Node`, `Status`, `Containers` y `Events`.

### Comprueba la imagen y el puerto

Dentro de `Containers` encontrarás información similar a esta:

```text
Containers:
  web:
    Image:          nginx:1.27.4
    Port:           80/TCP
    Host Port:      0/TCP
    State:          Running
    Ready:          True
```

Comprueba que:

- `Image` contiene `nginx:1.27.4`.
- `Port` muestra `80/TCP`.
- `Host Port` indica que no se ha solicitado reservar un puerto del nodo. Puede aparecer como `0/TCP`, según la versión de kubectl.

### Reconstruye el arranque mediante Events

Busca la sección `Events` al final de la salida.

```text
Events:
  Type     Reason      Age
  Normal   Scheduled   50s
  Normal   Pulling     49s
  Normal   Pulled      45s
  Normal   Created     45s
  Normal   Started     44s
```

| Evento | Qué ocurrió |
|---|---|
| `Scheduled` | El Pod fue asignado a un nodo. |
| `Pulling` | Comenzó la descarga de la imagen. |
| `Pulled` | La imagen quedó disponible en el nodo. |
| `Created` | Se creó el contenedor. |
| `Started` | Se inició el contenedor. |

Los eventos disponibles y sus mensajes pueden variar. Por ejemplo, el nodo podría tener la imagen descargada previamente.

### Si el Pod permanece en Pending

Antes de eliminarlo, vuelve a ejecutar:

```bash
kubectl describe pod web -n default
```

Revisa el mensaje completo de cada evento, especialmente si encuentras:

- `FailedScheduling`, que indica dificultades para asignar el Pod a un nodo.
- `ErrImagePull` o `ImagePullBackOff`, que indican problemas relacionados con la obtención de la imagen.

Comprueba el nombre `nginx`, la etiqueta `1.27.4` y la conectividad del nodo con el registro de imágenes.

## 8. Consulta los registros de NGINX

**Terminal B**

```bash
kubectl logs web -n default
```

Podrías encontrar mensajes similares a estos:

```text
/docker-entrypoint.sh: Configuration complete; ready for start up
... [notice] ... using the "epoll" event method
... [notice] ... start worker processes
```

`kubectl logs` recupera los registros que el contenedor escribe en sus flujos de salida estándar y de error estándar.

Los eventos de `describe` permiten investigar cómo Kubernetes preparó el Pod. Los registros de `logs` permiten observar lo que comunica la aplicación.

Todavía no hemos enviado nuestras solicitudes HTTP, por lo que es normal que aún no aparezcan registros de esas visitas.

## 9. Ejecuta comandos dentro del contenedor

**Terminal B**

Consulta la versión instalada de NGINX:

```bash
kubectl exec -n default web -- nginx -v
```

Resultado esperado:

```text
nginx version: nginx/1.27.4
```

Los dos guiones `--` separan los argumentos de `kubectl` del comando que se ejecutará dentro del contenedor.

- `kubectl exec -n default web` identifica la operación y el Pod de destino.
- `nginx -v` es el comando que se ejecuta dentro del contenedor.

### Abre una sesión interactiva

```bash
kubectl exec -it -n default web -- sh
```

La opción `-i` mantiene abierta la entrada estándar y `-t` asigna una terminal interactiva. Esta imagen incluye `sh`, aunque algunas imágenes minimalistas carecen de un intérprete de comandos.

Una vez dentro del contenedor, ejecuta:

```sh
ls /usr/share/nginx/html
```

Salida esperada:

```text
50x.html  index.html
```

Consulta las primeras cinco líneas de la página de bienvenida:

```sh
head -n 5 /usr/share/nginx/html/index.html
```

Resultado esperado:

```html
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
<style>
```

Cierra la sesión interactiva:

```sh
exit
```

Ya desde la terminal de tu equipo, comprueba nuevamente el Pod:

```bash
kubectl get pod web -n default
```

El Pod debe continuar en `1/1 Running`, con el mismo contador de reinicios. `exit` cerró únicamente el proceso `sh` iniciado mediante `exec`.

## 10. Comprueba que containerPort no publica la aplicación

**Terminal B**

Antes de activar cualquier reenvío, ejecuta:

```bash
curl -I http://127.0.0.1:8080
```

Con el puerto local `8080` libre, el resultado esperado es un error de conexión similar a este:

```text
curl: (7) Failed to connect to 127.0.0.1 port 8080
```

**Este error forma parte del experimento.** NGINX está funcionando dentro del Pod, pero todavía no existe una conexión desde el puerto local `8080` hacia el puerto `80` del contenedor.

Si obtienes una respuesta HTTP antes de activar el reenvío, comprueba si otro proceso local está utilizando ese puerto. Puedes realizar el experimento con `8081`, sustituyendo `8080` en todas las comprobaciones correspondientes.

Consulta los Services existentes:

```bash
kubectl get services -n default
```

En un laboratorio limpio podrías encontrar:

```text
NAME         TYPE        CLUSTER-IP   EXTERNAL-IP   PORT(S)
kubernetes   ClusterIP   ...          <none>        443/TCP
```

La lista depende de tu entorno. El comando `kubectl run` utilizado en este ejercicio no ha creado ningún Service para `web`.

## 11. Accede a NGINX mediante port-forward

**Terminal A**

```bash
kubectl port-forward -n default pod/web 8080:80
```

Salida esperada:

```text
Forwarding from 127.0.0.1:8080 -> 80
Forwarding from [::1]:8080 -> 80
```

La línea correspondiente a IPv6 puede variar según el equipo.

### Entiende el recorrido

```text
Navegador o curl
       |
       v
127.0.0.1:8080
       |
       v
kubectl port-forward
       |
       v
API de Kubernetes y nodo
       |
       v
Pod web -> NGINX :80
```

| Fragmento | Significado |
|---|---|
| `port-forward` | Establece un reenvío temporal de tráfico. |
| `-n default` | Selecciona el Namespace del Pod. |
| `pod/web` | Identifica el Pod de destino. |
| `8080` | Puerto local de tu equipo. |
| `80` | Puerto de destino dentro del Pod donde escucha NGINX. |

**Mantén abierta la terminal A.** El reenvío depende de que este proceso continúe activo.

Si aparece `address already in use`, utiliza otro puerto local disponible:

```bash
kubectl port-forward -n default pod/web 8081:80
```

En ese caso, utiliza `http://127.0.0.1:8081` para las siguientes pruebas. El puerto de destino permanece en `80`.

## 12. Obtén tu primera respuesta HTTP 200

**Terminal B**

Repite exactamente la solicitud que anteriormente falló:

```bash
curl -I http://127.0.0.1:8080
```

Resultado esperado, con algunas cabeceras abreviadas:

```http
HTTP/1.1 200 OK
Server: nginx/1.27.4
Content-Type: text/html
Connection: keep-alive
```

La opción `-I` utiliza una petición HTTP `HEAD` para solicitar las cabeceras de la respuesta.

En la terminal A también podrías observar:

```text
Handling connection for 8080
```

### Abre la página en el navegador

Visita [http://127.0.0.1:8080](http://127.0.0.1:8080).

Deberías visualizar el mensaje:

```text
Welcome to nginx!
```

El navegador realiza una solicitud `GET` y recibe el contenido del archivo `index.html` que inspeccionaste mediante `exec`.

### Encuentra tus solicitudes en los registros

En la terminal B, ejecuta:

```bash
kubectl logs web -n default --tail=10
```

Busca líneas similares a estas:

```text
... "HEAD / HTTP/1.1" 200 0 ...
... "GET / HTTP/1.1" 200 ...
```

Los registros pueden incluir solicitudes adicionales del navegador. Si la página estaba almacenada en caché, recárgala para generar una nueva solicitud.

Ahora tienes dos evidencias del funcionamiento de la aplicación:

1. El cliente recibió una respuesta HTTP `200`.
2. NGINX registró la solicitud recibida.

## 13. Demuestra qué hizo posible el acceso

**Terminal A**

Presiona **Ctrl+C** para detener `port-forward`.

**Terminal B**

Repite la solicitud:

```bash
curl -I http://127.0.0.1:8080
```

Vuelve a esperarse un error de conexión:

```text
curl: (7) Failed to connect to 127.0.0.1 port 8080
```

Comprueba que el Pod continúa funcionando:

```bash
kubectl get pod web -n default
```

Resultado ilustrativo:

```text
NAME   READY   STATUS    RESTARTS   AGE
web    1/1     Running   0          6m
```

Puedes confirmar que el puerto continúa declarado mediante:

```bash
kubectl describe pod web -n default
```

### Compara los tres resultados

| Momento | Pod | containerPort | Reenvío local | Resultado de curl |
|---|---|---|---|---|
| Antes del reenvío | Running | 80/TCP | Inactivo | Error de conexión |
| Durante el reenvío | Running | 80/TCP | 8080 → 80 | HTTP 200 |
| Después de detenerlo | Running | 80/TCP | Inactivo | Error de conexión |

El Pod, la aplicación y la declaración del puerto permanecieron iguales. La variable que cambió fue el reenvío temporal.

**Conclusión:** `containerPort` describe un puerto del contenedor. `kubectl port-forward` establece el camino temporal desde tu equipo hasta el puerto donde escucha NGINX. Al indicar un puerto de destino numérico, el reenvío puede dirigirse al puerto real de la aplicación incluso si este no figura en `containerPort`.

## 14. Reto práctico — Accede mediante el puerto 9090

Sin modificar ni recrear el Pod `web`, establece un nuevo reenvío desde el puerto local `9090` hacia NGINX.

Intenta resolverlo antes de consultar la solución.

### Criterios de éxito

- Conservas el mismo Pod `web` en `default`.
- Utilizas el puerto local `9090` y mantienes el destino `80`.
- Obtienes `HTTP/1.1 200 OK`.
- Identificas una nueva petición `HEAD` con código `200` en los registros.

<details>
<summary>Mostrar solución</summary>

**Terminal A**

```bash
kubectl port-forward -n default pod/web 9090:80
```

Espera a que aparezca:

```text
Forwarding from 127.0.0.1:9090 -> 80
```

**Terminal B**

```bash
curl -I http://127.0.0.1:9090
```

Resultado esperado:

```http
HTTP/1.1 200 OK
```

Consulta las últimas cinco líneas de los registros:

```bash
kubectl logs web -n default --tail=5
```

Identifica la solicitud más reciente por su hora y método:

```text
... "HEAD / HTTP/1.1" 200 0 ...
```

Cuando termines, presiona **Ctrl+C** en la terminal A para cerrar el reenvío.

</details>

## 15. Limpieza del laboratorio

Comprueba que has detenido todos los procesos `port-forward` del ejercicio mediante **Ctrl+C**.

**Terminal B**

Elimina únicamente el Pod que creaste durante esta práctica:

```bash
kubectl delete pod web -n default
```

Espera la confirmación:

```text
pod "web" deleted
```

Verifica la eliminación consultando exactamente el mismo recurso:

```bash
kubectl get pod web -n default
```

Resultado esperado:

```text
Error from server (NotFound): pods "web" not found
```

En esta comprobación, `NotFound` confirma que la limpieza se completó correctamente.

El Pod fue creado directamente con `kubectl run`. No existe un controlador del ejercicio encargado de generar automáticamente un reemplazo.

Conserva el Namespace `default`, el Service `kubernetes` y cualquier otro recurso preexistente.

## 16. Comprobación final

Marca cada resultado que hayas conseguido durante la práctica:

- [ ] Confirmé el contexto correcto en ambas terminales.
- [ ] Comprobé que el clúster tiene un nodo `Ready`.
- [ ] Creé `web` con la imagen `nginx:1.27.4` en `default`.
- [ ] Observé el Pod hasta alcanzar `1/1 Running`.
- [ ] Identifiqué `80/TCP` y los eventos de arranque mediante `describe`.
- [ ] Consulté los registros iniciales de NGINX.
- [ ] Verifiqué la versión `nginx/1.27.4` mediante `exec`.
- [ ] Localicé `/usr/share/nginx/html/index.html`.
- [ ] Comprobé el error de conexión antes del reenvío.
- [ ] Obtuve HTTP `200` mediante `8080:80`.
- [ ] Encontré las solicitudes `HEAD` y `GET` en los registros.
- [ ] Demostré que detener el reenvío interrumpe el acceso local mientras el Pod sigue ejecutándose.
- [ ] Completé el reto con `9090:80`.
- [ ] Eliminé el Pod y confirmé el resultado `NotFound`.

## Preguntas de repaso

1. ¿Por qué un Pod en `Running` puede seguir siendo inaccesible desde tu navegador?
2. ¿Qué información revisarías en `kubectl describe pod` si el Pod permanece en `Pending`?
3. ¿Qué diferencia existe entre `containerPort` y el puerto local de `port-forward`?
4. ¿Cómo demostrarías que el reenvío funciona sin depender de la declaración de `containerPort`?
5. ¿Por qué cerrar la sesión `sh` iniciada con `exec` permite que NGINX continúe ejecutándose?

## Documentación oficial

- [Pods](https://kubernetes.io/docs/concepts/workloads/pods/)
- [Ciclo de vida de un Pod](https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/)
- [Referencia de kubectl run](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_run/)
- [Referencia de kubectl get](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_get/)
- [Referencia de kubectl describe](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_describe/)
- [Referencia de kubectl logs](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_logs/)
- [Referencia de kubectl exec](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_exec/)
- [Referencia de kubectl port-forward](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_port-forward/)
- [Referencia de kubectl delete](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_delete/)
- [Imagen oficial de NGINX](https://hub.docker.com/_/nginx)

---

**Próximo episodio:** recuperaremos la orden `kubectl run` utilizada en esta práctica para aprender a generar nuestro primer manifiesto YAML de un Pod.
