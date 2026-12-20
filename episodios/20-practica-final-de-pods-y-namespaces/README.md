# Kubernetes #20 — Checkpoint M2: administra y recupera Pods en el Namespace correcto

### Antes de empezar · elige una sola ruta

Sigue con el entorno del [episodio 5](../05-montaje-de-entorno-local-kubernetes-pa/README.md). No necesitas instalar las dos herramientas.

| Herramienta | Perfil o clúster | Contexto de kubectl | Consulta local |
|---|---|---|---|
| Minikube | `laboratorio` | `laboratorio` | `minikube status -p laboratorio` |
| kind | `laboratorio` | `kind-laboratorio` | `kind get clusters` |

Ejecuta `kubectl config get-contexts` y `kubectl config current-context`. Si el destino no es el laboratorio que reconoces, detente. No ejecutes prácticas contra producción. Comprueba la configuración antes de seleccionar el contexto de tu ruta con `kubectl config use-context laboratorio` o `kubectl config use-context kind-laboratorio`. A partir de aquí los comandos de kubectl son comunes.


**Módulo 2 · Contenedores, kubectl, Namespaces y Ciclo de Vida de los Pods**

## Objetivo

Administrar y recuperar un Pod multicontenedor en un entorno de prácticas, diagnosticar una imagen inexistente y demostrar su recuperación mediante `READY 2/2`, una respuesta HTTP 200 y evidencias obtenidas con JSONPath.

## Requisitos

- Bash y un editor de texto.
- Git para clonar el repositorio.
- `kubectl` configurado para acceder a un clúster de prácticas.
- Permisos para crear y eliminar Namespaces, administrar Pods, consultar eventos y registros y ejecutar comandos dentro de contenedores.
- Un nodo disponible que pueda descargar las imágenes de Nginx y BusyBox.

Puedes utilizar un clúster local. Consulta la [documentación oficial de kubectl](https://kubernetes.io/docs/tasks/tools/) para instalar o actualizar la herramienta.

## Archivos del episodio

| Archivo | Propósito |
|---|---|
| `README.md` | Diez ejercicios razonados y solución guiada del reto. |
| `01-error-estructura.yaml` | Manifiesto deliberadamente incorrecto para practicar la validación. |
| `02-error-imagen.yaml` | Pod con estructura correcta y una imagen inexistente. |
| `03-solucion.yaml` | Manifiesto corregido y funcional. |

Durante la práctica generarás `pod.yaml` y `resultado.txt` en tu equipo.

**Importante:** los dos primeros manifiestos contienen errores intencionados. Ejecuta cada etapa en el orden indicado. Evita aplicar todos los archivos de la carpeta simultáneamente.

## Preparación

Abre el [repositorio del curso](https://github.com/slManuel/kubernetes) desde el enlace de la descripción del episodio y localiza este README.

Si todavía no tienes el repositorio, ejecuta lo siguiente en Bash.

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/20-practica-final-de-pods-y-namespaces
```

Si ya lo tienes clonado, entra en la carpeta del episodio desde la raíz del repositorio.

```bash
cd episodios/20-practica-final-de-pods-y-namespaces
```

Comprueba las herramientas disponibles.

```bash
bash --version
kubectl version --client
ls -1
```

Mantén abierta la misma sesión de Bash durante el reto para conservar las variables `CTX`, `NS` y `JP`.

---

## Parte 1. Diez ejercicios razonados

Intenta responder cada pregunta antes de leer su solución. Los comandos de esta primera parte ilustran situaciones del episodio. La ejecución completa desde cero comienza en la parte 2.

### Ejercicio 1. ¿Dónde estás trabajando?

Tienes acceso a dos clústeres. ¿Qué debes comprobar antes de crear un recurso?

**Solución.** Comprueba el contexto activo y las alternativas disponibles.

```bash
kubectl config current-context
kubectl config get-contexts
```

Un contexto reúne referencias al clúster, al usuario y, opcionalmente, a un Namespace predeterminado.

Si el contexto activo apunta a producción, detente. Suponiendo que tu contexto de prácticas se llama `laboratorio`, selecciónalo y comprueba el resultado.

```bash
kubectl config use-context laboratorio
kubectl config current-context
```

Sustituye `laboratorio` por el nombre real de tu contexto de prácticas.

### Ejercicio 2. El recurso existe, pero no aparece

El Pod `checkpoint-web` existe en `ckad-m2`. ¿Por qué esta consulta podría devolver `NotFound`?

```bash
kubectl get pod checkpoint-web -n default
```

**Solución.** La consulta busca el Pod en `default`. Comprueba el Namespace correcto.

```bash
kubectl get pods -A
kubectl get pod checkpoint-web -n ckad-m2
```

La primera columna de la consulta global identifica el Namespace. Si recibes `Forbidden` al listar todos los Namespaces, utiliza la consulta dirigida al ámbito autorizado.

### Ejercicio 3. Construye un punto de partida

¿Cómo generarías un manifiesto sin crear inmediatamente el Pod?

**Solución.** Utiliza el ensayo del cliente y redirige la salida YAML a un archivo.

```bash
kubectl run checkpoint-web \
  --image=nginx:alpine -n ckad-m2 \
  --dry-run=client -o yaml > pod.yaml
cat pod.yaml
```

La redirección guarda el documento localmente. Puedes revisarlo y modificarlo antes de aplicarlo.

### Ejercicio 4. Encuentra el error del YAML

¿Qué problema tiene este fragmento?

```yaml
spec:
  containers:
    name: web
    image: nginx:alpine
```

**Solución.** `spec.containers` requiere una lista. El fragmento anterior representa un objeto.

```yaml
spec:
  containers:
    - name: web
      image: nginx:alpine
```

El guion comienza la primera entrada de la lista. La propiedad `image` pertenece al mismo elemento que `name`.

Un documento puede ser sintácticamente válido como YAML y resultar incompatible con el esquema de Kubernetes.

### Ejercicio 5. Dos procesos, un mismo Pod

¿Qué dirección puede utilizar `observer` para acceder a Nginx dentro del mismo Pod?

**Solución.** Los contenedores comparten el espacio de red del Pod. Nginx escucha en el puerto 80 y BusyBox puede acceder mediante `127.0.0.1`.

```bash
kubectl exec checkpoint-web -n ckad-m2 \
  -c observer -- wget -S -O /dev/null http://127.0.0.1/
```

La respuesta esperada incluye `HTTP/1.1 200 OK`. Ambos contenedores también comparten los puertos disponibles, por lo que dos procesos que intenten escuchar en la misma dirección y puerto podrían entrar en conflicto.

### Ejercicio 6. Encuentra la aplicación

¿Cómo localizarías los Pods de una aplicación sin conocer todos sus nombres?

**Solución.** Añade una etiqueta en `metadata.labels`.

```yaml
metadata:
  name: checkpoint-web
  namespace: ckad-m2
  labels:
    app: checkpoint
```

Consulta los Pods mediante un selector.

```bash
kubectl get pods -n ckad-m2 -l app=checkpoint --show-labels
```

Las etiquetas permiten seleccionar recursos. Las anotaciones permiten conservar información adicional.

### Ejercicio 7. ¿Running significa que todo funciona?

Un Pod aparece con fase `Running` y solamente un contenedor preparado de dos. ¿Puedes dar por terminado el trabajo?

**Solución.** Todavía debes comprobar la disponibilidad de los dos contenedores y el funcionamiento de la aplicación.

```bash
kubectl get pod checkpoint-web -n ckad-m2 \
  -o jsonpath='{.status.phase}{"\n"}'
kubectl get pod checkpoint-web -n ckad-m2
```

Distingue estas señales.

| Señal | Interpretación |
|---|---|
| `.status.phase` | Fase general del Pod. |
| `READY` | Contenedores preparados frente al total esperado en este ejemplo. |
| `STATUS` | Resumen de kubectl que puede incluir una razón de espera específica. |
| Condición `Ready` | Indica si el Pod está preparado según sus condiciones de disponibilidad. |
| HTTP 200 | Evidencia funcional de que Nginx responde a la solicitud. |

### Ejercicio 8. La imagen que nunca llega

`observer` presenta `ErrImagePull` y posteriormente `ImagePullBackOff`. ¿Dónde comenzarías el diagnóstico?

**Solución.** Consulta los estados de los contenedores y los eventos del Pod.

```bash
kubectl describe pod checkpoint-web -n ckad-m2
```

Busca la sección `Events` e interpreta el mensaje concreto.

| Mensaje orientativo | Investigación |
|---|---|
| `not found` o `manifest unknown` | Nombre del repositorio y etiqueta de la imagen. |
| `unauthorized` | Autenticación y permisos del registro. |
| `timeout` | Conectividad hacia el registro. |
| `toomanyrequests` | Límites de descarga del registro. |

`ImagePullBackOff` indica que Kubernetes está espaciando los nuevos intentos de descarga. Si el contenedor nunca arrancó, todavía no habrá registros de su proceso.

### Ejercicio 9. El proceso sí arrancó

La imagen se descargó, el proceso terminó con código 1 y aumenta el contador de reinicios. ¿Qué consultarías?

**Solución.** Recupera los registros de la instancia anterior cuando estén disponibles.

```bash
kubectl logs checkpoint-web -n ckad-m2 \
  -c observer --previous
kubectl describe pod checkpoint-web -n ckad-m2
```

Revisa `Last State`, `Reason`, `Exit Code` y el comando configurado. Un proceso que termina repetidamente puede producir `CrashLoopBackOff`.

Este es un escenario alternativo de diagnóstico. En el reto principal provocaremos un fallo de descarga, por lo que `--previous` podría indicar que no existe una instancia anterior.

### Ejercicio 10. Demuestra el resultado

¿Cómo obtendrías únicamente el nombre y el estado de disponibilidad de cada contenedor?

**Solución.** Recorre todos los elementos de `status.containerStatuses` mediante JSONPath.

```bash
JP='{range .status.containerStatuses[*]}'
JP+='{.name}{"="}{.ready}{"\n"}{end}'
kubectl get pod checkpoint-web -n ckad-m2 \
  -o jsonpath="$JP"
```

Resultado esperado después de la recuperación.

```text
web=true
observer=true
```

El orden puede variar. El recorrido evita depender de posiciones fijas dentro del arreglo.

---

## Parte 2. Reto práctico estilo CKAD

### Consigna

Selecciona un contexto de prácticas y crea un Namespace temporal llamado `ckad-m2`. Despliega un Pod llamado `checkpoint-web` con la etiqueta `app=checkpoint` y los siguientes contenedores.

| Contenedor | Imagen final | Función |
|---|---|---|
| `web` | `nginx:alpine` | Servir HTTP en el puerto 80. |
| `observer` | `busybox:1.36` | Consultar Nginx cada cinco segundos y registrar `WEB_OK` o `WEB_ERROR`. |

Debes detectar un error estructural en el YAML, diagnosticar una imagen inexistente, corregir el manifiesto y demostrar la recuperación.

### Criterios de éxito

- [ ] Contexto de prácticas identificado y confirmado.
- [ ] Namespace temporal propio en estado `Active`.
- [ ] Error estructural detectado antes de crear el Pod.
- [ ] Pod localizado mediante `app=checkpoint`.
- [ ] Fallo de descarga identificado en `observer` mediante eventos.
- [ ] Imagen corregida en el archivo local y en el Pod existente.
- [ ] Pod con `READY 2/2`, `Running` y condición `Ready=True`.
- [ ] Registros recientes con `WEB_OK` y solicitud independiente con HTTP 200.
- [ ] Archivo `resultado.txt` con exactamente las dos asociaciones esperadas.
- [ ] Namespace temporal eliminado y ausencia confirmada.

Intenta resolverlo antes de continuar con la solución guiada.

---

## Parte 3. Solución guiada

### Paso 1. Asegura el contexto

```bash
kubectl config current-context
kubectl config get-contexts
```

Identifica el nombre real de tu contexto de laboratorio. En el siguiente bloque sustituye `laboratorio` si corresponde.

```bash
CTX=laboratorio  # Para kind usa CTX=kind-laboratorio
kubectl config use-context "$CTX"
kubectl config current-context
```

La última consulta debe devolver exactamente el contexto elegido. Si la selección falla o apunta a un clúster equivocado, detente.

### Paso 2. Reserva un Namespace de prácticas

```bash
NS=ckad-m2
kubectl --context "$CTX" get namespace "$NS"
```

La respuesta esperada antes de crear el entorno es similar a la siguiente.

```text
Error from server (NotFound): namespaces "ckad-m2" not found
```

**Continúa únicamente si recibes `NotFound` para ese Namespace.** Si ya existe, detente y comprueba quién lo utiliza. Si recibes `Forbidden` o un error de conexión, resuelve ese problema antes de continuar.

Puedes elegir otro nombre libre, pero tendrás que actualizar `NS` y el campo `metadata.namespace` de los manifiestos que utilices. Los archivos incluidos utilizan `ckad-m2`.

### Paso 3. Crea y comprueba el Namespace

```bash
kubectl --context "$CTX" create namespace "$NS"
kubectl --context "$CTX" get namespace "$NS"
```

Resultado esperado.

```text
namespace/ckad-m2 created
NAME      STATUS   AGE
ckad-m2   Active   3s
```

La antigüedad puede variar. Si la creación devuelve `AlreadyExists`, detente. No continúes sobre un Namespace preexistente.

A partir de aquí usaremos `-n "$NS"` para todas las operaciones sobre el Pod. El Namespace predeterminado del contexto permanece sin cambios.

### Paso 4. Genera el manifiesto base

```bash
kubectl --context "$CTX" run checkpoint-web \
  -n "$NS" --image=nginx:alpine \
  --labels=app=checkpoint \
  --dry-run=client -o yaml > pod.yaml
cat pod.yaml
```

El archivo contiene el borrador generado. El Pod todavía no existe en el clúster.

### Paso 5. Revisa la identidad del Pod

Comprueba que el encabezado contiene estos datos esenciales.

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: checkpoint-web
  namespace: ckad-m2
  labels:
    app: checkpoint
```

Compara el Namespace con el valor almacenado en Bash.

```bash
echo "$NS"
```

Kubernetes interpreta literalmente los valores del YAML. Escribir `$NS` dentro del documento no sustituye automáticamente la variable de Bash.

### Paso 6. Provoca el error estructural

En tu editor, cambia el nombre del primer contenedor a `web` y representa `containers` como un objeto, sin el guion de lista.

```yaml
spec:
  containers:
    name: web
    image: nginx:alpine
```

También puedes reproducir exactamente esta etapa utilizando el archivo incluido. El siguiente comando reemplaza el borrador local `pod.yaml`.

```bash
cp 01-error-estructura.yaml pod.yaml
cat pod.yaml
```

### Paso 7. Detecta el fallo antes de crear

```bash
kubectl --context "$CTX" -n "$NS" apply \
  --dry-run=server -f pod.yaml
```

Este comando debe fallar deliberadamente. Según la versión y la validación disponible, el diagnóstico puede mencionar `spec.containers`, un tipo incorrecto o una incompatibilidad como la siguiente.

```text
cannot unmarshal object into Go struct field PodSpec.spec.containers of type []v1.Container
```

Comprueba que el Pod sigue ausente.

```bash
kubectl --context "$CTX" -n "$NS" get pod checkpoint-web
```

Resultado esperado.

```text
Error from server (NotFound): pods "checkpoint-web" not found
```

### Paso 8. Construye los dos contenedores

Corrige `containers` utilizando una lista y añade `observer` con la etiqueta inexistente `busybox:ckad-m2-inexistente`.

```yaml
spec:
  containers:
    - name: web
      image: nginx:alpine
    - name: observer
      image: busybox:ckad-m2-inexistente
```

Ambos nombres deben ser distintos. Conserva la imagen de `web`.

### Paso 9. Define el trabajo de observer

Debajo de la imagen de `observer`, incorpora el comando y sus argumentos.

```yaml
      command: ["sh", "-c"]
      args:
        - |
          while true; do
            if wget -qO- http://127.0.0.1/ >/dev/null; then
              echo WEB_OK
            else echo WEB_ERROR; fi
            sleep 5
          done
```

El bucle registra el resultado de cada solicitud. Si Nginx todavía está arrancando, la siguiente iteración puede recuperarse automáticamente.

Para obtener el documento completo correspondiente a los pasos 8 y 9, ejecuta lo siguiente.

```bash
cp 02-error-imagen.yaml pod.yaml
cat pod.yaml
```

### Paso 10. Valida el documento completo

```bash
kubectl --context "$CTX" -n "$NS" apply \
  --dry-run=server -f pod.yaml
grep 'image:' pod.yaml
```

Resultado esperado en un clúster que permita estas imágenes.

```text
pod/checkpoint-web created (server dry run)
      image: nginx:alpine
      image: busybox:ckad-m2-inexistente
```

El ensayo comprueba cómo se procesaría el manifiesto sin persistir el Pod. La descarga de las imágenes la realizará posteriormente el nodo.

### Paso 11. Crea el Pod y observa

```bash
kubectl --context "$CTX" -n "$NS" apply -f pod.yaml
kubectl --context "$CTX" -n "$NS" get pod checkpoint-web -w
```

Puedes observar una secuencia similar a esta.

```text
NAME             READY   STATUS              RESTARTS   AGE
checkpoint-web   0/2     ContainerCreating   0          2s
checkpoint-web   1/2     ErrImagePull        0          8s
checkpoint-web   1/2     ImagePullBackOff    0          20s
```

Los tiempos y estados intermedios pueden variar. Espera a que aparezca el fallo de descarga y pulsa **Ctrl+C** para detener el seguimiento. El Pod seguirá existiendo.

### Paso 12. Confirma que investigas el recurso correcto

```bash
kubectl --context "$CTX" -n "$NS" get pods \
  -l app=checkpoint --show-labels
```

Debes localizar `checkpoint-web` con la etiqueta `app=checkpoint`. Si la consulta queda vacía, revisa el contexto, el Namespace y las etiquetas antes de modificar recursos.

### Paso 13. Localiza el contenedor afectado

```bash
kubectl --context "$CTX" -n "$NS" describe pod checkpoint-web
```

En la sección `Containers`, compara ambos contenedores.

| Campo | `web` | `observer` |
|---|---|---|
| Image | `nginx:alpine` | `busybox:ckad-m2-inexistente` |
| State | `Running` | `Waiting` |
| Ready | `True` | `False` |
| Reason | Sin espera | `ErrImagePull` o `ImagePullBackOff` |

Este es el resultado previsto cuando Nginx ha arrancado correctamente y el registro confirma que la etiqueta de BusyBox no existe.

### Paso 14. Sigue la descarga hasta el registro

En la misma salida de `describe`, busca la sección `Events`.

```text
Warning  Failed   Failed to pull image "busybox:ckad-m2-inexistente" ... not found
Warning  Failed   Error: ErrImagePull
Normal   BackOff  Back-off pulling image "busybox:ckad-m2-inexistente"
```

Identifica la referencia completa de la imagen y el motivo del fallo. Si aparecen errores de autenticación, conectividad o límites del registro, investiga esa causa antes de atribuir el problema a la etiqueta.

### Paso 15. Elige cómo reparar la imagen

Una alternativa imperativa sería ejecutar el siguiente comando. **No lo ejecutes en este recorrido**, porque queremos conservar la corrección en el manifiesto.

```bash
kubectl --context "$CTX" -n "$NS" set image \
  pod/checkpoint-web observer=busybox:1.36
```

Si únicamente cambias la imagen del recurso activo, una aplicación posterior del archivo defectuoso podría reintroducir el fallo.

### Paso 16. Aplica la corrección

Abre `pod.yaml` y reemplaza exclusivamente la imagen de `observer`.

```diff
-      image: busybox:ckad-m2-inexistente
+      image: busybox:1.36
```

Como alternativa reproducible, copia la solución incluida.

```bash
cp 03-solucion.yaml pod.yaml
grep 'image:' pod.yaml
kubectl --context "$CTX" -n "$NS" apply -f pod.yaml
```

Resultado esperado.

```text
      image: nginx:alpine
      image: busybox:1.36
pod/checkpoint-web configured
```

La imagen de un contenedor es uno de los campos que pueden actualizarse directamente en un Pod existente. Otros cambios de su especificación pueden requerir recrearlo.

### Paso 17. Espera una recuperación verificable

```bash
kubectl --context "$CTX" -n "$NS" wait \
  --for=condition=Ready pod/checkpoint-web \
  --timeout=120s
```

Resultado esperado.

```text
pod/checkpoint-web condition met
```

Si vence el tiempo, vuelve a consultar los eventos recientes.

```bash
kubectl --context "$CTX" -n "$NS" describe pod checkpoint-web
```

Comprueba que `observer` utiliza `busybox:1.36` y revisa cualquier error nuevo antes de continuar.

### Paso 18. Verifica Ready 2/2

```bash
kubectl --context "$CTX" -n "$NS" get pod checkpoint-web
```

Resultado esperado.

```text
NAME             READY   STATUS    RESTARTS   AGE
checkpoint-web   2/2     Running   0          4m
```

La antigüedad y el número de reinicios pueden variar. Una descarga fallida antes de ejecutar el proceso puede dejar el contador de reinicios en cero.

También puedes consultar directamente la condición `Ready`.

```bash
kubectl --context "$CTX" -n "$NS" get pod checkpoint-web \
  -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}{"\n"}'
```

Resultado esperado.

```text
True
```

### Paso 19. Comprueba la aplicación

Consulta los últimos registros de `observer`.

```bash
kubectl --context "$CTX" -n "$NS" logs checkpoint-web \
  -c observer --tail=3
```

Después de varias iteraciones deberías obtener lo siguiente.

```text
WEB_OK
WEB_OK
WEB_OK
```

Si todavía hay pocas líneas, espera unos segundos y repite la consulta. Un `WEB_ERROR` inicial puede aparecer mientras Nginx termina de arrancar.

Realiza ahora una solicitud HTTP independiente desde `observer`.

```bash
kubectl --context "$CTX" -n "$NS" exec checkpoint-web \
  -c observer -- wget -S -O /dev/null http://127.0.0.1/
```

Busca esta línea entre las cabeceras de respuesta.

```text
HTTP/1.1 200 OK
```

El manifiesto de este ejercicio no configura una `readinessProbe`. La comprobación HTTP permite demostrar que Nginx realmente responde desde el otro contenedor.

### Paso 20. Extrae y conserva la evidencia

Construye la expresión JSONPath y guarda la salida mediante `tee`.

```bash
JP='{range .status.containerStatuses[*]}'
JP+='{.name}{"="}{.ready}{"\n"}{end}'
kubectl --context "$CTX" -n "$NS" get pod \
  checkpoint-web -o jsonpath="$JP" | tee resultado.txt
```

Resultado esperado, en cualquier orden.

```text
web=true
observer=true
```

Comprueba automáticamente que el archivo contiene exactamente las dos líneas esperadas, independientemente del orden.

```bash
if diff -u <(printf '%s\n' 'observer=true' 'web=true') <(LC_ALL=C sort resultado.txt); then
  echo 'APROBADO: los dos contenedores están preparados'
else
  echo 'REVISAR: la evidencia no coincide con el resultado esperado'
fi
```

El resultado satisfactorio es el siguiente.

```text
APROBADO: los dos contenedores están preparados
```

### Paso 21. Limpia únicamente el laboratorio

Antes de eliminar nada, confirma el contexto, el Namespace y los Pods presentes.

```bash
echo "$CTX / $NS"
kubectl config current-context
kubectl --context "$CTX" get namespace "$NS"
kubectl --context "$CTX" -n "$NS" get pods
```

Comprueba que el destino corresponde a tu laboratorio y que el Namespace sigue siendo exclusivamente el que creaste para esta práctica.

**La eliminación del Namespace también elimina los recursos que contiene.** Si encuentras recursos ajenos o tienes dudas sobre su propiedad, detente.

Cuando hayas confirmado que puedes eliminarlo, ejecuta lo siguiente.

```bash
kubectl --context "$CTX" delete namespace "$NS"
kubectl --context "$CTX" get namespace "$NS"
```

Resultado esperado.

```text
namespace "ckad-m2" deleted
Error from server (NotFound): namespaces "ckad-m2" not found
```

La última consulta devuelve un error esperado que confirma la ausencia del Namespace. La eliminación puede tardar mientras Kubernetes procesa los recursos asociados.

Comprueba que conservas los archivos locales.

```bash
cat resultado.txt
ls -l pod.yaml resultado.txt
```

---

## Diagnóstico rápido

| Síntoma | Primera comprobación |
|---|---|
| `NotFound` inesperado | Revisa contexto, Namespace y nombre exacto. |
| `Forbidden` | Comprueba los permisos de la identidad seleccionada. |
| Error en `spec.containers` | Verifica que sea una lista y revisa la sangría. |
| `ImagePullBackOff` | Consulta `Events` y la referencia de imagen afectada. |
| `CrashLoopBackOff` | Consulta `logs --previous` y `Last State`. |
| `READY 1/2` | Compara los estados individuales de `web` y `observer`. |
| `WEB_ERROR` persistente | Comprueba los registros de Nginx y ejecuta `wget` desde `observer`. |
| `kubectl wait` agota el tiempo | Revisa `describe`, los eventos y la imagen aplicada. |

## Práctica final sin guía

Repite el reto desde cero después de completar la limpieza. Genera tu propio `pod.yaml` mediante `kubectl run --dry-run=client` e intenta resolver ambos fallos sin copiar los manifiestos incluidos.

Considera superado el checkpoint cuando puedas explicar la causa de cada fallo, obtener `READY 2/2`, confirmar HTTP 200, conservar las dos líneas correctas en `resultado.txt` y demostrar que el Namespace temporal ya no existe.

Responde también estas tres preguntas.

1. ¿Qué comprobarías primero si `kubectl` devuelve `NotFound` para un Pod que acabas de crear?
2. ¿Cómo distinguirías una imagen inexistente de un proceso que falla después de arrancar?
3. ¿Qué evidencias conservarías para demostrar que un Pod multicontenedor se recuperó correctamente?

## Aplicación en producción

En este laboratorio administramos un Pod directamente. Cuando un controlador administra los Pods de una aplicación, localiza la plantilla que los genera y conserva la corrección en la fuente de configuración utilizada por el equipo. Así, las futuras instancias recibirán la imagen corregida.

## Referencias oficiales

- [Contextos y acceso a múltiples clústeres](https://kubernetes.io/docs/tasks/access-application-cluster/configure-access-multiple-clusters/)
- [Namespaces](https://kubernetes.io/docs/concepts/overview/working-with-objects/namespaces/)
- [Pods y comunicación entre contenedores](https://kubernetes.io/docs/concepts/workloads/pods/)
- [Labels y selectores](https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/)
- [Ciclo de vida de los Pods](https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/)
- [Imágenes de contenedores e ImagePullBackOff](https://kubernetes.io/docs/concepts/containers/images/)
- [JSONPath en kubectl](https://kubernetes.io/docs/reference/kubectl/jsonpath/)
- [Diagnóstico de Pods](https://kubernetes.io/docs/tasks/debug/debug-application/debug-pods/)

Con este checkpoint completas el módulo 2. En el próximo episodio comienza el módulo 3, dedicado a la arquitectura interna de Kubernetes.
