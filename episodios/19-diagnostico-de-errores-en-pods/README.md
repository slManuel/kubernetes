# Episodio 19 — Troubleshooting de Pods en Kubernetes

### Antes de empezar · elige una sola ruta

Sigue con el entorno del [episodio 5](../05-montaje-de-entorno-local-kubernetes-pa/README.md). No necesitas instalar las dos herramientas.

| Herramienta | Perfil o clúster | Contexto de kubectl | Consulta local |
|---|---|---|---|
| Minikube | `laboratorio` | `laboratorio` | `minikube status -p laboratorio` |
| kind | `laboratorio` | `kind-laboratorio` | `kind get clusters` |

Ejecuta `kubectl config get-contexts` y `kubectl config current-context`. Si el destino no es el laboratorio que reconoces, detente. No ejecutes prácticas contra producción. Comprueba la configuración antes de seleccionar el contexto de tu ruta con `kubectl config use-context laboratorio` o `kubectl config use-context kind-laboratorio`. A partir de aquí los comandos de kubectl son comunes.


**Curso Kubernetes · Módulo 2 · ManolitoAprende**

## Objetivo

Diagnosticar y recuperar un Pod que presenta dos fallos diferentes. Primero provocaremos un error de descarga de imagen y después un fallo de ejecución del proceso principal.

Al finalizar, deberás demostrar que el Pod `web` permanece en `Running`, muestra `READY 1/1`, mantiene estable su contador de reinicios y responde por HTTP con el texto `Aplicacion recuperada`.

## 1. Requisitos y archivos

Necesitas:

- Un clúster Kubernetes de laboratorio operativo, Minikube o kind.
- `kubectl` instalado y configurado para acceder al clúster.
- Un nodo disponible para ejecutar el Pod y con acceso al registro de imágenes de Docker Hub.
- Permisos para administrar el Namespace del laboratorio, crear y eliminar Pods, consultar eventos y registros y ejecutar comandos dentro del contenedor.
- Git y un editor de texto para modificar el manifiesto.

Abre el [repositorio oficial del curso](https://github.com/slManuel/kubernetes) desde el enlace de la descripción del episodio y localiza este README.

Si todavía no tienes el repositorio en tu equipo, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/19-diagnostico-de-errores-en-pods
```

Si ya lo tienes clonado, entra en la carpeta del episodio desde la raíz del repositorio:

```bash
git pull --ff-only
cd episodios/19-diagnostico-de-errores-en-pods
```

Trabajaremos con un único manifiesto, `pod.yaml`. Lo modificarás durante las distintas fases del ejercicio.

> **Importante:** el archivo inicial contiene una etiqueta de imagen deliberadamente inexistente. El primer fallo forma parte del laboratorio. Ejecuta los comandos por etapas y conserva las evidencias antes de recrear el Pod.

## 2. Comprueba el contexto y los nodos

```bash
kubectl config current-context
kubectl get nodes
```

Ejemplo de salida en Minikube:

```text
laboratorio

NAME       STATUS   ROLES
laboratorio   Ready    control-plane
```

Confirma que el contexto corresponde a tu laboratorio y que tienes un nodo `Ready` donde se pueda programar el Pod. Si el contexto es incorrecto o el nodo está en `NotReady`, corrige el entorno antes de continuar.

## 3. Crea un Namespace exclusivo

```bash
kubectl create namespace lab-pods
kubectl get namespace lab-pods
```

Resultado esperado:

```text
namespace/lab-pods created
NAME       STATUS   AGE
lab-pods   Active   ...
```

Si aparece `AlreadyExists`, realiza una inspección inicial:

```bash
kubectl get all -n lab-pods
```

Esta consulta no enumera todos los tipos de recursos posibles. Si no puedes confirmar que el Namespace es exclusivo de esta práctica, utiliza otro nombre y sustitúyelo tanto en `metadata.namespace` de `pod.yaml` como en todos los comandos del ejercicio.

No elimines un Namespace compartido.

## 4. Examina el manifiesto inicial

Abre `pod.yaml` en tu editor. Encontrarás esta definición:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: web
  namespace: lab-pods
spec:
  restartPolicy: Always
  containers:
    - name: app
      image: busybox:etiqueta-inexistente-ep19
      imagePullPolicy: Always
      command: ["sh", "-c"]
      args:
        - |
          echo 'Aplicacion recuperada' > /tmp/index.html
          exec httpd -f -p 8080 -h /tmp
```

| Campo | Función en el laboratorio |
|---|---|
| `metadata.name` | Identifica el Pod `web`. |
| `metadata.namespace` | Aísla el ejercicio en `lab-pods`. |
| `containers[0].name` | Identifica el único contenedor, `app`. |
| `restartPolicy: Always` | Solicita reiniciar el contenedor cuando termina su proceso. |
| `imagePullPolicy: Always` | Hace que el kubelet consulte al registro para resolver la imagen en cada arranque. Puede reutilizar capas locales. |
| `command` | Ejecuta el intérprete `sh` con la opción `-c`. |
| `args` | Contiene las instrucciones de arranque del servidor HTTP. |

La aplicación debería escribir un archivo en `/tmp/index.html` y ejecutar el servidor HTTP de BusyBox en el puerto `8080`. La opción `-f` mantiene el servidor en primer plano y `exec` reemplaza al intérprete por el servidor como proceso principal.

Por ahora, la etiqueta inexistente impedirá ejecutar estas instrucciones.

## 5. Primer fallo — ErrImagePull e ImagePullBackOff

### 5.1. Crea el Pod

```bash
kubectl apply -f pod.yaml
```

Resultado esperado:

```text
pod/web created
```

La API de Kubernetes ha registrado el recurso. El nodo todavía debe resolver la referencia de imagen y preparar el contenedor.

### 5.2. Observa los cambios de estado

```bash
kubectl get pod web -n lab-pods --watch
```

Ejemplo de las transiciones que puedes observar:

```text
NAME   READY   STATUS              RESTARTS   AGE
web    0/1     ContainerCreating   0          ...
web    0/1     ErrImagePull        0          ...
web    0/1     ImagePullBackOff    0          ...
```

Pulsa `Ctrl+C` para detener el seguimiento. El Pod seguirá existiendo.

Algunas transiciones son breves y pueden pasar inadvertidas.

- `ErrImagePull` indica que falló un intento de obtener la imagen.
- `ImagePullBackOff` indica que Kubernetes está esperando antes del siguiente intento de descarga.
- `RESTARTS 0` es coherente con un proceso que todavía no ha conseguido arrancar.

El mecanismo de espera progresiva, conocido como *backoff*, evita repetir indefinidamente los intentos a máxima velocidad.

### 5.3. Compara la fase del Pod con el estado del contenedor

Consulta la fase del Pod:

```bash
kubectl get pod web -n lab-pods -o jsonpath='{.status.phase}{"\n"}'
```

Resultado esperado durante el fallo:

```text
Pending
```

Consulta el motivo de espera del contenedor:

```bash
kubectl get pod web -n lab-pods -o jsonpath='{.status.containerStatuses[0].state.waiting.reason}{"\n"}'
```

Ejemplo de resultado:

```text
ImagePullBackOff
```

La columna `STATUS` que presenta `kubectl get` puede mostrar el motivo de espera del contenedor mientras la fase general del Pod continúa siendo `Pending`.

El índice `[0]` corresponde a `app`, porque este Pod tiene un único contenedor.

### 5.4. Investiga con describe

```bash
kubectl describe pod web -n lab-pods
```

Localiza la sección `Containers` y revisa estos campos:

```text
Containers:
  app:
    Image:          busybox:etiqueta-inexistente-ep19
    State:          Waiting
      Reason:       ImagePullBackOff
    Ready:          False
    Restart Count:  0
```

Después busca la sección `Events`. Puedes encontrar mensajes similares a los siguientes extractos:

```text
Normal   Pulling   Pulling image "busybox:etiqueta-inexistente-ep19"
Warning  Failed    Failed to pull image "busybox:etiqueta-inexistente-ep19"
Warning  Failed    Error: ErrImagePull
Normal   BackOff   Back-off pulling image "busybox:etiqueta-inexistente-ep19"
Warning  Failed    Error: ImagePullBackOff
```

Lee el mensaje completo del evento `Failed`. Busca expresiones como `not found` o `manifest unknown` asociadas a la etiqueta inventada.

| Evidencia en el mensaje | Qué investigar |
|---|---|
| `not found` o `manifest unknown` | Nombre del repositorio y etiqueta solicitada. |
| `unauthorized` | Autenticación, permisos y credenciales del registro. |
| `i/o timeout` | Conectividad desde el nodo hacia el registro. |

El texto exacto depende del registro y del runtime. Si encuentras un problema de autenticación o conectividad, resuélvelo antes de atribuir el fallo a la etiqueta.

### 5.5. Consulta los eventos directamente

```bash
kubectl get events -n lab-pods --field-selector involvedObject.kind=Pod,involvedObject.name=web --sort-by=.metadata.creationTimestamp
```

Busca la secuencia `Pulling`, `Failed` y `BackOff`.

Los eventos tienen una conservación limitada y pueden agrupar varias ocurrencias. El orden por fecha de creación del evento agrupado puede diferir del orden de sus últimas repeticiones.

### 5.6. Intenta recuperar los logs

```bash
kubectl logs web -c app -n lab-pods
```

En esta etapa es normal recibir un error parecido a este:

```text
Error from server (BadRequest): container "app" in pod "web" is waiting to start: trying and failing to pull image
```

El proceso de la aplicación todavía no ha ejecutado instrucciones. Los eventos del nodo son la principal evidencia para investigar este fallo.

## 6. Corrige la imagen y verifica el arranque

### 6.1. Comprueba la hipótesis sobre el Pod existente

Actualiza temporalmente la imagen del contenedor `app`:

```bash
kubectl set image pod/web app=busybox:1.36.1 -n lab-pods
```

Resultado esperado:

```text
pod/web image updated
```

Observa la recuperación:

```bash
kubectl get pod web -n lab-pods --watch
```

Cuando aparezca `1/1 Running`, pulsa `Ctrl+C`.

```bash
kubectl describe pod web -n lab-pods
kubectl get pod web -n lab-pods
```

Busca eventos posteriores que indiquen `Pulled`, `Created` y `Started`.

Ejemplo de estado recuperado:

```text
NAME   READY   STATUS    RESTARTS   AGE
web    1/1     Running   0          ...
```

Los errores anteriores pueden seguir visibles en los eventos. Comprueba la imagen efectiva y el estado actual.

### 6.2. Guarda la corrección en el manifiesto

`kubectl set image` modificó el recurso del clúster. El archivo local todavía contiene la referencia equivocada.

En `pod.yaml`, sustituye esta línea:

```yaml
      image: busybox:etiqueta-inexistente-ep19
```

Por esta:

```yaml
      image: busybox:1.36.1
```

Guarda el archivo y aplícalo:

```bash
kubectl apply -f pod.yaml
kubectl get pod web -n lab-pods -o jsonpath='{.spec.containers[0].image}{"\n"}'
```

Resultado esperado de la segunda consulta:

```text
busybox:1.36.1
```

Ahora el manifiesto y el Pod utilizan la misma imagen válida.

## 7. Segundo fallo — CrashLoopBackOff

### 7.1. Provoca una terminación con código 42

Conserva `busybox:1.36.1`, el nombre `app` y la política `Always`.

Edita `pod.yaml` y reemplaza únicamente el bloque `args` por el siguiente:

```yaml
      args:
        - |
          echo 'ERROR: configuracion invalida' >&2
          exit 42
```

La primera instrucción escribe un mensaje en la salida estándar de errores (`stderr`). La segunda termina el proceso con el código `42`.

El manifiesto completo debe quedar así:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: web
  namespace: lab-pods
spec:
  restartPolicy: Always
  containers:
    - name: app
      image: busybox:1.36.1
      imagePullPolicy: Always
      command: ["sh", "-c"]
      args:
        - |
          echo 'ERROR: configuracion invalida' >&2
          exit 42
```

### 7.2. Comprueba por qué hay que recrear el Pod

Para observar la restricción de actualización, intenta aplicar el manifiesto modificado:

```bash
kubectl apply -f pod.yaml
```

Se espera que la API rechace el cambio de `args` con un mensaje similar a este:

```text
The Pod "web" is invalid: spec: Forbidden: pod updates may not change fields ...
```

Este error es intencional. Las instrucciones de arranque de un Pod existente normalmente no se pueden modificar directamente. El Pod anterior conserva su configuración.

Como estamos trabajando con un Pod independiente y desechable, elimínalo y espera la confirmación antes de volver a crearlo:

```bash
kubectl delete pod web -n lab-pods
kubectl apply -f pod.yaml
```

Resultado esperado:

```text
pod "web" deleted
pod/web created
```

El nuevo Pod conserva el nombre `web`, pero tiene un UID diferente.

### 7.3. Observa los reinicios

```bash
kubectl get pod web -n lab-pods --watch
```

Ejemplo de salida:

```text
NAME   READY   STATUS             RESTARTS   AGE
web    0/1     Error              0          ...
web    0/1     CrashLoopBackOff   1          ...
web    0/1     Error              2          ...
web    0/1     CrashLoopBackOff   2          ...
```

Espera hasta observar al menos un reinicio y el motivo `CrashLoopBackOff`. Pulsa `Ctrl+C`.

Confirma la política de reinicio:

```bash
kubectl get pod web -n lab-pods -o jsonpath='{.spec.restartPolicy}{"\n"}'
```

Resultado esperado:

```text
Always
```

La imagen está disponible y el proceso consigue arrancar. Cuando termina, el kubelet intenta reiniciar el contenedor dentro del mismo Pod. Las terminaciones repetidas provocan esperas progresivas entre intentos.

## 8. Investiga la causa de CrashLoopBackOff

### 8.1. Compara State y Last State

```bash
kubectl describe pod web -n lab-pods
```

Durante la espera puedes encontrar una salida similar a esta:

```text
State:          Waiting
  Reason:       CrashLoopBackOff
Last State:     Terminated
  Reason:       Error
  Exit Code:    42
Ready:          False
Restart Count:  3
```

- `State` describe la situación actual del contenedor.
- `Last State` conserva información sobre su ejecución anterior.
- `Exit Code` indica cómo terminó el proceso.
- `Restart Count` muestra cuántas veces se ha reiniciado el contenedor.

El valor `3` es ilustrativo. Tu contador dependerá del tiempo transcurrido y de los intentos realizados.

### 8.2. Extrae el código de salida mediante JSONPath

```bash
kubectl get pod web -n lab-pods -o jsonpath='{.status.containerStatuses[0].lastState.terminated.exitCode}{"\n"}'
```

Resultado esperado:

```text
42
```

Consulta el contador de reinicios:

```bash
kubectl get pod web -n lab-pods -o jsonpath='{.status.containerStatuses[0].restartCount}{"\n"}'
```

Ejemplo:

```text
3
```

Si el código de salida aparece vacío, espera a que exista una terminación anterior y repite la consulta.

Por convención, el código `0` suele indicar una finalización satisfactoria. En este ejercicio, `42` identifica el error que programamos explícitamente con `exit 42`. Su significado depende de la aplicación que lo devuelve.

### 8.3. Recupera los registros de la ejecución anterior

Compara ambas consultas:

```bash
kubectl logs web -c app -n lab-pods
kubectl logs web -c app -n lab-pods --previous
```

Resultado esperado de `--previous`:

```text
ERROR: configuracion invalida
```

La consulta normal solicita los registros del contenedor sin seleccionar explícitamente la ejecución anterior. `--previous` solicita los de la instancia anterior terminada, si todavía están disponibles.

Ambas consultas pueden mostrar el mismo mensaje porque todas las ejecuciones fallan de la misma manera.

> Guarda el mensaje, el código de salida y el contador de reinicios antes de eliminar el Pod. `--previous` no proporciona un historial ilimitado y la recreación puede hacerte perder estas evidencias.

### 8.4. Cruza los registros con los eventos

```bash
kubectl describe pod web -n lab-pods
kubectl get events -n lab-pods --field-selector involvedObject.kind=Pod,involvedObject.name=web --sort-by=.metadata.creationTimestamp
```

Busca mensajes como los siguientes:

```text
Normal   Pulled    Successfully pulled image ...
Normal   Created   Created container app
Normal   Started   Started container app
Warning  BackOff   Back-off restarting failed container app ...
```

El filtro por nombre puede incluir eventos de las distintas instancias de `web` que hemos creado. Contrasta los mensajes con el `describe` del Pod actual.

La diferencia clave está en la operación que Kubernetes intenta repetir:

| Evidencia | Fallo de descarga | Fallo de ejecución |
|---|---|---|
| Motivo de espera | `ImagePullBackOff` | `CrashLoopBackOff` |
| Mensaje de evento | `Back-off pulling image` | `Back-off restarting failed container` |
| Proceso iniciado | No, en este ejercicio | Sí |
| Reinicios | `0` | Aumentan |
| Código de salida anterior | No disponible | `42` |
| Logs anteriores | No disponibles | `ERROR: configuracion invalida` |
| Corrección | Referencia de imagen válida | Instrucciones de arranque correctas |

**Causa raíz del segundo fallo:** el proceso escribe un error de configuración y termina con `42`. La política `Always` solicita nuevos arranques y las terminaciones repetidas provocan `CrashLoopBackOff`.

## 9. Recupera la aplicación

### 9.1. Restaura las instrucciones HTTP

Edita nuevamente `pod.yaml`. Conserva la imagen válida y recupera las instrucciones originales del servidor.

Este es el contenido final correcto del archivo:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: web
  namespace: lab-pods
spec:
  restartPolicy: Always
  containers:
    - name: app
      image: busybox:1.36.1
      imagePullPolicy: Always
      command: ["sh", "-c"]
      args:
        - |
          echo 'Aplicacion recuperada' > /tmp/index.html
          exec httpd -f -p 8080 -h /tmp
```

Guarda el archivo.

Evita ocultar el fallo con un `sleep` permanente o cambiando la política de reinicio. El objetivo es recuperar el servidor HTTP y comprobar su funcionamiento.

### 9.2. Recrea el Pod y espera la condición Ready

Ejecuta los comandos en orden, esperando que cada uno termine correctamente antes de continuar:

```bash
kubectl delete pod web -n lab-pods
kubectl apply -f pod.yaml
kubectl wait --for=condition=Ready pod/web -n lab-pods --timeout=90s
```

Resultado esperado:

```text
pod "web" deleted
pod/web created
pod/web condition met
```

Los 90 segundos son el límite de espera elegido para este ejercicio. Si el comando agota el tiempo, regresa al diagnóstico:

```bash
kubectl get pod web -n lab-pods
kubectl describe pod web -n lab-pods
kubectl logs web -c app -n lab-pods
```

Si el contenedor volvió a reiniciarse, consulta también:

```bash
kubectl logs web -c app -n lab-pods --previous
```

### 9.3. Comprueba la estabilidad de los reinicios

```bash
kubectl get pod web -n lab-pods
kubectl get pod web -n lab-pods -o jsonpath='{.metadata.uid}{"\t"}{.status.containerStatuses[0].restartCount}{"\n"}'
```

Resultado esperado de la primera consulta:

```text
NAME   READY   STATUS    RESTARTS   AGE
web    1/1     Running   0          ...
```

Anota el UID y el contador. Observa el Pod durante unos minutos:

```bash
kubectl get pod web -n lab-pods --watch
```

Pulsa `Ctrl+C` y repite las consultas:

```bash
kubectl get pod web -n lab-pods
kubectl get pod web -n lab-pods -o jsonpath='{.metadata.uid}{"\t"}{.status.containerStatuses[0].restartCount}{"\n"}'
```

El UID debe seguir siendo el mismo y el contador debe permanecer estable. Normalmente empezará en cero porque acabamos de recrear el Pod.

Una lectura aislada de cero reinicios resulta insuficiente para demostrar estabilidad.

### 9.4. Realiza la prueba funcional HTTP

Ejecuta `wget` desde el propio contenedor:

```bash
kubectl exec -n lab-pods web -c app -- wget -qO- http://127.0.0.1:8080/
```

Resultado esperado exacto:

```text
Aplicacion recuperada
```

Esta petición comprueba que `httpd` escucha en el puerto `8080` y entrega el contenido de `/tmp/index.html` dentro del Pod.

El manifiesto no incluye una `readinessProbe` HTTP. Por eso es importante realizar esta comprobación funcional incluso cuando Kubernetes muestra `READY 1/1`.

Si recibes `Connection refused`, revisa las instrucciones de arranque, el puerto y los registros del contenedor.

## 10. Reto de diagnóstico

Repite ambos incidentes utilizando el mismo `pod.yaml`, esta vez sin consultar las soluciones de los apartados anteriores.

1. Introduce nuevamente la etiqueta `busybox:etiqueta-inexistente-ep19` y aplica el manifiesto.
2. Identifica la causa de la descarga fallida mediante los eventos.
3. Recupera el Pod con `busybox:1.36.1` y guarda la corrección en el archivo.
4. Provoca el error de configuración con `exit 42` y recrea el Pod.
5. Recupera el mensaje anterior y demuestra el código de salida mediante JSONPath.
6. Restaura el servidor HTTP, recrea el Pod y demuestra su recuperación.

### Criterios de éxito

- [ ] Confirmaste el contexto y el Namespace correctos.
- [ ] Identificaste la referencia inexistente mediante un evento de descarga fallida.
- [ ] Explicaste la diferencia entre `ErrImagePull` e `ImagePullBackOff`.
- [ ] Comprobaste la fase `Pending` durante el primer fallo.
- [ ] Observaste el aumento de reinicios durante `CrashLoopBackOff`.
- [ ] Recuperaste `ERROR: configuracion invalida` mediante `--previous`.
- [ ] Obtuviste el código de salida `42` mediante JSONPath.
- [ ] Dejaste `pod.yaml` con la imagen válida y el servidor HTTP correcto.
- [ ] Verificaste `READY 1/1`, `Running` y reinicios estables en el mismo UID.
- [ ] Obtuviste la respuesta HTTP `Aplicacion recuperada`.

## 11. Limpieza del entorno

Cuando hayas terminado el reto, confirma nuevamente el contexto y revisa los recursos del laboratorio:

```bash
kubectl config current-context
kubectl get all -n lab-pods
```

**Elimina el Namespace únicamente si lo creaste exclusivamente para esta práctica.** La eliminación también borra los recursos que contiene.

```bash
kubectl delete namespace lab-pods
```

Espera a que termine la eliminación y comprueba el resultado:

```bash
kubectl get namespace lab-pods
```

Resultado esperado:

```text
Error from server (NotFound): namespaces "lab-pods" not found
```

En esta última consulta, `NotFound` confirma que el Namespace ha desaparecido.

Si trabajaste en un Namespace preexistente compartido, conserva el Namespace y elimina solamente el Pod que creaste para el ejercicio:

```bash
kubectl delete pod web -n lab-pods
```

## 12. Procedimiento para futuros incidentes

1. Confirma el contexto y el Namespace.
2. Consulta el Pod con `kubectl get` y `kubectl describe`.
3. Determina si el contenedor consiguió ejecutar su proceso.
4. Si la descarga falló, investiga los eventos y la respuesta del registro.
5. Si el proceso terminó, revisa `Last State`, el código de salida, los reinicios y `logs --previous`.
6. Corrige la causa en el manifiesto original.
7. Comprueba la estabilidad y realiza una prueba funcional de la aplicación.

## Documentación oficial

- [Ciclo de vida de los Pods](https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/)
- [Imágenes de contenedor e ImagePullBackOff](https://kubernetes.io/docs/concepts/containers/images/)
- [Diagnóstico de Pods](https://kubernetes.io/docs/tasks/debug/debug-application/debug-pods/)
- [Referencia de kubectl logs](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_logs/)
- [Referencia de kubectl set image](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_set/kubectl_set_image/)
- [JSONPath en kubectl](https://kubernetes.io/docs/reference/kubectl/jsonpath/)
- [Referencia de kubectl wait](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_wait/)
- [Imagen oficial de BusyBox](https://hub.docker.com/_/busybox)

Consulta estas fuentes para verificar comportamientos que puedan variar según la versión de Kubernetes, el runtime o la disponibilidad de las imágenes.
