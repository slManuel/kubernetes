# Episodio 4 · Glosario Visual K8s: 15 conceptos de Kubernetes de la vida real al código

**Curso Kubernetes · Módulo 1 · ManolitoAprende**

¿Qué ocurre cuando eliminas un Pod y aparece otro automáticamente? En este laboratorio seguirás una aplicación llamada `web` desde su creación hasta la recuperación de una de sus réplicas.

## Objetivos

Al terminar podrás explicar los 15 conceptos del episodio y demostrar que Kubernetes mantiene dos réplicas de Nginx, reemplaza un Pod eliminado y permite acceder a la aplicación mediante el mismo nombre de Service.

## Requisitos

- Un clúster Kubernetes de laboratorio en funcionamiento. Puede tener un solo nodo.
- `kubectl` instalado y configurado para acceder al clúster.
- Permisos para crear y consultar los recursos del ejercicio y eliminarlos al finalizar.
- Acceso desde los nodos a las imágenes `nginx:alpine` y `busybox:1.36`, o disponibilidad local de estas imágenes.
- Red interna y DNS del clúster funcionando.
- Git para clonar el repositorio, si todavía no lo tienes.

Si aún no tienes el entorno preparado, puedes estudiar el mapa y regresar a la práctica después del episodio 5.

## 1. Obtener los archivos

Abre el [repositorio del curso indicado en la descripción](https://github.com/slManuel/kubernetes).

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/04-glosario-visual-k8s-15-terminos-clave
```

Si ya clonaste el repositorio, abre directamente la carpeta del episodio.

| Archivo | Para qué sirve |
|---|---|
| `README.md` | Guía, glosario, comprobaciones y práctica |
| `k8s/namespace.yaml` | Namespace `glosario` |
| `k8s/deployment.yaml` | Deployment `web` con dos réplicas de Nginx |
| `k8s/service.yaml` | Service interno `web` con puerto TCP 80 |

La ruta principal utiliza los comandos imperativos del video. También encontrarás una alternativa con los manifiestos YAML incluidos. Elige una sola ruta de creación.

## 2. El mapa visual de Kubernetes

```mermaid
flowchart TB
    K[kubectl]
    IMG[04 Image · nginx:alpine]
    subgraph CL[01 Cluster]
        subgraph CP[07 Control Plane]
            API[08 API Server]
            SCH[11 Scheduler]
            CTRL[Controladores de Deployment y ReplicaSet]
        end
        subgraph NS[03 Namespace · glosario]
            D[09 Deployment · web]
            RS[10 ReplicaSet · 2 réplicas]
            S[15 Service · web:80]
            SEL[14 Selector · app=web]
            CLIENT[Cliente BusyBox]
            subgraph P1[06 Pod A]
                L1[13 Label · app=web]
                C1[05 Container · nginx]
            end
            subgraph P2[06 Pod B]
                L2[13 Label · app=web]
                C2[05 Container · nginx]
            end
        end
        subgraph N1[02 Node · worker-1]
            KL1[12 Kubelet]
        end
        subgraph N2[02 Node · worker-2]
            KL2[12 Kubelet]
        end
    end
    K -->|HTTPS| API
    API --- SCH
    API --- CTRL
    API -->|Registra| D
    D -->|Gestiona| RS
    RS -->|Mantiene| P1
    RS -->|Mantiene| P2
    SCH -.->|Asigna mediante la API| P1
    SCH -.->|Asigna mediante la API| P2
    API --- KL1
    API --- KL2
    KL1 -->|Coordina el arranque| C1
    KL2 -->|Coordina el arranque| C2
    IMG -.-> C1
    IMG -.-> C2
    CLIENT ==>|HTTP| S
    S --> SEL
    SEL -.->|Coincide| L1
    SEL -.->|Coincide| L2
    S ==>|TCP 80| C1
    S ==>|TCP 80| C2
```

El diagrama muestra una distribución posible. Los dos Pods pueden ejecutarse en el mismo nodo. El Namespace representa un ámbito lógico que puede abarcar recursos ejecutados en diferentes máquinas.

Distingue estos tres recorridos:

- **Administración:** `kubectl → API Server → recursos de Kubernetes`.
- **Gestión y ejecución:** `Deployment → ReplicaSet → Pods → contenedores`. El Scheduler asigna los nodos y cada Kubelet coordina el arranque local.
- **Tráfico:** `Cliente → DNS interno → Service → Pod preparado → Nginx`. El API Server queda fuera del recorrido HTTP de la aplicación.

## 3. Los 15 conceptos del episodio

| N.º | Concepto | Analogía cotidiana | Función en Kubernetes | Cómo identificarlo |
|---|---|---|---|---|
| 01 | Cluster | Complejo residencial | Conjunto de máquinas y componentes coordinados | `kubectl cluster-info` |
| 02 | Node | Edificio | Máquina física o virtual que aporta recursos | `kubectl get nodes` |
| 03 | Namespace | Departamento administrativo | Agrupa recursos y delimita sus nombres | `kubectl get namespace glosario` |
| 04 | Image | Apartamento modelo | Archivos y configuración de partida del contenedor | `image: nginx:alpine` |
| 05 | Container | Apartamento en uso | Instancia creada a partir de una imagen | `status.containerStatuses` |
| 06 | Pod | Apartamento | Unidad desplegable que agrupa uno o varios contenedores | `kubectl get pods -n glosario` |
| 07 | Control Plane | Capitán y equipo de navegación | Coordina el clúster y reconcilia el estado deseado | `kubectl cluster-info` |
| 08 | API Server | Ventanilla administrativa | Recibe peticiones, comprueba accesos y procesa operaciones | `kubectl get --raw='/readyz'` |
| 09 | Deployment | Orden permanente de ocupación | Declara la plantilla, las réplicas y las actualizaciones | `kubectl get deployment web -n glosario` |
| 10 | ReplicaSet | Encargado de mantener la ocupación | Su controlador mantiene la cantidad solicitada de Pods | `kubectl get rs -n glosario` |
| 11 | Scheduler | Responsable de asignar apartamentos | Selecciona un nodo adecuado para cada Pod pendiente de asignación | Columna `NODE` de `kubectl get pods -o wide` |
| 12 | Kubelet | Encargado de cada edificio | Coordina con el motor local la ejecución de los contenedores | Eventos de `kubectl describe pod` |
| 13 | Label | Placa de identificación | Par clave-valor asociado a un recurso | `app: web` |
| 14 | Selector | Regla de búsqueda de recepción | Identifica recursos mediante sus etiquetas | `-l app=web` |
| 15 | Service | Número fijo de recepción | Ofrece acceso estable a los Pods seleccionados | `kubectl get service web -n glosario` |

### De la imagen al Pod

Este fragmento ilustrativo muestra la estructura básica de un Pod. Léelo como referencia. La práctica creará los Pods mediante un Deployment.

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: web
spec:
  containers:
    - name: nginx
      image: nginx:alpine
```

La imagen proporciona los archivos de partida. El contenedor ejecuta Nginx y el Pod proporciona su entorno de red. Los contenedores de un mismo Pod comparten su dirección IP y pueden compartir volúmenes configurados para ellos.

La etiqueta `alpine` puede cambiar de contenido. Para despliegues que requieran reproducibilidad estricta, consulta la documentación oficial sobre referencias de imágenes mediante digest.

## 4. Confirmar el entorno de laboratorio

**Antes de crear o eliminar recursos**, comprueba el contexto activo.

```bash
kubectl config current-context
```

Una salida posible es `minikube`. El nombre depende de tu instalación.

Si desconoces el contexto o corresponde a producción, detente. Puedes consultar los contextos disponibles con:

```bash
kubectl config get-contexts
```

Una vez confirmado el entorno de laboratorio, ejecuta:

```bash
kubectl cluster-info
kubectl get nodes
kubectl get --raw='/readyz'
```

Resultados esperados:

- `cluster-info` muestra la dirección del plano de control.
- Hay al menos un nodo `Ready` disponible para ejecutar la aplicación.
- La consulta a `/readyz` devuelve `ok` si el servidor de la API está preparado y tienes permiso para consultarlo.

Una respuesta `ok` comprueba la disponibilidad del API Server. La disponibilidad de Nginx se verificará por separado.

## 5. Crear el Namespace glosario

Primero comprueba si el nombre ya está ocupado.

```bash
kubectl get namespace glosario
```

Si recibes `NotFound`, puedes continuar con la creación. Si existe un Namespace llamado `glosario`, comprueba su procedencia antes de utilizarlo. Si pertenece a otra práctica o a otro usuario, detente y utiliza un entorno de laboratorio limpio.

### Ruta principal del episodio

```bash
kubectl create namespace glosario
kubectl get namespace glosario
kubectl get pods -n glosario
```

Salida orientativa:

```text
namespace/glosario created
NAME       STATUS   AGE
glosario   Active   5s
No resources found in glosario namespace.
```

La opción `-n glosario` indica el Namespace donde se ejecuta la operación. Los nodos pertenecen al clúster y quedan fuera de este ámbito.

Un Namespace por sí solo tampoco garantiza aislamiento completo de seguridad o de red.

## 6. Crear el Deployment web

Solicita dos réplicas de Nginx con el mismo comando del episodio.

```bash
kubectl create deployment web --image=nginx:alpine --replicas=2 -n glosario
```

Resultado esperado:

```text
deployment.apps/web created
```

Consulta la declaración registrada:

```bash
kubectl get deployment web -n glosario -o yaml
```

Busca estos campos en la salida:

```yaml
spec:
  replicas: 2
  template:
    metadata:
      labels:
        app: web
    spec:
      containers:
        - image: nginx:alpine
          name: nginx
```

El mensaje `created` confirma que la API aceptó la solicitud. Las réplicas pueden necesitar tiempo para estar preparadas.

### Identificar el ReplicaSet

```bash
kubectl get rs -n glosario
```

Salida orientativa durante el arranque:

```text
NAME             DESIRED   CURRENT   READY   AGE
web-7c8b9f6d54   2         2         0       4s
```

- `DESIRED` indica cuántas réplicas se solicitan.
- `CURRENT` indica cuántas réplicas contabiliza el controlador.
- `READY` indica cuántas están preparadas.

El Deployment gestiona el ReplicaSet. El controlador del ReplicaSet solicita la creación o eliminación de Pods para alcanzar la cantidad deseada.

### Identificar el nodo y el trabajo del Kubelet

```bash
kubectl get pods -n glosario -o wide
kubectl describe pods -n glosario -l app=web
```

Busca la columna `NODE` y la sección `Events`. Según el momento de la consulta, podrás encontrar eventos como:

```text
Normal  Scheduled  default-scheduler  Successfully assigned ...
Normal  Pulled     kubelet            ...
Normal  Created    kubelet            Created container nginx
Normal  Started    kubelet            Started container nginx
```

El Scheduler selecciona el nodo. El Kubelet de ese nodo trabaja con el motor de contenedores para iniciar Nginx y comunicar su estado.

Si un contenedor falla, el Kubelet puede reiniciarlo según su política. Si eliminas el Pod administrado, el controlador del ReplicaSet solicita otro Pod.

### Comprobar las dos réplicas

```bash
kubectl rollout status deployment/web -n glosario --timeout=120s
kubectl get deployment web -n glosario
kubectl get pods -n glosario
```

Salida orientativa:

```text
deployment "web" successfully rolled out

NAME   READY   UP-TO-DATE   AVAILABLE   AGE
web    2/2     2            2           30s

NAME                   READY   STATUS    RESTARTS   AGE
web-7c8b9f6d54-k2m9p   1/1     Running   0          30s
web-7c8b9f6d54-r8x4t   1/1     Running   0          30s
```

Los nombres, tiempos e IP son variables. Ambos Pods pueden terminar en el mismo nodo.

## 7. Distinguir Labels y Selectors

Muestra la etiqueta `app` como una columna adicional:

```bash
kubectl get pods -n glosario -L app
```

Los dos Pods deben mostrar `web` en la columna `APP`.

Ahora utiliza un selector correcto:

```bash
kubectl get pods -n glosario -l app=web
```

Resultado esperado: dos Pods.

Prueba una búsqueda equivocada:

```bash
kubectl get pods -n glosario -l app=tienda
```

Resultado esperado:

```text
No resources found in glosario namespace.
```

Vuelve a buscar la etiqueta correcta:

```bash
kubectl get pods -n glosario -l app=web -o name
```

Deben aparecer los dos nombres originales. Cambiar el filtro de consulta conserva intactos los recursos.

Recuerda que `-L app` muestra una columna y `-l app=web` filtra los resultados.

## 8. Crear el Service web

Expón el Deployment dentro del clúster:

```bash
kubectl expose deployment web --port=80 --target-port=80 --type=ClusterIP -n glosario
```

Resultado esperado:

```text
service/web exposed
```

Consulta su configuración:

```bash
kubectl get service web -n glosario
kubectl get service web -n glosario -o yaml
```

Salida orientativa:

```text
NAME   TYPE        CLUSTER-IP    EXTERNAL-IP   PORT(S)   AGE
web    ClusterIP   10.96.42.17   <none>        80/TCP    5s
```

Anota la `CLUSTER-IP` real para compararla después del reemplazo.

En la salida YAML identifica:

```yaml
spec:
  type: ClusterIP
  selector:
    app: web
  ports:
    - protocol: TCP
      port: 80
      targetPort: 80
```

El Service recibe conexiones TCP en el puerto `80` y las dirige al puerto `80` de los Pods seleccionados y preparados. Su dirección interna permanece estable durante la vida de este Service.

### Alternativa declarativa con los archivos incluidos

Si ya completaste los pasos 5 a 8 mediante comandos imperativos, continúa directamente con el paso 9.

Para repetir la creación desde un entorno limpio utilizando YAML, verifica primero el contexto y la disponibilidad del nombre `glosario`, como se explica en los pasos 4 y 5. Después ejecuta desde la carpeta del episodio:

```bash
kubectl create -f k8s/namespace.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl rollout status deployment/web -n glosario --timeout=120s
kubectl get deployment web -n glosario
kubectl get rs -n glosario
kubectl get pods -n glosario -o wide -L app
kubectl get service web -n glosario
```

El resultado debe ser equivalente al de la demostración imperativa. Conserva la `CLUSTER-IP` que obtengas.

## 9. Comprobar los destinos reales del Service

Consulta los EndpointSlices asociados al Service y compara sus direcciones con las IP de los Pods.

```bash
kubectl get endpointslices -n glosario -l kubernetes.io/service-name=web
kubectl get pods -n glosario -l app=web -o wide
```

Ejemplo de salida abreviada para un clúster IPv4:

```text
NAME        ADDRESSTYPE   PORTS   ENDPOINTS
web-h7p2m   IPv4          80      10.244.1.8,10.244.2.6

NAME                   READY   STATUS    IP           NODE
web-7c8b9f6d54-k2m9p   1/1     Running   10.244.1.8   worker-1
web-7c8b9f6d54-r8x4t   1/1     Running   10.244.2.6   worker-2
```

Para consultar las condiciones de disponibilidad de cada destino:

```bash
kubectl get endpointslices -n glosario -l kubernetes.io/service-name=web -o yaml
```

Busca `endpoints`, `addresses`, `targetRef.name` y `conditions.ready`.

Cuando el despliegue se haya estabilizado, debes identificar los dos Pods preparados como destinos del Service. En entornos con varias familias de direcciones pueden aparecer varios EndpointSlices.

## 10. Probar Nginx desde el interior del clúster

Crea el cliente temporal BusyBox dentro de `glosario`:

```bash
kubectl run cliente -n glosario --image=busybox:1.36 --restart=Never --rm -i -- wget -qO- http://web
```

Resultado esperado, abreviado:

```html
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
```

El cliente utiliza el DNS interno para resolver `web`. El Service dirige la conexión hacia uno de los Pods disponibles y Nginx devuelve su página de bienvenida.

La opción `--restart=Never` evita reiniciar el cliente al terminar. La combinación `--rm -i` permite ejecutar la consulta conectado al Pod y eliminarlo automáticamente al finalizar.

Comprueba que las dos réplicas de la aplicación permanecen activas:

```bash
kubectl get pods -n glosario
```

## 11. Experimento: eliminar un Pod y observar su reemplazo

### 11.1. Registrar el estado inicial

En tu primera terminal ejecuta:

```bash
kubectl config current-context
kubectl get deployment web -n glosario
kubectl get rs -n glosario
kubectl get pods -n glosario -l app=web -o wide
kubectl get service web -n glosario
```

Confirma que sigues en el clúster de laboratorio y anota los dos nombres de Pod, sus IP y la dirección del Service.

### 11.2. Iniciar el seguimiento

Abre una segunda terminal conectada al mismo contexto y ejecuta:

```bash
kubectl config current-context
kubectl get pods -n glosario -l app=web -w
```

Déjala abierta para observar las transiciones.

### 11.3. Eliminar solamente una réplica

Vuelve a la primera terminal y consulta los nombres actuales:

```bash
kubectl get pods -n glosario -l app=web -o wide
```

Copia el nombre real de uno de los dos Pods. Sustituye `NOMBRE_REAL_DEL_POD` en el siguiente comando antes de ejecutarlo:

```bash
kubectl delete pod NOMBRE_REAL_DEL_POD -n glosario
```

Por ejemplo, si tu Pod se llamara `web-7c8b9f6d54-k2m9p`, la orden sería:

```bash
kubectl delete pod web-7c8b9f6d54-k2m9p -n glosario
```

Ejecuta una sola eliminación. Conserva el Deployment, el ReplicaSet, el Service y la otra réplica.

### 11.4. Observar la recuperación

La segunda terminal puede mostrar una secuencia similar a esta:

```text
NAME                   READY   STATUS              RESTARTS   AGE
web-7c8b9f6d54-k2m9p   1/1     Terminating         0          4m
web-7c8b9f6d54-r8x4t   1/1     Running             0          4m
web-7c8b9f6d54-v5n3q   0/1     Pending             0          0s
web-7c8b9f6d54-v5n3q   0/1     ContainerCreating   0          1s
web-7c8b9f6d54-v5n3q   1/1     Running             0          3s
```

La velocidad y el orden de los eventos pueden variar. Pulsa `Ctrl+C` cuando veas las dos réplicas preparadas.

¿Qué ocurrió?

1. El controlador del ReplicaSet detectó que faltaba una réplica activa.
2. Solicitó la creación de un nuevo Pod mediante el API Server.
3. El Scheduler seleccionó un nodo disponible.
4. El Kubelet coordinó el arranque de Nginx mediante el motor de contenedores.
5. Kubernetes actualizó los destinos del Service para incorporar la réplica preparada.

Esta comparación continua entre el estado deseado y el observado se denomina **reconciliación**.

### 11.5. Verificar la recuperación y repetir la petición

```bash
kubectl rollout status deployment/web -n glosario --timeout=120s
kubectl get deployment web -n glosario
kubectl get rs -n glosario
kubectl get pods -n glosario -l app=web -o wide
kubectl get service web -n glosario
kubectl get endpointslices -n glosario -l kubernetes.io/service-name=web
```

Comprueba que el nuevo Pod aparece preparado, que el Deployment muestra `2/2` y que el Service conserva su dirección.

Repite exactamente la petición HTTP inicial:

```bash
kubectl run cliente -n glosario --image=busybox:1.36 --restart=Never --rm -i -- wget -qO- http://web
```

Debes volver a obtener `Welcome to nginx!`.

La identidad del Pod reemplazado cambia. Su IP también puede cambiar, aunque Kubernetes puede reutilizar una dirección disponible. Una IP diferente no es requisito para aprobar la práctica.

La nueva consulta demuestra que el acceso mediante `web` funciona después de la recuperación. Este experimento no garantiza que todas las conexiones existentes hayan sobrevivido al reemplazo.

## 12. Práctica individual

Repite el experimento eliminando una sola réplica y completa esta tabla con los valores de tu laboratorio.

| Evidencia | Antes de eliminar | Después de recuperar |
|---|---|---|
| Deployment READY | | |
| Nombre del Pod que vas a reemplazar y su sustituto | | |
| IP de ese Pod | | |
| Nombre de la réplica que permanece | | |
| CLUSTER-IP del Service | | |
| Destinos preparados en EndpointSlices | | |
| Resultado de `wget` | | |

### Criterios de éxito

- [ ] El Deployment recupera `READY 2/2` y ambos Pods muestran `1/1`.
- [ ] Identificas un Pod nuevo con un nombre diferente al eliminado.
- [ ] Obtienes nuevamente la página `Welcome to nginx!` mediante `http://web`.

Como comprobación adicional, verifica que el Service conserva su `CLUSTER-IP` y que los destinos preparados corresponden a los Pods actuales.

### Preguntas de repaso

1. ¿Quién reemplaza un Pod eliminado y cómo conoce la cantidad necesaria?
2. ¿Por qué utilizarías un Service para acceder a Nginx?
3. Si ambos Pods funcionan pero el Service carece de destinos preparados, ¿qué compararías primero?

<details>
<summary>Consultar respuestas</summary>

1. El controlador del ReplicaSet mantiene el número indicado en su especificación. El Deployment gestiona ese ReplicaSet de acuerdo con las réplicas declaradas.
2. El Service proporciona un nombre y una dirección interna estables durante su existencia, aunque se reemplacen los Pods.
3. Compararía `spec.selector` del Service con `metadata.labels` de los Pods dentro del mismo Namespace. Después comprobaría la preparación de los Pods y las condiciones de los EndpointSlices.

</details>

## 13. Solución de problemas

| Síntoma | Qué revisar |
|---|---|
| `connection refused` al consultar el clúster | Confirma el contexto y que el clúster local esté iniciado. |
| `Forbidden` | Comprueba que tu usuario tenga permisos para la operación indicada. |
| `AlreadyExists` al crear `glosario` | Revisa el Namespace existente y su procedencia antes de continuar. |
| Nodo `NotReady` | Consulta `kubectl describe nodes` y revisa sus condiciones. |
| Pod en `Pending` | Comprueba los recursos y los eventos `FailedScheduling`. |
| `ErrImagePull` o `ImagePullBackOff` | Revisa el acceso al registro y el nombre de la imagen. |
| El rollout supera 120 segundos | Consulta los estados y eventos de los Pods antes de repetirlo. |
| Faltan destinos del Service | Compara el selector, las etiquetas y las condiciones de preparación. |
| BusyBox devuelve `bad address` | Revisa el nombre `web`, el Namespace del cliente y el DNS interno. |
| La conexión HTTP expira | Comprueba EndpointSlices, puertos y conectividad interna. |
| `cliente` ya existe | Comprueba si quedó un cliente temporal de una ejecución interrumpida. |

Comandos de diagnóstico:

```bash
kubectl get pods -n glosario -o wide -L app
kubectl describe pods -n glosario -l app=web
kubectl get events -n glosario --sort-by=.metadata.creationTimestamp
kubectl describe service web -n glosario
kubectl get endpointslices -n glosario -l kubernetes.io/service-name=web -o yaml
```

Si una ejecución interrumpida dejó el cliente temporal, inspecciónalo primero:

```bash
kubectl get pod cliente -n glosario -o yaml
```

Si confirmas que corresponde al cliente BusyBox de este ejercicio, puedes eliminarlo antes de repetir la prueba:

```bash
kubectl delete pod cliente -n glosario
```

## 14. Limpiar el laboratorio

Vuelve a confirmar el contexto y revisa los recursos antes de eliminar nada.

```bash
kubectl config current-context
kubectl get namespace glosario
kubectl get all -n glosario
kubectl get endpointslices -n glosario
```

`kubectl get all` muestra los recursos habituales, pero no incluye todos los tipos de recursos posibles. Puedes consultar los tipos disponibles con:

```bash
kubectl api-resources --namespaced=true --verbs=list -o name
```

**Elimina el Namespace únicamente si lo creaste para esta práctica y confirmaste que contiene exclusivamente los recursos del ejercicio y los recursos automáticos de Kubernetes.** Eliminarlo borra todo su contenido.

```bash
kubectl delete namespace glosario
```

Resultado esperado:

```text
namespace "glosario" deleted
```

Comprueba la eliminación:

```bash
kubectl get namespace glosario
```

Resultado esperado:

```text
Error from server (NotFound): namespaces "glosario" not found
```

Si el Namespace debe conservarse, elimina únicamente los recursos que confirmaste haber creado para esta práctica:

```bash
kubectl delete service web -n glosario --ignore-not-found
kubectl delete deployment web -n glosario --ignore-not-found
```

La eliminación del Deployment provoca la eliminación en cascada de sus ReplicaSets y Pods administrados. Los nodos y el clúster permanecen disponibles.

## Documentación oficial

- [Componentes de Kubernetes](https://kubernetes.io/docs/concepts/overview/components/)
- [Namespaces](https://kubernetes.io/docs/concepts/overview/working-with-objects/namespaces/)
- [Imágenes de contenedor](https://kubernetes.io/docs/concepts/containers/images/)
- [Pods](https://kubernetes.io/docs/concepts/workloads/pods/)
- [Deployments](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/)
- [ReplicaSets](https://kubernetes.io/docs/concepts/workloads/controllers/replicaset/)
- [Labels y Selectors](https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/)
- [Services](https://kubernetes.io/docs/concepts/services-networking/service/)
- [EndpointSlices](https://kubernetes.io/docs/concepts/services-networking/endpoint-slices/)
- [Referencia oficial de kubectl](https://kubernetes.io/docs/reference/kubectl/)

## Próximo episodio

**Episodio 5 · Montaje de entorno local guiado paso a paso en Windows, macOS y Linux.**
