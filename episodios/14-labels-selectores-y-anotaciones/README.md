# Episodio 14 — Labels, Selectors y Annotations en Kubernetes

### Antes de empezar · elige una sola ruta

Sigue con el entorno del [episodio 5](../05-montaje-de-entorno-local-kubernetes-pa/README.md). No necesitas instalar las dos herramientas.

| Herramienta | Perfil o clúster | Contexto de kubectl | Consulta local |
|---|---|---|---|
| Minikube | `laboratorio` | `laboratorio` | `minikube status -p laboratorio` |
| kind | `laboratorio` | `kind-laboratorio` | `kind get clusters` |

Ejecuta `kubectl config get-contexts` y `kubectl config current-context`. Si el destino no es el laboratorio que reconoces, detente. No ejecutes prácticas contra producción. Comprueba la configuración antes de seleccionar el contexto de tu ruta con `kubectl config use-context laboratorio` o `kubectl config use-context kind-laboratorio`. A partir de aquí los comandos de kubectl son comunes.


**Curso Kubernetes · Módulo 2 · ManolitoAprende**

## Objetivo

Clasificar cuatro Pods por aplicación, versión y entorno, encontrar exclusivamente el Pod de pagos que representa la versión dos en producción y comprobar qué equipo es responsable de él.

Al finalizar, podrás distinguir entre etiquetas seleccionables y anotaciones informativas, combinar condiciones y detectar recursos con etiquetas ausentes.

## Requisitos

- Un clúster de Kubernetes de laboratorio accesible.
- `kubectl` instalado y configurado.
- Permisos para administrar los Pods y el Namespace del ejercicio.
- Bash para ejecutar `selectors.sh`. En Windows puedes utilizar WSL o Git Bash.
- Git para clonar el repositorio.
- Acceso a la imagen `nginx:alpine` desde los nodos del clúster.

## 1. Descarga los archivos

Abre el [repositorio del curso](https://github.com/slManuel/kubernetes) desde el enlace de la descripción del episodio.

Si todavía no lo tienes, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/14-labels-selectores-y-anotaciones
```

Si ya clonaste el repositorio, abre la carpeta de este episodio y consulta este README.

Comprueba que tienes los archivos necesarios:

```bash
ls labels.yaml selectors.sh
```

| Archivo | Función |
|---|---|
| `labels.yaml` | Declara los cuatro Pods y sus metadatos. |
| `selectors.sh` | Ejecuta las consultas de lectura del laboratorio. |

El manifiesto incluye las anotaciones del estado final del episodio. Para seguir exactamente la incorporación progresiva de las anotaciones, sigue la preparación del paso 3.

## 2. Confirma el contexto y crea el Namespace

Antes de modificar recursos, comprueba el contexto activo:

```bash
kubectl config current-context
```

El resultado dependerá de tu instalación. Continúa únicamente si corresponde a tu clúster de laboratorio.

```bash
kubectl create namespace lab14
kubectl get namespace lab14
```

Resultado esperado:

```text
NAME    STATUS   AGE
lab14   Active   3s
```

La antigüedad puede variar.

Si recibes `AlreadyExists`, inspecciona el Namespace antes de continuar:

```bash
kubectl get all -n lab14
```

Comprueba que puedes reutilizarlo sin afectar otros recursos. Los resultados esperados de este ejercicio suponen que no hay otros Pods en `lab14`.

## 3. Examina y aplica el manifiesto

Abre `labels.yaml`. Cada documento YAML representa un Pod y está separado del siguiente mediante `---`.

Las etiquetas pertenecen a `metadata.labels`. Cada una contiene una clave y un valor.

```yaml
metadata:
  name: pagos-a
  labels:
    app: pagos
    version: v1
    env: prod
```

Este es el inventario que construiremos:

| Pod | app | version | env |
|---|---|---|---|
| pagos-a | pagos | v1 | prod |
| pagos-b | pagos | v2 | prod |
| pagos-c | pagos | v2 | dev |
| web-a | web | v2 | prod |

Los cuatro Pods utilizan `nginx:alpine`. Las etiquetas `v1` y `v2` simulan versiones de aplicación. Cambiar una etiqueta de versión no modifica la imagen del contenedor.

### Preparación para seguir el episodio paso a paso

En el segundo documento de `labels.yaml`, correspondiente a `pagos-b`, elimina temporalmente estas tres líneas y guarda el archivo:

```yaml
  annotations:
    owner: plataforma
    git-revision: "a1b2c3d"
```

Las volverás a incorporar en el paso 9. Si prefieres aplicar directamente el estado final, conserva el archivo original y utiliza la alternativa indicada en el paso 9.

### Crea los cuatro Pods

```bash
kubectl apply -n lab14 -f labels.yaml
```

En la primera ejecución se esperan cuatro confirmaciones:

```text
pod/pagos-a created
pod/pagos-b created
pod/pagos-c created
pod/web-a created
```

`created` confirma que Kubernetes aceptó los recursos. Los contenedores todavía podrían estar iniciándose.

## 4. Inspecciona las etiquetas

Muestra todas las etiquetas almacenadas:

```bash
kubectl get pods -n lab14 --show-labels
```

Extracto esperado de las columnas relevantes:

```text
NAME      LABELS
pagos-a   app=pagos,env=prod,version=v1
pagos-b   app=pagos,env=prod,version=v2
pagos-c   app=pagos,env=dev,version=v2
web-a     app=web,env=prod,version=v2
```

El orden de las etiquetas puede variar.

Para mostrar solamente las claves que te interesan como columnas adicionales, utiliza `-L` mayúscula:

```bash
kubectl get pods -n lab14 -L app,version,env
```

Extracto esperado:

```text
NAME      APP     VERSION   ENV
pagos-a   pagos   v1        prod
pagos-b   pagos   v2        prod
pagos-c   pagos   v2        dev
web-a     web     v2        prod
```

**Recuerda:** `-L` añade columnas a la salida y `-l` minúscula filtra los recursos mediante un selector.

## 5. Selecciona por igualdad y combina condiciones

### Encuentra todos los Pods de pagos

```bash
kubectl get pods -n lab14 -l app=pagos -o name
```

Resultado esperado:

```text
pod/pagos-a
pod/pagos-b
pod/pagos-c
```

El operador `==` también expresa igualdad:

```bash
kubectl get pods -n lab14 -l app==pagos -o name
```

Debes obtener los mismos tres nombres. Los valores distinguen mayúsculas y minúsculas.

### Encuentra pagos en producción

```bash
kubectl get pods -n lab14 -l 'app=pagos,env=prod' -o name
```

Resultado esperado:

```text
pod/pagos-a
pod/pagos-b
```

La coma entre condiciones representa un **AND lógico**. Todas deben cumplirse simultáneamente.

### Encuentra pagos en versión dos

```bash
kubectl get pods -n lab14 -l 'app=pagos,version=v2' -o name
```

Resultado esperado:

```text
pod/pagos-b
pod/pagos-c
```

Todavía aparece `pagos-c`, que pertenece a desarrollo.

### Resuelve el problema inicial

```bash
kubectl get pods -n lab14 -o name \
  -l 'app=pagos,version=v2,env=prod'
```

Resultado esperado:

```text
pod/pagos-b
```

- `pagos-a` queda fuera por su versión.
- `pagos-c` queda fuera por su entorno.
- `web-a` queda fuera por su aplicación.

`kubectl` envía el selector al servidor de la API de Kubernetes, que evalúa las etiquetas de los recursos y devuelve las coincidencias.

## 6. Experimenta con desigualdad y etiquetas ausentes

### Excluye desarrollo

```bash
kubectl get pods -n lab14 -l 'env!=dev' -o name
```

Resultado esperado:

```text
pod/pagos-a
pod/pagos-b
pod/web-a
```

### Retira temporalmente una etiqueta

El guion final de `env-` elimina exclusivamente esa etiqueta.

```bash
kubectl label pod web-a -n lab14 env-
kubectl get pod web-a -n lab14 --show-labels
```

`web-a` conserva `app=web` y `version=v2`, pero ya no tiene `env`.

Repite la consulta anterior:

```bash
kubectl get pods -n lab14 -l 'env!=dev' -o name
```

Resultado esperado:

```text
pod/pagos-a
pod/pagos-b
pod/web-a
```

**Importante:** el operador `!=` también acepta recursos donde la clave está ausente. Por eso `web-a` continúa apareciendo.

### Comprueba la existencia de una clave

```bash
kubectl get pods -n lab14 -l env -o name
```

Resultado esperado:

```text
pod/pagos-a
pod/pagos-b
pod/pagos-c
```

### Encuentra recursos sin entorno

```bash
kubectl get pods -n lab14 -l '!env' -o name
```

Resultado esperado:

```text
pod/web-a
```

### Exige que exista el entorno y excluye desarrollo

```bash
kubectl get pods -n lab14 -l 'env,env!=dev' -o name
```

Resultado esperado:

```text
pod/pagos-a
pod/pagos-b
```

Esta combinación descarta tanto los Pods de desarrollo como aquellos que carecen de la clave `env`. Si necesitas exclusivamente producción, utiliza `env=prod`.

### Restaura el inventario original

```bash
kubectl label pod web-a -n lab14 env=prod
kubectl get pods -n lab14 -l '!env'
```

Resultado esperado:

```text
No resources found in lab14 namespace.
```

Comprueba las cuatro combinaciones originales antes de continuar:

```bash
kubectl get pods -n lab14 -L app,version,env
```

## 7. Utiliza selectores de conjuntos

Protege con comillas simples las expresiones que contienen espacios, paréntesis o signos especiales para que Bash las entregue completas a `kubectl`.

### Acepta varias versiones con `in`

```bash
kubectl get pods -n lab14 -l 'version in (v1,v2)' -o name
```

Resultado esperado:

```text
pod/pagos-a
pod/pagos-b
pod/pagos-c
pod/web-a
```

### Combina un conjunto con otra condición

```bash
kubectl get pods -n lab14 -o name \
  -l 'app=pagos,version in (v1,v2)'
```

Resultado esperado:

```text
pod/pagos-a
pod/pagos-b
pod/pagos-c
```

Dentro de los paréntesis basta con coincidir con uno de los valores. La coma exterior exige cumplir también la condición de aplicación.

### Excluye versiones con `notin`

```bash
kubectl get pods -n lab14 -o name \
  -l 'version notin (v1,v3)'
```

Resultado esperado:

```text
pod/pagos-b
pod/pagos-c
pod/web-a
```

Al igual que `!=`, `notin` también admite recursos donde falta la clave consultada.

### Busca una versión inexistente

```bash
kubectl get pods -n lab14 -l version=v3
kubectl get pods -n lab14 -L version
```

La primera consulta debe indicar que no encontró recursos. La segunda debe mostrar los cuatro Pods y sus versiones `v1` o `v2`.

Una consulta válida puede devolver cero coincidencias. Comprueba siempre el Namespace, las claves y sus valores antes de concluir que los recursos desaparecieron.

## 8. Ejecuta las consultas automatizadas

Desde la carpeta del episodio, ejecuta:

```bash
bash selectors.sh
```

El script utiliza `ns=lab14` y ejecuta exclusivamente consultas de lectura. Puedes repetirlo sin modificar los recursos.

Extracto esperado:

```text
app=pagos
pod/pagos-a
pod/pagos-b
pod/pagos-c

app=pagos,version=v2,env=prod
pod/pagos-b
```

Comprueba los resultados con el inventario restaurado:

| Selector | Coincidencias esperadas |
|---|---:|
| `app=pagos` | 3 |
| `app==pagos` | 3 |
| `env=prod` | 3 |
| `app=pagos,env=prod` | 2 |
| `app=pagos,version=v2` | 2 |
| `app=pagos,version=v2,env=prod` | 1 |
| `env!=dev` | 3 |
| `env` | 4 |
| `!env` | 0 |
| `env,env!=dev` | 3 |
| `version in (v1,v2)` | 4 |
| `app=pagos,version in (v1,v2)` | 3 |
| `version notin (v1,v3)` | 3 |
| `version=v3` | 0 |

Cuando se utiliza `-o name`, una consulta sin coincidencias puede dejar el bloque de resultados vacío.

Si los resultados difieren, revisa las etiquetas reales:

```bash
kubectl get pods -n lab14 --show-labels
```

## 9. Registra el propietario y la revisión de Git

### Añade las anotaciones al Pod activo

Si retiraste el bloque de anotaciones en el paso 3, ejecuta:

```bash
kubectl annotate pod pagos-b -n lab14 owner=plataforma
kubectl annotate pod pagos-b -n lab14 --list
```

Busca la entrada `owner=plataforma`.

Registra ahora una revisión de Git de ejemplo:

```bash
kubectl annotate pod pagos-b -n lab14 git-revision=a1b2c3d
kubectl annotate pod pagos-b -n lab14 --list
```

Si aplicaste el manifiesto original sin editarlo, ambas anotaciones ya existen. Puedes repetir las operaciones de forma explícita con:

```bash
kubectl annotate pod pagos-b -n lab14 owner=plataforma --overwrite
kubectl annotate pod pagos-b -n lab14 git-revision=a1b2c3d --overwrite
kubectl annotate pod pagos-b -n lab14 --list
```

Entradas esperadas en ambos casos:

```text
owner=plataforma
git-revision=a1b2c3d
```

También pueden aparecer anotaciones administradas por herramientas como `kubectl apply`.

`a1b2c3d` es un identificador ilustrativo. En un despliegue real registra la revisión de Git que produjo la imagen utilizada.

### Conserva las anotaciones en el manifiesto

Si editaste el archivo al inicio, restaura el bloque `annotations` en el segundo documento de `labels.yaml`. La sección `metadata` de `pagos-b` debe quedar así:

```yaml
metadata:
  name: pagos-b
  labels:
    app: pagos
    version: v2
    env: prod
  annotations:
    owner: plataforma
    git-revision: "a1b2c3d"
```

Observa que `labels` y `annotations` están al mismo nivel de indentación.

Guarda el archivo y aplica nuevamente el manifiesto:

```bash
kubectl apply -n lab14 -f labels.yaml
kubectl annotate pod pagos-b -n lab14 --list
```

Según el estado anterior, puedes recibir `configured` o `unchanged`. Verifica que las dos anotaciones permanezcan presentes.

## 10. Demuestra la diferencia entre Labels y Annotations

Sabemos que `pagos-b` contiene la anotación `owner=plataforma`.

Compruébala y prueba a seleccionar el Pod mediante esa clave:

```bash
kubectl annotate pod pagos-b -n lab14 --list
kubectl get pods -n lab14 -l owner=plataforma
```

Resultado esperado del selector:

```text
No resources found in lab14 namespace.
```

Los selectores de etiquetas consultan `metadata.labels`. La información almacenada exclusivamente en `metadata.annotations` queda fuera de esa selección.

### Añade el mismo valor como etiqueta

```bash
kubectl label pod pagos-b -n lab14 owner=plataforma
kubectl get pods -n lab14 -l owner=plataforma -o name
```

Resultado esperado:

```text
pod/pagos-b
```

Comprueba que ambas representaciones existen independientemente:

```bash
kubectl get pod pagos-b -n lab14 --show-labels
kubectl annotate pod pagos-b -n lab14 --list
```

### Retira únicamente la etiqueta de prueba

```bash
kubectl label pod pagos-b -n lab14 owner-
kubectl get pods -n lab14 -l owner=plataforma
kubectl annotate pod pagos-b -n lab14 --list
```

El selector vuelve a quedar vacío y las anotaciones `owner=plataforma` y `git-revision=a1b2c3d` permanecen disponibles.

## 11. Reto práctico

Encuentra todos los Pods de producción que representan la versión dos, independientemente de la aplicación.

**Criterio de éxito:** debes recuperar exactamente `pod/pagos-b` y `pod/web-a`, sin incluir `pagos-a` ni `pagos-c`.

Intenta construir el selector antes de consultar la solución.

<details>
<summary>Mostrar solución</summary>

```bash
kubectl get pods -n lab14 -o name \
  -l 'version=v2,env=prod'
```

Resultado esperado:

```text
pod/pagos-b
pod/web-a
```

Al omitir `app`, ambas aplicaciones pueden coincidir siempre que cumplan los requisitos de versión y entorno.

</details>

## 12. Limpieza del entorno

Comprueba nuevamente el contexto activo:

```bash
kubectl config current-context
```

Elimina los cuatro Pods declarados en el manifiesto:

```bash
kubectl delete -n lab14 -f labels.yaml
kubectl get pods -n lab14
```

Si el Namespace estaba dedicado al ejercicio, el resultado esperado es:

```text
No resources found in lab14 namespace.
```

Elimina el Namespace únicamente si lo creaste exclusivamente para este laboratorio:

```bash
kubectl delete namespace lab14
```

Comprueba su eliminación:

```bash
kubectl get namespace lab14
```

Una respuesta `NotFound` confirma que el Namespace ya no existe.

## Resumen de operadores

| Expresión | Significado |
|---|---|
| `app=pagos` | Igualdad exacta. |
| `app==pagos` | Igualdad exacta equivalente. |
| `env!=dev` | Valor diferente de `dev` o clave ausente. |
| `env` | La clave existe. |
| `!env` | La clave está ausente. |
| `env,env!=dev` | La clave existe y su valor es diferente de `dev`. |
| `version in (v1,v2)` | La versión pertenece al conjunto permitido. |
| `version notin (v1,v3)` | La versión queda fuera del conjunto o la clave está ausente. |
| `app=pagos,env=prod` | Ambas condiciones deben cumplirse. |

## Comprueba lo aprendido

1. ¿Qué selector encuentra únicamente pagos en producción con versión dos?
2. ¿Por qué guardarías la revisión de Git como anotación y cuándo necesitarías también una etiqueta?
3. ¿Qué riesgo tiene utilizar `env!=dev` cuando falta la clave `env`?

## Documentación oficial

- [Labels y Selectors](https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/)
- [Annotations](https://kubernetes.io/docs/concepts/overview/working-with-objects/annotations/)
- [kubectl get](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_get/)
- [kubectl label](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_label/)
- [kubectl annotate](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_annotate/)
