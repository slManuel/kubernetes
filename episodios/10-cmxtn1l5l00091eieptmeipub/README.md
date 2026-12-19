# Episodio 10 · Crea Namespaces en Kubernetes y separa desarrollo, pruebas y producción

**Curso:** Kubernetes · Módulo 2 · ManolitoAprende

[Repositorio oficial del curso](https://github.com/slManuel/kubernetes) · [Carpeta del episodio 10](https://github.com/slManuel/kubernetes/tree/main/episodios/10-cmxtn1l5l00091eieptmeipub)

## Objetivos

Al terminar este laboratorio podrás:

- Crear los Namespaces `dev` y `staging` mediante un manifiesto YAML.
- Ejecutar dos Pods llamados `web` en diferentes Namespaces.
- Comparar consultas con `-n dev` y `-A`.
- Cambiar y restaurar el Namespace predeterminado del contexto activo.
- Identificar recursos de ámbito de clúster y recursos asociados a un Namespace.
- Comprobar mediante una petición HTTP si existe comunicación entre ambos entornos.

**Meta observable:** tener dos Pods `web` en estado `Running`, distinguirlos mediante la columna `NAMESPACE`, comprobar el destino de las consultas y verificar la conectividad entre ellos cuando la red del laboratorio lo permita.

## 1. Comprende el escenario

Imagina dos edificios que tienen una oficina número 101. El número puede repetirse porque cada edificio proporciona un ámbito diferente.

En Kubernetes sucede algo similar con los nombres de los Pods.

| Namespace | Finalidad | Pod del laboratorio |
|---|---|---|
| `dev` | Desarrollo y experimentación | `web` |
| `staging` | Validación y pruebas | `web` |
| `prod` | Atención a usuarios reales | Referencia conceptual |

En este episodio solamente crearemos `dev` y `staging`.

Un Namespace proporciona un ámbito lógico para los nombres de determinados recursos. Los Pods de ambos entornos pueden compartir un mismo nodo físico o virtual.

Los nombres `dev`, `staging` y `prod` son convenciones. Kubernetes no les asigna automáticamente políticas de seguridad, infraestructura independiente ni procesos de promoción de versiones.

En una organización, producción también podría ejecutarse en un clúster independiente según las necesidades de seguridad, disponibilidad y aislamiento de fallos.

## 2. Requisitos

- Un clúster local de Kubernetes operativo, como el preparado en los episodios anteriores.
- `kubectl` instalado y configurado para acceder al clúster.
- Acceso de escritura al kubeconfig que vas a modificar.
- Permisos para crear, consultar y eliminar Namespaces, crear y consultar Pods, ejecutar comandos dentro de ellos y realizar las consultas globales del ejercicio.
- Disponibilidad de la imagen `nginx:alpine` en los nodos o acceso para descargarla.
- Los nombres `dev` y `staging` disponibles en el clúster.
- Git si vas a clonar el repositorio.

Puedes ejecutar los comandos de `kubectl` en Bash, Zsh o PowerShell. En la prueba HTTP sustituirás manualmente la dirección IP del ejemplo por la obtenida en tu laboratorio.

> **Seguridad:** utiliza un clúster local de práctica. No ejecutes este laboratorio en producción ni reutilices Namespaces compartidos. La limpieza elimina los Namespaces y los recursos que contienen.

## 3. Descarga los archivos del episodio

Abre el [repositorio indicado en la descripción del video](https://github.com/slManuel/kubernetes), localiza el episodio 10 y consulta este README.

Si todavía no tienes el repositorio, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/10-cmxtn1l5l00091eieptmeipub
```

Si ya lo clonaste, ejecuta desde la raíz del repositorio:

```bash
cd episodios/10-cmxtn1l5l00091eieptmeipub
```

Comprueba el contenido de la carpeta:

```bash
ls
```

Debes encontrar estos archivos:

```text
README.md
namespaces.yaml
```

Ejecuta el resto del laboratorio desde esta carpeta.

## 4. Confirma el contexto antes de crear recursos

Consulta el contexto activo y los contextos disponibles:

```bash
kubectl config current-context
kubectl config get-contexts
```

Ejemplo de salida:

```text
CURRENT   NAME          CLUSTER   AUTHINFO   NAMESPACE
*         laboratorio   local     usuario
```

El asterisco identifica el contexto activo. Los nombres de tu equipo pueden ser diferentes.

**Anota los valores originales antes de continuar.** Los necesitarás para restaurar la configuración.

| Campo | Valor que debes guardar |
|---|---|
| `NAME` | Nombre exacto del contexto activo |
| `CLUSTER` | Clúster al que apunta |
| `AUTHINFO` | Usuario configurado |
| `NAMESPACE` | Valor exacto o indicación de que estaba vacío |

Un Namespace vacío en el contexto normalmente hace que `kubectl` utilice `default` para los recursos que requieren ese ámbito. Conserva la distinción entre un campo vacío y el valor explícito `default`.

Si el contexto apunta a producción o a otro clúster que no sea el laboratorio, detente y selecciona el contexto correcto antes de continuar.

## 5. Inspecciona los Namespaces existentes

```bash
kubectl get namespaces
```

También puedes utilizar su abreviatura:

```bash
kubectl get ns
```

Ejemplo de salida:

```text
NAME              STATUS   AGE
default           Active   2d
kube-node-lease   Active   2d
kube-public       Active   2d
kube-system       Active   2d
```

La cantidad y antigüedad de los Namespaces pueden variar.

| Namespace | Función |
|---|---|
| `default` | Ámbito habitual cuando no se especifica otro |
| `kube-system` | Recursos utilizados por componentes del sistema |
| `kube-public` | Información que puede requerir acceso amplio dentro del clúster |
| `kube-node-lease` | Objetos Lease relacionados con la actividad de los nodos |

Deja intactos estos espacios de nombres.

Comprueba específicamente que los nombres del ejercicio estén disponibles:

```bash
kubectl get ns dev staging
```

Antes de iniciar un laboratorio nuevo, esperamos recibir `NotFound` para ambos nombres. En este caso, el comando termina con un código de salida distinto de cero porque los objetos todavía no existen.

> Si aparece `dev` o `staging`, detente y revisa su procedencia. Utiliza un clúster de práctica donde ambos nombres estén disponibles. Un error `Forbidden` tampoco confirma que los nombres estén libres.

## 6. Crea los Namespaces mediante YAML

La creación imperativa de un Namespace podría hacerse con `kubectl create namespace dev`. **No ejecutes ese comando en esta práctica.** Utilizaremos el archivo declarativo incluido en el episodio.

Abre `namespaces.yaml` y revisa su contenido:

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: dev
---
apiVersion: v1
kind: Namespace
metadata:
  name: staging
```

- `apiVersion: v1` identifica la versión de la API utilizada.
- `kind: Namespace` indica el tipo de objeto.
- `metadata.name` establece el nombre de cada entorno.
- `---` separa los dos documentos YAML.

Los propios Namespaces tienen ámbito de clúster. Por eso ninguno de los documentos contiene `metadata.namespace`.

### Aplica el manifiesto

```bash
kubectl apply -f namespaces.yaml
```

Resultado esperado en la primera ejecución:

```text
namespace/dev created
namespace/staging created
```

Si alguna creación falla, revisa la salida completa. Los documentos se procesan como objetos independientes y uno podría haberse creado aunque el otro haya fallado.

### Verifica el estado real

```bash
kubectl get ns dev staging
```

Resultado esperado:

```text
NAME      STATUS   AGE
dev       Active   12s
staging   Active   12s
```

Ambos deben aparecer en estado `Active`. La antigüedad variará.

### Repite la aplicación

```bash
kubectl apply -f namespaces.yaml
```

Si las definiciones permanecen iguales, normalmente obtendrás:

```text
namespace/dev unchanged
namespace/staging unchanged
```

El segundo `apply` conserva los objetos existentes sin crear duplicados.

### Consulta desarrollo antes de desplegar la aplicación

```bash
kubectl get pods -n dev
```

Resultado esperado:

```text
No resources found in dev namespace.
```

El Namespace existe y está activo, aunque todavía no contiene Pods.

## 7. Crea dos Pods con el mismo nombre

Crea un Pod temporal de Nginx en desarrollo:

```bash
kubectl run web --image=nginx:alpine -n dev
```

Resultado esperado:

```text
pod/web created
```

Repite la operación en pruebas cambiando únicamente el Namespace:

```bash
kubectl run web --image=nginx:alpine -n staging
```

Resultado esperado:

```text
pod/web created
```

Ahora existen dos objetos independientes:

```text
dev/web
staging/web
```

Kubernetes permite repetir el nombre `web` porque cada Pod pertenece a un Namespace diferente. Un segundo Pod llamado `web` dentro de `dev` produciría un error `AlreadyExists` mientras el primero exista.

### Espera a que ambos estén preparados

La confirmación `created` indica que Kubernetes aceptó la creación. Comprueba ahora la condición `Ready`:

```bash
kubectl wait -n dev --for=condition=Ready pod/web --timeout=120s
kubectl wait -n staging --for=condition=Ready pod/web --timeout=120s
```

Salida esperada para cada comando:

```text
pod/web condition met
```

Si vence el tiempo de espera, consulta el estado antes de continuar:

```bash
kubectl get pod web -n dev
kubectl get pod web -n staging
kubectl describe pod web -n dev
kubectl describe pod web -n staging
```

Revisa especialmente la sección `Events`. Una descarga pendiente o un error `ImagePullBackOff` puede impedir que el contenedor arranque. Repite los comandos `wait` después de resolver el problema.

## 8. Compara una consulta local con una global

### Consulta solamente desarrollo

```bash
kubectl get pods -n dev
```

Ejemplo de salida:

```text
NAME   READY   STATUS    RESTARTS   AGE
web    1/1     Running   0          45s
```

La opción `-n dev` limita la consulta al Namespace `dev`.

### Consulta todos los Namespaces

```bash
kubectl get pods -A
```

`-A` equivale a `--all-namespaces`.

Ejemplo abreviado de salida:

```text
NAMESPACE     NAME             READY   STATUS    RESTARTS   AGE
dev           web              1/1     Running   0          1m
kube-system   coredns-xxxxx    1/1     Running   0          2d
staging       web              1/1     Running   0          1m
```

Busca la columna `NAMESPACE`. Debes encontrar una fila `web` en `dev` y otra en `staging`.

| Comando | Alcance |
|---|---|
| `kubectl get pods` | Namespace predeterminado del contexto |
| `kubectl get pods -n dev` | Solamente desarrollo |
| `kubectl get pods -n staging` | Solamente pruebas |
| `kubectl get pods -A` | Todos los Namespaces del clúster, si tienes autorización |

Estas consultas mantienen intactos los Pods y la configuración del contexto.

## 9. Cambia el Namespace predeterminado

Guarda `dev` como preferencia del contexto activo:

```bash
kubectl config set-context --current --namespace=dev
```

Ejemplo de salida:

```text
Context "laboratorio" modified.
```

`--current` selecciona el contexto activo y `--namespace=dev` establece el nuevo valor en kubeconfig. Esta modificación permanece guardada para las siguientes sesiones que utilicen ese contexto.

Comprueba la configuración:

```bash
kubectl config view --minify
```

Busca el apartado `contexts`. Ejemplo del fragmento relevante:

```yaml
contexts:
- context:
    cluster: local
    namespace: dev
    user: usuario
  name: laboratorio
```

El clúster y el usuario deben coincidir con los anotados al inicio. Evita compartir información de autenticación de tu kubeconfig.

### Ejecuta una consulta sin indicar Namespace

```bash
kubectl get pods
```

Ahora debes encontrar `web` en desarrollo.

```text
NAME   READY   STATUS    RESTARTS   AGE
web    1/1     Running   0          3m
```

### Cambia el destino de una sola consulta

```bash
kubectl get pods -n staging
kubectl get pods
kubectl config get-contexts
```

La primera consulta apunta a `staging`. La segunda vuelve a utilizar `dev`. La fila marcada con `*` debe conservar `dev` en la columna `NAMESPACE`.

La opción explícita `-n` tiene prioridad para la ejecución correspondiente, sin modificar la preferencia guardada.

## 10. Descubre qué recursos pertenecen a un Namespace

Consulta los tipos de recursos disponibles en la API de tu clúster:

```bash
kubectl api-resources
```

Localiza la columna `NAMESPACED`.

Ejemplo abreviado:

```text
NAME         NAMESPACED   KIND
namespaces   false        Namespace
nodes        false        Node
pods         true         Pod
services     true         Service
```

`api-resources` muestra los tipos de recursos que ofrece la API. Para consultar objetos concretos utilizamos comandos como `kubectl get pods`.

### Recursos asociados a un Namespace

```bash
kubectl api-resources --namespaced=true -o name
```

Entre los resultados encontrarás:

```text
configmaps
pods
services
```

### Recursos de ámbito de clúster

```bash
kubectl api-resources --namespaced=false -o name
```

Entre los resultados encontrarás:

```text
namespaces
nodes
persistentvolumes
```

La lista completa depende de las APIs instaladas en tu clúster.

### Compruébalo con los nodos

```bash
kubectl get nodes
```

Aunque tu Namespace predeterminado sea `dev`, este comando consulta los nodos del clúster.

Un Node tiene un nombre único dentro del clúster. Del mismo modo, solamente puede existir un Namespace llamado `dev` en ese clúster.

Si recibes `Forbidden`, revisa los permisos de tu usuario para consultar recursos de ámbito global.

## 11. Comprueba la comunicación entre Namespaces

Vamos a enviar una petición HTTP desde `dev/web` hasta `staging/web` utilizando la IP actual del Pod de destino.

```text
dev/web  ───── HTTP GET / · TCP 80 ─────>  staging/web
```

### Obtén la IP de destino

```bash
kubectl get pod web -n staging -o wide
```

Ejemplo abreviado:

```text
NAME   READY   STATUS    IP            NODE
web    1/1     Running   10.244.0.23   nodo-local
```

Copia la dirección de la columna `IP` de tu propia salida. La dirección `10.244.0.23` es solamente un ejemplo.

Comprueba que el Pod esté preparado y que tenga una IP asignada antes de continuar.

### Envía la petición desde desarrollo

**Sustituye `10.244.0.23` por la IP real del Pod `web` de `staging`.**

```bash
kubectl exec -n dev web -- wget -T 5 -qO- http://10.244.0.23
```

Si tu Pod utiliza una dirección IPv6, delimítala con corchetes en la URL, por ejemplo `http://[fd00::23]/`, utilizando siempre la dirección real.

El comando se interpreta de la siguiente manera:

| Fragmento | Función |
|---|---|
| `kubectl exec` | Solicita ejecutar un comando dentro de un contenedor |
| `-n dev web` | Selecciona el Pod de origen en desarrollo |
| `--` | Separa las opciones de kubectl del comando interno |
| `wget` | Realiza la petición HTTP desde el contenedor |
| `-T 5` | Configura un tiempo de espera de cinco segundos para las operaciones de red de wget |
| `-qO-` | Reduce los mensajes y escribe el contenido recibido en la terminal |
| `http://10.244.0.23` | Dirección de ejemplo del Nginx de pruebas en el puerto TCP 80 |

La solicitud de `exec` utiliza la API de Kubernetes. La petición HTTP hacia Nginx se origina dentro de `dev/web`.

### Resultado esperado

Si la red del laboratorio permite la comunicación, recibirás el HTML de bienvenida de Nginx. Busca un fragmento similar a este:

```html
<title>Welcome to nginx!</title>
```

O bien:

```html
<h1>Welcome to nginx!</h1>
```

**Conclusión:** el Pod de desarrollo pudo comunicarse con el Pod de pruebas a pesar de pertenecer a Namespaces diferentes. La separación lógica de nombres, por sí sola, no garantiza aislamiento de tráfico.

La IP de un Pod puede cambiar cuando se recrea. En este ejercicio se utiliza directamente para observar la comunicación.

### Si la petición falla

Ejecuta las comprobaciones del episodio:

```bash
kubectl get pod web -n dev
kubectl get pod web -n staging -o wide
kubectl get networkpolicy -n dev
kubectl get networkpolicy -n staging
```

| Síntoma | Qué comprobar |
|---|---|
| `Forbidden` al ejecutar `exec` | Permisos del usuario sobre la operación `pods/exec` |
| `wget: not found` o ejecutable inexistente | Disponibilidad de `wget` dentro del contenedor de origen |
| `timeout` | IP de destino, conectividad entre Pods y controles de red |
| `Connection refused` | Estado del servidor de destino y disponibilidad del puerto 80 |
| `Pending` o IP vacía | Programación y preparación del Pod de destino |
| `ImagePullBackOff` | Descarga de la imagen y eventos del Pod |

Si no aparecen NetworkPolicies, todavía podrían existir otros controles o problemas de red. Un timeout aislado no demuestra que los Namespaces bloqueen el tráfico.

Para restringir comunicaciones se pueden utilizar **NetworkPolicies** junto con una implementación de red que las haga cumplir. Para controlar quién puede consultar o modificar recursos mediante la API se utiliza, entre otros mecanismos, **RBAC**.

Este laboratorio mantiene la configuración de seguridad existente y no instala políticas adicionales.

## 12. Desafío práctico

Antes de consultar la solución, intenta completar estas tareas:

1. Configura `staging` como Namespace predeterminado.
2. Comprueba el cambio en el contexto activo.
3. Consulta los Pods sin indicar un Namespace.
4. Consulta desarrollo mediante `-n dev`.
5. Comprueba que la preferencia siga siendo `staging`.
6. Recupera `dev` como Namespace predeterminado.
7. Localiza los dos Pods `web` mediante una única consulta global.

<details>
<summary>Mostrar solución del desafío</summary>

```bash
kubectl config set-context --current --namespace=staging
kubectl config get-contexts
kubectl get pods
kubectl get pods -n dev
kubectl config get-contexts
kubectl config set-context --current --namespace=dev
kubectl config get-contexts
kubectl get pods -A
```

La primera consulta sin `-n` utiliza `staging`. La consulta explícita utiliza `dev` y conserva la preferencia anterior. Después del último cambio, el contexto vuelve a utilizar `dev`.

La consulta global debe mostrar los dos Pods `web` en filas diferentes, identificados por la columna `NAMESPACE`.

</details>

### Criterios de éxito

- [ ] `dev` y `staging` aparecen en estado `Active`.
- [ ] Existe un Pod `web` preparado y en ejecución en cada entorno.
- [ ] Puedes explicar qué Namespace utiliza cada consulta del desafío.
- [ ] Has comprobado que `-n dev` no modifica la preferencia guardada.
- [ ] `kubectl get pods -A` permite localizar ambos Pods.
- [ ] Puedes identificar `pods` como recurso asociado a un Namespace y `nodes` como recurso global.
- [ ] Has obtenido la respuesta HTTP de Nginx o identificado qué condición del laboratorio impide completar la prueba de conectividad.
- [ ] Comprendes por qué un Namespace por sí solo no garantiza aislamiento de red.

## 13. Restaura la configuración original

Realiza este paso **antes de eliminar los Namespaces**.

Comprueba nuevamente el contexto:

```bash
kubectl config current-context
kubectl config get-contexts
```

Confirma que el contexto activo coincide con el que anotaste al comenzar. Si ha cambiado, detente y recupera el contexto del laboratorio antes de modificar su configuración.

Elige únicamente el caso que corresponda a tu configuración inicial.

### Caso A. El Namespace original era `default` explícitamente

```bash
kubectl config set-context --current --namespace=default
```

### Caso B. El Namespace original tenía otro valor

Sustituye `mi-namespace-original` por el nombre exacto que anotaste al inicio:

```bash
kubectl config set-context --current --namespace=mi-namespace-original
```

### Caso C. El Namespace original estaba vacío

Elimina la preferencia guardada utilizando el nombre real del contexto.

Si tu contexto se llama `laboratorio`, ejecuta:

```bash
kubectl config unset contexts.laboratorio.namespace
```

Sustituye `laboratorio` por el nombre real de tu contexto. Si el nombre contiene puntos y `unset` no reconoce correctamente la ruta, puedes limpiar la preferencia del contexto activo con:

```bash
kubectl config set-context --current --namespace=""
```

### Verifica la restauración

```bash
kubectl config get-contexts
kubectl config view --minify
```

Compara el contexto, el clúster, el usuario y el Namespace con los valores originales. Si el Namespace estaba vacío, la columna `NAMESPACE` debe volver a quedar vacía.

## 14. Limpia el laboratorio

Confirma por última vez el contexto y revisa los entornos que vas a eliminar:

```bash
kubectl config current-context
kubectl get ns dev staging
kubectl get pods -n dev
kubectl get pods -n staging
```

Cada Namespace debería contener el Pod `web` creado durante la práctica. La consulta de Pods no enumera todos los tipos de recursos que podría contener un Namespace.

> **Advertencia:** eliminar un Namespace también elimina los recursos que contiene. Continúa únicamente si ambos Namespaces fueron creados exclusivamente para este laboratorio y siguen siendo de uso exclusivo. Si son compartidos o tienes dudas sobre su procedencia, no ejecutes la eliminación.

Elimina los dos Namespaces definidos en el archivo:

```bash
kubectl delete -f namespaces.yaml
```

Salida esperada:

```text
namespace "dev" deleted
namespace "staging" deleted
```

La eliminación puede tardar. Durante el proceso, los Namespaces pueden aparecer en estado `Terminating`.

Comprueba que hayan desaparecido:

```bash
kubectl get ns dev staging
```

Resultado esperado una vez finalizada la eliminación:

```text
Error from server (NotFound): namespaces "dev" not found
Error from server (NotFound): namespaces "staging" not found
```

En esta comprobación final, ambos errores `NotFound` son el resultado esperado.

Verifica también los Namespaces restantes y la configuración del contexto:

```bash
kubectl get ns
kubectl config get-contexts
```

Los Namespaces del sistema deben permanecer intactos y tu contexto debe conservar su configuración original.

## 15. Repaso final

| Concepto | Qué debes recordar |
|---|---|
| Contexto | Define la conexión y puede guardar un Namespace predeterminado |
| Namespace | Organiza determinados recursos y delimita sus nombres |
| `-n dev` | Selecciona desarrollo para una ejecución concreta |
| `-A` | Consulta todos los Namespaces cuando la operación y los permisos lo permiten |
| `api-resources` | Permite descubrir tipos de recursos y su ámbito |
| Node | Recurso de ámbito de clúster |
| NetworkPolicy | Permite definir restricciones de tráfico cuando la red las implementa |
| RBAC | Permite controlar autorizaciones sobre la API |

### Preguntas de comprobación

1. Si `kubectl get pods` devuelve una lista vacía, ¿qué revisarías antes de asumir que eliminaron tu aplicación?
2. ¿Por qué pueden existir dos Pods llamados `web` en Namespaces diferentes, pero dos Nodes del mismo clúster no pueden compartir nombre?
3. ¿Qué mecanismo investigarías para restringir el tráfico entre desarrollo y producción?

## Documentación oficial

Consulta las referencias oficiales para revisar el comportamiento y las opciones correspondientes a tu versión de Kubernetes:

- [Namespaces](https://kubernetes.io/docs/concepts/overview/working-with-objects/namespaces/)
- [Administración de Namespaces](https://kubernetes.io/docs/tasks/administer-cluster/namespaces/)
- [Organización del acceso mediante kubeconfig](https://kubernetes.io/docs/concepts/configuration/organize-cluster-access-kubeconfig/)
- [kubectl config set-context](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_config/kubectl_config_set-context/)
- [kubectl config unset](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_config/kubectl_config_unset/)
- [kubectl api-resources](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_api-resources/)
- [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)
- [Autorización mediante RBAC](https://kubernetes.io/docs/reference/access-authn-authz/rbac/)

---

**Siguiente episodio:** Episodio 11 · ¿Qué es realmente un Pod en Kubernetes?
