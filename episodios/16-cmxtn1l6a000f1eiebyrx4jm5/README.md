# Kubernetes #16 | Encuentra todos los Pods de una aplicación con una etiqueta

### Antes de empezar · elige una sola ruta

Sigue con el entorno del [episodio 5](../05-montaje-de-entorno-local-kubernetes-pa/README.md). No necesitas instalar las dos herramientas.

| Herramienta | Perfil o clúster | Contexto de kubectl | Consulta local |
|---|---|---|---|
| Minikube | `laboratorio` | `laboratorio` | `minikube status -p laboratorio` |
| kind | `laboratorio` | `kind-laboratorio` | `kind get clusters` |

Ejecuta `kubectl config get-contexts` y `kubectl config current-context`. Si el destino no es el laboratorio que reconoces, detente. No ejecutes prácticas contra producción. Comprueba la configuración antes de seleccionar el contexto de tu ruta con `kubectl config use-context laboratorio` o `kubectl config use-context kind-laboratorio`. A partir de aquí los comandos de kubectl son comunes.


**Módulo 2 · Contenedores, kubectl, Namespaces y Ciclo de Vida de los Pods**

## Objetivo

Localizar todos los Pods que tengan la etiqueta `app=web` en cualquier namespace del clúster actual, identificar sus nombres y comprobar visualmente que cada resultado cumple el selector.

Esta práctica es de **solo lectura**. No crea, modifica ni elimina recursos.

## Requisitos

- Un clúster de Kubernetes accesible.
- `kubectl` instalado y configurado.
- Permisos para listar Pods en todos los namespaces.
- Bash para ejecutar `consultas.sh`.
- Git si vas a clonar el repositorio.

Puedes trabajar con los Pods existentes de tu laboratorio. La cantidad de coincidencias dependerá de sus etiquetas.

## 1. Abre los archivos del episodio

Desde el enlace de la descripción, accede al [repositorio del curso](https://github.com/slManuel/kubernetes) y abre el [README del episodio 16](https://github.com/slManuel/kubernetes/tree/main/episodios/16-cmxtn1l6a000f1eiebyrx4jm5).

Si todavía no tienes el repositorio, ejecuta lo siguiente desde tu terminal.

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/16-cmxtn1l6a000f1eiebyrx4jm5
```

Si ya lo tienes clonado, entra desde la raíz del repositorio.

```bash
cd episodios/16-cmxtn1l6a000f1eiebyrx4jm5
```

## 2. Comprueba el contexto y los permisos

```bash
kubectl config current-context
kubectl auth can-i list pods --all-namespaces
```

Confirma que estás conectado al clúster de tu laboratorio y que la segunda consulta devuelve `yes`.

## 3. Comprende el escenario

Imagina un almacén con dos pasillos. Cada paquete lleva una etiqueta que identifica la aplicación a la que pertenece. En Kubernetes, los pasillos representan namespaces y los paquetes representan Pods.

El episodio utiliza este escenario de ejemplo.

| Namespace | Pod | Etiqueta | ¿Coincide con `app=web`? |
|---|---|---|---|
| desarrollo | frontend-a | `app=web` | Sí |
| desarrollo | api-a | `app=api` | No |
| pruebas | frontend-b | `app=web` | Sí |
| pruebas | worker-a | `app=worker` | No |

En `app=web`, la clave es `app` y el valor es `web`.

Los cuatro Pods representan recursos preexistentes en el ejemplo. El script consulta los recursos reales de tu clúster.

## 4. Compara el alcance de las consultas

Consulta los Pods del namespace activo.

```bash
kubectl get pods
```

Si tu namespace activo es `desarrollo` y tienes los recursos del ejemplo, obtendrás una salida similar a esta.

```text
NAME         READY   STATUS    RESTARTS   AGE
api-a        1/1     Running   0          8m
frontend-a   1/1     Running   0          8m
```

`frontend-b` queda fuera porque pertenece al namespace `pruebas`.

Amplía la consulta a todos los namespaces mediante `-A` mayúscula.

```bash
kubectl get pods -A
```

Ahora aparece la columna `NAMESPACE`. También puedes encontrar Pods de otras aplicaciones y componentes del sistema.

## 5. Filtra por etiqueta

Agrega `-l` con ele minúscula y el selector de igualdad `app=web`.

```bash
kubectl get pods -A -l app=web
```

Resultado esperado para el escenario del episodio.

```text
NAMESPACE    NAME         READY   STATUS    RESTARTS   AGE
desarrollo   frontend-a   1/1     Running   0          8m
pruebas      frontend-b   1/1     Running   0          6m
```

El selector excluye `api-a` y `worker-a` porque sus etiquetas tienen valores diferentes. Ambos Pods siguen existiendo.

## 6. Ejecuta consultas.sh

Desde la carpeta del episodio, ejecuta el archivo incluido.

```bash
bash consultas.sh
```

El script ejecuta exactamente esta consulta.

```bash
kubectl get pods -A -l app=web --show-labels
```

| Parte del comando | Función |
|---|---|
| `kubectl get pods` | Lista los Pods. |
| `-A` | Consulta todos los namespaces del clúster actual. |
| `-l app=web` | Selecciona los Pods cuya etiqueta `app` tiene el valor exacto `web`. |
| `--show-labels` | Muestra las etiquetas en la columna `LABELS`. |

### Resultado esperado

```text
NAMESPACE    NAME         READY   STATUS    RESTARTS   AGE   LABELS
desarrollo   frontend-a   1/1     Running   0          8m    app=web
pruebas      frontend-b   1/1     Running   0          6m    app=web
```

Comprueba las columnas `NAMESPACE`, `NAME` y `LABELS` de cada fila.

- `desarrollo/frontend-a` contiene `app=web`.
- `pruebas/frontend-b` contiene `app=web`.

En el ejemplo hay dos coincidencias. En tu clúster pueden aparecer más, menos o ninguna. Los Pods también pueden tener etiquetas adicionales. La antigüedad, el estado y los reinicios pueden variar.

## 7. Diagnostica una consulta vacía

Cambia únicamente la primera letra del valor a mayúscula.

```bash
kubectl get pods -A -l app=Web --show-labels
```

En el escenario del episodio verás lo siguiente.

```text
No resources found
```

Los valores de las etiquetas distinguen mayúsculas y minúsculas. `Web` y `web` son valores diferentes.

Retira el selector para inspeccionar las etiquetas existentes.

```bash
kubectl get pods -A --show-labels
```

Busca la clave `app` en la columna `LABELS`, comprueba su valor exacto y repite la consulta correcta.

```bash
kubectl get pods -A -l app=web --show-labels
```

Si sigues sin obtener coincidencias, comprueba el contexto actual y confirma que existen Pods con esa etiqueta. Un error `Forbidden` indica un problema de permisos y debe distinguirse de una consulta sin resultados.

## 8. Práctica y criterio de éxito

Ejecuta estas dos consultas y compara sus resultados.

```bash
kubectl get pods -A --show-labels
bash consultas.sh
```

1. Identifica manualmente todos los Pods que contienen `app=web` en la primera salida.
2. Anota el namespace y el nombre de cada coincidencia.
3. Compara tu lista con la salida del script.
4. Confirma que ningún Pod con `app=api` o `app=worker` aparece entre los resultados filtrados.

**Criterio de éxito:** la lista obtenida mediante el script coincide con los Pods identificados manualmente y todas sus filas contienen `app=web`. Si no existe ninguna coincidencia, debes poder demostrarlo revisando las etiquetas de la consulta sin filtro.

### Preguntas de comprobación

- **¿Qué Pods podrías dejar fuera si omites `-A`?** Los que pertenecen a otros namespaces, como `frontend-b` cuando el namespace activo es `desarrollo`.
- **¿Aparecería un Pod llamado `web` con la etiqueta `app=api`?** No. El selector evalúa la etiqueta independientemente del nombre.
- **¿Qué revisarías si el selector no devuelve coincidencias?** El contexto, el alcance de la consulta y la escritura exacta de las claves y valores de las etiquetas.

## Limpieza

No se requiere limpieza adicional. Todas las consultas de este episodio son de lectura y los recursos del clúster permanecen intactos.

## Documentación oficial

- [Etiquetas y selectores de Kubernetes](https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/)
- [Referencia de kubectl get](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_get/)
- [Namespaces de Kubernetes](https://kubernetes.io/docs/concepts/overview/working-with-objects/namespaces/)

## Si ya limpiaste el episodio anterior

Una salida vacía es válida cuando no hay coincidencias. Para reproducir el ejemplo, usa solo un laboratorio aislado y comprueba que los namespaces desarrollo y pruebas no existen. Si ya existen, no los modifiques. Crea cada pareja únicamente si se creó su namespace.

```bash
kubectl create namespace desarrollo && kubectl run frontend-a -n desarrollo --image=nginx:1.27.5 --labels=app=web
kubectl create namespace pruebas && kubectl run frontend-b -n pruebas --image=nginx:1.27.5 --labels=app=web
kubectl get pods -A -l app=web --show-labels
```

Busca frontend-a y frontend-b. Pueden aparecer otros resultados con la misma etiqueta. Elimina únicamente los Pods de esta práctica y los namespaces que acabas de crear si siguen siendo exclusivos de la prueba.
