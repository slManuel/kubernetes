# Kubernetes #15 — Extrae información con JSONPath, custom-columns y kubectl get

**Módulo 2 · Contenedores, kubectl, Namespaces y Ciclo de Vida de los Pods**

## Objetivo

Construir un inventario de Pods que muestre el nombre, el nodo asignado, la dirección IP y las imágenes de todos sus contenedores regulares.

Al terminar podrás obtener tres filas ordenadas, comprobar sus valores contra el JSON de Kubernetes y diagnosticar una ruta JSONPath incorrecta.

## Archivos del episodio

| Archivo | Función |
|---|---|
| `README.md` | Laboratorio paso a paso, verificaciones y práctica. |
| `consultas.sh` | Script Bash reutilizable para generar el inventario. |

## 1. Requisitos y preparación

Necesitas:

- Un clúster de Kubernetes de laboratorio operativo.
- `kubectl` instalado y configurado para acceder al clúster.
- Permisos para crear y eliminar el Namespace de práctica, crear Pods y consultar sus datos.
- Una terminal Bash. En Windows puedes utilizar WSL o Git Bash con acceso a tu configuración de Kubernetes.
- Git para clonar el repositorio.
- `jq` únicamente para la sección alternativa de procesamiento JSON.

Puedes acceder al [repositorio oficial del curso](https://github.com/slManuel/kubernetes) desde el enlace de la descripción del episodio.

Si todavía no tienes el repositorio, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes
```

Desde la raíz del repositorio, entra en la carpeta del episodio 15:

```bash
cd episodios/15-consultas-jsonpath-y-columnas
ls -l README.md consultas.sh
```

Ejecuta los siguientes pasos en la misma terminal Bash para conservar las variables que iremos definiendo.

## 2. Comprueba el contexto activo

Antes de crear recursos, verifica a qué clúster estás conectado.

```bash
kubectl config current-context
kubectl get namespace inventario
```

Confirma que el contexto corresponde a tu laboratorio.

Si el Namespace todavía no existe, el resultado esperado de la segunda consulta es similar a este:

```text
Error from server (NotFound): namespaces "inventario" not found
```

Si ya existe, revisa su contenido:

```bash
kubectl get all -n inventario
kubectl get pods -n inventario --show-labels
```

`kubectl get all` muestra los tipos de recursos habituales, pero no constituye un inventario exhaustivo del Namespace.

**Para reproducir este laboratorio, utiliza un Namespace nuevo y exclusivo.** Si `inventario` pertenece a otro ejercicio o aplicación, detente y utiliza un clúster de laboratorio donde ese nombre esté disponible. No elimines recursos preexistentes.

Si recibes `Forbidden` o un error de conexión, resuelve el problema de acceso antes de continuar.

## 3. Crea los tres Pods de práctica

Crea el Namespace exclusivamente para este ejercicio:

```bash
kubectl create namespace inventario
```

Resultado esperado:

```text
namespace/inventario created
```

Crea los tres Pods con la etiqueta común `app=web`.

```bash
kubectl run web-a -n inventario --image=nginx:alpine \
  --labels=app=web

kubectl run web-b -n inventario --image=nginx:alpine \
  --labels=app=web

kubectl run web-c -n inventario --image=nginx:stable-alpine \
  --labels=app=web
```

Resultado esperado:

```text
pod/web-a created
pod/web-b created
pod/web-c created
```

El conjunto de recursos será el siguiente:

| Pod | Imagen | Etiqueta |
|---|---|---|
| `web-a` | `nginx:alpine` | `app=web` |
| `web-b` | `nginx:alpine` | `app=web` |
| `web-c` | `nginx:stable-alpine` | `app=web` |

Espera hasta 120 segundos a que los Pods estén preparados:

```bash
kubectl wait -n inventario --for=condition=Ready \
  pod -l app=web --timeout=120s
```

Resultado esperado, con un orden que puede variar:

```text
pod/web-a condition met
pod/web-b condition met
pod/web-c condition met
```

Si se agota el tiempo, inspecciona los recursos antes de continuar:

```bash
kubectl get pods -n inventario -o wide
kubectl describe pods -n inventario -l app=web
kubectl get events -n inventario --sort-by=.metadata.creationTimestamp
```

Revisa los eventos de descarga de imágenes, asignación de nodos y creación de contenedores. Cuando hayas resuelto el problema, repite `kubectl wait`.

## 4. Compara la salida normal y la vista ampliada

Consulta los Pods:

```bash
kubectl get pods -n inventario
```

Aplica el selector que identifica nuestra aplicación:

```bash
kubectl get pods -n inventario -l app=web
```

Ambas consultas deben devolver los tres Pods en este Namespace exclusivo.

Amplía las columnas disponibles:

```bash
kubectl get pods -n inventario -o wide
```

Ejemplo simplificado de las columnas relevantes:

```text
NAME    READY   STATUS    IP           NODE
web-a   1/1     Running   10.244.1.5   worker-1
web-b   1/1     Running   10.244.1.6   worker-1
web-c   1/1     Running   10.244.2.4   worker-2
```

Las direcciones IP y los nombres de los nodos dependen de tu clúster. En un laboratorio de un solo nodo, los tres Pods pueden compartir el mismo nodo.

Guarda estos valores como referencia para comprobar las consultas posteriores.

## 5. Inspecciona el JSON de Kubernetes

`kubectl` utiliza el contexto activo para consultar la API de Kubernetes. La ruta correspondiente a la colección de Pods del laboratorio es `GET /api/v1/namespaces/inventario/pods`.

Solicita la representación JSON:

```bash
kubectl get pods -n inventario -o json
```

Busca la propiedad `items`. Contiene una lista de objetos, uno por cada Pod.

Ahora consulta únicamente `web-a`:

```bash
kubectl get pod web-a -n inventario -o json
```

Este es un extracto ilustrativo del objeto individual:

```json
{
  "kind": "Pod",
  "metadata": {
    "name": "web-a"
  },
  "spec": {
    "nodeName": "worker-1",
    "containers": [
      {
        "name": "web-a",
        "image": "nginx:alpine"
      }
    ]
  },
  "status": {
    "phase": "Running",
    "podIP": "10.244.1.5"
  }
}
```

Localiza los cuatro campos del inventario:

| Información | Ruta dentro de un Pod |
|---|---|
| Nombre | `.metadata.name` |
| Nodo asignado | `.spec.nodeName` |
| Dirección IP | `.status.podIP` |
| Imágenes de contenedores regulares | `.spec.containers[*].image` |

`metadata` contiene la identificación del recurso, `spec` recoge su configuración y `status` refleja su estado observado.

El campo `containers` es una lista. El comodín `[*]` permite recuperar todas sus imágenes, incluso cuando un Pod tiene varios contenedores regulares.

## 6. Extrae valores con JSONPath

### Consulta un Pod individual

```bash
kubectl get pod web-a -n inventario \
  -o jsonpath='{.metadata.name}'
echo
```

Resultado esperado:

```text
web-a
```

Puedes incorporar el salto de línea directamente en la plantilla:

```bash
kubectl get pod web-a -n inventario \
  -o jsonpath='{.metadata.name}{"\n"}'
```

Las comillas simples protegen la expresión JSONPath frente a la interpretación de Bash.

### Consulta el primer elemento de una colección

```bash
kubectl get pods -n inventario \
  -o jsonpath='{.items[0].metadata.name}{"\n"}'
```

El índice `0` representa el primer elemento. Los siguientes utilizan los índices `1` y `2`.

El resultado podría ser `web-a`, pero la posición de un Pod dentro de una lista no constituye una garantía de identidad. Para consultar un Pod específico, utiliza su nombre.

### Consulta todos los nombres

```bash
kubectl get pods -n inventario \
  -o jsonpath='{.items[*].metadata.name}{"\n"}'
```

Ejemplo de salida:

```text
web-a web-b web-c
```

## 7. Construye una fila por Pod con range

Extraer todos los nombres y todas las IP en listas independientes puede producir asociaciones incorrectas si algún Pod todavía carece de IP.

`range` permite procesar cada objeto individualmente y mantener juntos sus campos.

### Un nombre por línea

```bash
kubectl get pods -n inventario \
  -o jsonpath='{range .items[*]}{.metadata.name}{"\n"}{end}'
```

Resultado ilustrativo:

```text
web-a
web-b
web-c
```

### Añade el nodo

```bash
ruta='{range .items[*]}{.metadata.name}{"\t"}'
ruta+='{.spec.nodeName}{"\n"}{end}'

kubectl get pods -n inventario -o jsonpath="$ruta"
```

Ejemplo de salida:

```text
web-a   worker-1
web-b   worker-1
web-c   worker-2
```

### Completa el inventario

Vuelve a definir `ruta` desde cero:

```bash
ruta='{range .items[*]}{.metadata.name}{"\t"}'
ruta+='{.spec.nodeName}{"\t"}'
ruta+='{.status.podIP}{"\t"}'
ruta+='{.spec.containers[*].image}{"\n"}{end}'

kubectl get pods -n inventario -o jsonpath="$ruta"
```

Ejemplo de salida tabulada:

```text
web-a   worker-1   10.244.1.5   nginx:alpine
web-b   worker-1   10.244.1.6   nginx:alpine
web-c   worker-2   10.244.2.4   nginx:stable-alpine
```

Cada componente cumple una función:

| Expresión | Función |
|---|---|
| `{range .items[*]}` | Inicia el recorrido de todos los Pods. |
| `{.metadata.name}` | Obtiene el nombre del Pod actual. |
| `{"\t"}` | Inserta una tabulación. |
| `{.spec.nodeName}` | Obtiene el nodo asignado. |
| `{.status.podIP}` | Obtiene la IP principal del Pod. |
| `{.spec.containers[*].image}` | Recupera todas las imágenes de contenedores regulares. |
| `{"\n"}` | Termina la fila. |
| `{end}` | Cierra el recorrido. |

Comprueba que aparecen tres filas y compara las IP y los nodos con `kubectl get pods -n inventario -o wide`.

## 8. Diagnostica una ruta inexistente

En esta sección provocarás deliberadamente un error de consulta. Los Pods seguirán funcionando.

### Reproduce el problema

Escribe `podIp` con la última letra en minúscula:

```bash
kubectl get pod web-a -n inventario \
  -o jsonpath='{.status.podIp}{"\n"}'
```

El resultado esperado es una línea vacía. Por defecto, `kubectl` permite que falten claves en estas plantillas.

### Inspecciona el documento original

```bash
kubectl get pod web-a -n inventario -o json
```

Busca la propiedad `podIP` dentro de `status`. JSONPath distingue mayúsculas de minúsculas.

### Activa la comprobación estricta

Ejecuta esta consulta por separado. Se espera que termine con error:

```bash
kubectl get pod web-a -n inventario \
  --allow-missing-template-keys=false \
  -o jsonpath='{.status.podIp}{"\n"}'
```

El diagnóstico puede incluir un mensaje similar a este:

```text
error: error executing jsonpath ...
podIp is not found
```

### Corrige la ruta

```bash
kubectl get pod web-a -n inventario \
  --allow-missing-template-keys=false \
  -o jsonpath='{.status.podIP}{"\n"}'
```

Resultado ilustrativo:

```text
10.244.1.5
```

La dirección debe coincidir con la de `web-a` en la vista ampliada.

Si la propiedad correcta tampoco aparece en el JSON, comprueba el estado del Pod. Un Pod que todavía no ha recibido una IP puede carecer legítimamente de `status.podIP` y producir un error en modo estricto.

## 9. Construye una tabla con custom-columns

Comienza con dos columnas:

```bash
kubectl get pods -n inventario \
  -o 'custom-columns=NOMBRE:.metadata.name,NODO:.spec.nodeName'
```

Ejemplo de salida:

```text
NOMBRE   NODO
web-a    worker-1
web-b    worker-1
web-c    worker-2
```

Amplía la tabla mediante una variable Bash:

```bash
columnas='NOMBRE:.metadata.name,NODO:.spec.nodeName'
columnas+=',IP:.status.podIP'
columnas+=',IMAGENES:.spec.containers[*].image'

kubectl get pods -n inventario -o "custom-columns=$columnas"
```

Resultado ilustrativo:

```text
NOMBRE   NODO       IP           IMAGENES
web-a    worker-1   10.244.1.5   nginx:alpine
web-b    worker-1   10.244.1.6   nginx:alpine
web-c    worker-2   10.244.2.4   nginx:stable-alpine
```

Cada definición utiliza la sintaxis `ENCABEZADO:ruta` y se separa de la siguiente mediante una coma.

Con `custom-columns`, `kubectl` evalúa cada ruta directamente sobre cada Pod. Por eso las rutas comienzan en `.metadata`, `.spec` o `.status` y se omite `.items`.

## 10. Ordena los resultados con --sort-by

Utiliza la variable `columnas` definida en el paso anterior.

### Ordenar por nombre

```bash
kubectl get pods -n inventario \
  --sort-by=.metadata.name \
  -o "custom-columns=$columnas"
```

El orden esperado es `web-a`, `web-b` y `web-c`.

### Ordenar por nodo

```bash
kubectl get pods -n inventario \
  --sort-by=.spec.nodeName \
  -o "custom-columns=$columnas"
```

Los Pods asignados al mismo nodo aparecerán juntos. Si todos se ejecutan en un único nodo, es posible que no observes diferencias en el orden.

En ambos casos deben conservarse las tres filas y sus respectivos datos.

## 11. Alternativa con jq

Esta sección es opcional. El script `consultas.sh` funciona sin `jq`.

Comprueba la instalación:

```bash
jq --version
```

Si obtienes `command not found`, consulta las [instrucciones oficiales de instalación de jq](https://jqlang.org/download/).

### Extrae los nombres

```bash
kubectl get pods -n inventario -o json |
  jq -r '.items[] | .metadata.name'
```

Resultado ilustrativo:

```text
web-a
web-b
web-c
```

`-r` imprime las cadenas sin las comillas del formato JSON.

### Genera el inventario completo

```bash
kubectl get pods -n inventario -o json | jq -r '
  .items[] | [
    .metadata.name,
    (.spec.nodeName // "pendiente"),
    (.status.podIP // "pendiente"),
    ([.spec.containers[].image] | join(","))
  ] | @tsv
'
```

Ejemplo de salida:

```text
web-a   worker-1   10.244.1.5   nginx:alpine
web-b   worker-1   10.244.1.6   nginx:alpine
web-c   worker-2   10.244.2.4   nginx:stable-alpine
```

El filtro realiza cuatro operaciones:

- `.items[]` procesa cada Pod individualmente.
- `// "pendiente"` proporciona un valor alternativo cuando falta el nodo o la IP.
- `join(",")` reúne las imágenes en una sola celda separada por comas.
- `@tsv` convierte cada arreglo en una fila con campos separados por tabulaciones.

### ¿Qué herramienta elegir?

| Herramienta | Uso recomendado |
|---|---|
| JSONPath | Extraer valores concretos y controlar los separadores de cada línea. |
| `custom-columns` | Crear tablas legibles con encabezados personalizados. |
| `jq` | Transformar estructuras JSON, combinar arreglos y sustituir valores ausentes. |

## 12. Ejecuta el script reutilizable

Desde la carpeta del episodio, inspecciona el archivo y comprueba su sintaxis:

```bash
cat consultas.sh
bash -n consultas.sh
```

La comprobación de sintaxis debe terminar sin mensajes de error.

Ejecuta el inventario:

```bash
bash consultas.sh
```

También puedes indicar explícitamente el Namespace como primer argumento:

```bash
bash consultas.sh inventario
```

Ambos comandos deben producir la misma tabla:

```text
NOMBRE   NODO       IP           IMAGENES
web-a    worker-1   10.244.1.5   nginx:alpine
web-b    worker-1   10.244.1.6   nginx:alpine
web-c    worker-2   10.244.2.4   nginx:stable-alpine
```

El script utiliza:

- `set -euo pipefail` para detectar errores de ejecución, variables sin definir y fallos en tuberías.
- `${1:-inventario}` para utilizar `inventario` cuando se omite el argumento o está vacío.
- `-l app=web` para seleccionar los Pods de la aplicación.
- `--sort-by=.metadata.name` para ordenar el inventario alfabéticamente.
- `custom-columns` para mostrar los cuatro campos estudiados.

La consulta es de solo lectura. El script no crea, modifica ni elimina recursos.

## 13. Reto práctico

Genera un inventario ordenado por nodo y demuestra que conserva correctamente la información de cada Pod.

### Paso A. Comprueba el inventario original

```bash
bash consultas.sh
```

Cuenta las filas de datos sin incluir el encabezado:

```bash
bash consultas.sh | awk 'NR > 1 {n++} END {print n+0}'
```

Resultado esperado:

```text
3
```

### Paso B. Contrasta los campos con el JSON

```bash
kubectl get pods -n inventario -l app=web -o json
kubectl get pods -n inventario -l app=web -o wide
```

Comprueba las imágenes de cada Pod mediante una consulta independiente:

```bash
kubectl get pods -n inventario -l app=web \
  --sort-by=.metadata.name \
  -o jsonpath='{range .items[*]}{.metadata.name}{"\t"}{.spec.containers[*].image}{"\n"}{end}'
```

Resultado esperado:

```text
web-a   nginx:alpine
web-b   nginx:alpine
web-c   nginx:stable-alpine
```

### Paso C. Cambia el criterio de ordenación

En `consultas.sh`, sustituye únicamente:

```bash
--sort-by=.metadata.name
```

por:

```bash
--sort-by=.spec.nodeName
```

Conserva la barra invertida de continuación que aparece al final de esa línea en el archivo.

Comprueba y ejecuta nuevamente el script:

```bash
bash -n consultas.sh
bash consultas.sh
```

### Criterios de éxito

- [ ] El inventario contiene exactamente tres filas de datos.
- [ ] Los encabezados son `NOMBRE`, `NODO`, `IP` e `IMAGENES`.
- [ ] La consulta original ordena los nombres alfabéticamente.
- [ ] `web-a` y `web-b` utilizan `nginx:alpine`.
- [ ] `web-c` utiliza `nginx:stable-alpine`.
- [ ] Cada nodo e IP coincide con el objeto JSON correspondiente y la vista ampliada.
- [ ] El script modificado ordena por nodo sin perder registros.
- [ ] Puedes explicar por qué `.status.podIp` devuelve una salida vacía y cómo corregirla.

Si quieres conservar el comportamiento original del script, vuelve a colocar `--sort-by=.metadata.name`.

## 14. Limpieza del laboratorio

**Elimina el Namespace únicamente si lo creaste exclusivamente para esta práctica.** La eliminación de un Namespace también elimina los recursos que contiene.

Confirma nuevamente el contexto y revisa los recursos:

```bash
kubectl config current-context
kubectl get pods -n inventario --show-labels
```

Cuando hayas confirmado que corresponde al laboratorio, ejecuta:

```bash
kubectl delete namespace inventario
```

Resultado esperado:

```text
namespace "inventario" deleted
```

Comprueba que desapareció:

```bash
kubectl get namespace inventario
```

El resultado esperado es `NotFound`:

```text
Error from server (NotFound): namespaces "inventario" not found
```

Este último error confirma que el Namespace ya no existe. El archivo `consultas.sh` permanece disponible localmente para futuras consultas.

## 15. Preguntas de repaso

1. ¿Cuándo elegirías JSONPath en lugar de `custom-columns` y por qué?
2. ¿Cómo distinguirías una ruta incorrecta de un Pod que todavía no tiene dirección IP?
3. ¿Cómo conservarías todas las imágenes de un Pod con varios contenedores regulares?

## Documentación oficial

- [Referencia de kubectl get](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_get/)
- [Soporte JSONPath en kubectl](https://kubernetes.io/docs/reference/kubectl/jsonpath/)
- [Referencia de kubectl wait](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_wait/)
- [Etiquetas y selectores de Kubernetes](https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/)
- [Manual oficial de jq](https://jqlang.org/manual/)
