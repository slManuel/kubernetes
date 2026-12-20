# Episodio 13 · El manifiesto YAML en Kubernetes

### Antes de empezar · elige una sola ruta

Sigue con el entorno del [episodio 5](../05-montaje-de-entorno-local-kubernetes-pa/README.md). No necesitas instalar las dos herramientas.

| Herramienta | Perfil o clúster | Contexto de kubectl | Consulta local |
|---|---|---|---|
| Minikube | `laboratorio` | `laboratorio` | `minikube status -p laboratorio` |
| kind | `laboratorio` | `kind-laboratorio` | `kind get clusters` |

Ejecuta `kubectl config get-contexts` y `kubectl config current-context`. Si el destino no es el laboratorio que reconoces, detente. No ejecutes prácticas contra producción. Comprueba la configuración antes de seleccionar el contexto de tu ruta con `kubectl config use-context laboratorio` o `kubectl config use-context kind-laboratorio`. A partir de aquí los comandos de kubectl son comunes.


**Módulo 2 — Contenedores, kubectl, Namespaces y Ciclo de Vida de los Pods**

Repositorio oficial de ManolitoAprende: [github.com/slManuel/kubernetes](https://github.com/slManuel/kubernetes).

## Objetivo

Crear un Pod llamado `web` mediante un manifiesto YAML reutilizable, validar su estructura, detectar errores, actualizar su imagen y eliminarlo conservando el archivo local.

Al finalizar podrás demostrar que el Pod ejecuta `nginx:1.27.4`, que su configuración coincide con `pod.yaml` y que puedes eliminarlo y recrearlo desde el mismo archivo.

## Requisitos

- Un clúster Kubernetes de laboratorio accesible.
- `kubectl` instalado y configurado para ese clúster.
- Permisos para consultar, crear, modificar y eliminar Pods en el namespace `default`.
- Un nodo que pueda obtener las imágenes de NGINX utilizadas en el ejercicio.
- Una terminal Bash, como Linux, macOS, WSL o Git Bash, y un editor de texto.
- Git para clonar el repositorio y la utilidad `diff` para comparar manifiestos.

Trabaja en un entorno de laboratorio. Los ejemplos de salida pueden variar según tu versión de Kubernetes, las políticas del clúster y los tiempos de descarga.

## 1. Abre el laboratorio

Desde el enlace de la descripción del episodio, abre el repositorio oficial del curso. Si todavía no lo tienes descargado, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/13-manifiesto-yaml-de-un-pod
```

Si ya tienes el repositorio clonado, entra en la carpeta del episodio desde su raíz:

```bash
cd episodios/13-manifiesto-yaml-de-un-pod
```

Encontrarás dos archivos:

| Archivo | Propósito |
|---|---|
| `README.md` | Guía completa del laboratorio. |
| `pod.yaml` | Manifiesto mínimo y válido del Pod web. |

Puedes utilizar directamente el manifiesto incluido o generarlo desde cero siguiendo el apartado 3.

## 2. Confirma el contexto y comprueba el nombre

Consulta el contexto activo:

```bash
kubectl config current-context
```

Confirma que corresponde a tu laboratorio. Busca `laboratorio` o `kind-laboratorio` según tu elección.

Comprueba que el namespace existe:

```bash
kubectl get namespace default
```

Resultado esperado:

```text
NAME      STATUS   AGE
default   Active   10d
```

La antigüedad será diferente en tu entorno.

Ahora comprueba si existe un Pod llamado `web`:

```bash
kubectl get pod web -n default
```

El resultado esperado para comenzar es:

```text
Error from server (NotFound): pods "web" not found
```

**Si el Pod ya existe, detente.** Comprueba a quién pertenece antes de continuar. No modifiques ni elimines un recurso ajeno.

Un error de conexión o de autorización tampoco confirma que el nombre esté disponible. Resuelve ese problema antes de avanzar.

## 3. Genera pod.yaml desde kubectl run

Si quieres reproducir la generación desde cero sin sobrescribir el manifiesto incluido, crea una carpeta de trabajo vacía dentro del directorio del episodio:

```bash
mkdir practica-13
cd practica-13
```

Permanece en esa carpeta durante el resto del laboratorio. Si prefieres trabajar directamente con el `pod.yaml` incluido, omite este apartado y continúa en el apartado 4.

Primero genera el documento en la terminal:

```bash
kubectl run web --image=nginx:1.27.4 \
  --dry-run=client -o yaml
```

- `run web` define el nombre del Pod.
- `--image=nginx:1.27.4` establece la imagen del contenedor.
- `--dry-run=client` construye el objeto localmente sin solicitar su creación.
- `-o yaml` presenta el resultado en formato YAML.

Guarda la salida en un archivo:

```bash
kubectl run web --image=nginx:1.27.4 \
  --dry-run=client -o yaml > pod.yaml
```

El operador `>` pertenece a la consola y puede sobrescribir un archivo existente.

Comprueba el resultado:

```bash
cat pod.yaml
```

Según tu versión de `kubectl`, podrían aparecer etiquetas, valores predeterminados o campos adicionales. Abre `pod.yaml` en tu editor y simplifícalo hasta obtener exactamente el manifiesto del siguiente apartado.

## 4. Comprende los cuatro componentes del manifiesto

El contenido de `pod.yaml` debe ser:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: web
spec:
  containers:
    - name: web
      image: nginx:1.27.4
```

Imagina que entregas a una carpintería un plano con las medidas y los materiales de un escritorio. El manifiesto cumple una función similar al describir el recurso que Kubernetes debe materializar.

| Campo | Valor | Significado |
|---|---|---|
| `apiVersion` | `v1` | Versión de la API del grupo principal de Kubernetes utilizada por los Pods. |
| `kind` | `Pod` | Tipo de recurso que queremos crear. Respeta la mayúscula inicial. |
| `metadata.name` | `web` | Nombre del Pod dentro de su namespace. |
| `spec` | Configuración deseada | Describe lo que Kubernetes debe ejecutar. |
| `spec.containers` | Lista | Contenedores que forman parte del Pod. |
| `spec.containers[0].name` | `web` | Nombre del primer contenedor dentro del Pod. |
| `spec.containers[0].image` | `nginx:1.27.4` | Imagen que utilizará ese contenedor. |

La versión `v1` pertenece a la API de Kubernetes. La etiqueta `1.27.4` pertenece a la imagen de NGINX.

Aunque el Pod y su contenedor se llaman `web`, cada nombre identifica un elemento distinto.

### Reglas de YAML utilizadas

- Las claves y los valores se separan mediante `:`.
- La indentación establece la relación entre los elementos.
- Utiliza dos espacios por nivel y evita las tabulaciones.
- El guion de `- name: web` inicia un elemento de la lista `containers`.
- Las claves `name` e `image` del contenedor deben comenzar en la misma columna.

El manifiesto omite `metadata.namespace`. Por ese motivo utilizaremos explícitamente `-n default` en las operaciones sobre el Pod.

## 5. Consulta el esquema con kubectl explain

Consulta la descripción general del recurso:

```bash
kubectl explain pod
```

Busca los campos `apiVersion`, `kind`, `metadata`, `spec` y `status`.

Explora la especificación:

```bash
kubectl explain pod.spec
```

Entre los resultados encontrarás una entrada similar a:

```text
containers    <[]Object> -required-
```

Esto indica que `containers` es una lista obligatoria de objetos.

Consulta las propiedades de cada contenedor:

```bash
kubectl explain pod.spec.containers
```

Finalmente, investiga la propiedad de la imagen:

```bash
kubectl explain pod.spec.containers.image
```

Resultado representativo:

```text
FIELD: image <string>
```

`kubectl explain` consulta el esquema disponible en el clúster. Para navegar por una lista en el esquema se utiliza `containers`, sin añadir `[0]`.

## 6. Valida el manifiesto sin crear el Pod

Ejecuta la simulación contra el servidor:

```bash
kubectl apply -n default -f pod.yaml \
  --dry-run=server --validate=strict
```

Resultado esperado:

```text
pod/web created (server dry run)
```

| Opción | Función |
|---|---|
| `-f pod.yaml` | Lee la configuración desde el archivo. |
| `--dry-run=server` | Solicita que el servidor evalúe la operación sin persistir el recurso. |
| `--validate=strict` | Solicita validación estricta para detectar campos desconocidos o duplicados. |

Cuando el servidor carece de soporte compatible para la validación de campos, `kubectl` puede recurrir a la validación del cliente.

La simulación permite comprobar la estructura y los controles de admisión aplicables. La descarga de la imagen y el arranque de NGINX se comprobarán después de la creación real.

## 7. Provoca y corrige tres errores

Realiza los siguientes experimentos uno por uno sobre `pod.yaml`. Conserva sin cambios `apiVersion`, `kind` y `metadata`.

Durante estos experimentos utiliza únicamente la simulación con validación estricta. Recupera el manifiesto correcto después de cada fallo.

### Error 1. Indentación incorrecta

Mueve `image` un espacio hacia la izquierda. Debe quedar con cinco espacios iniciales en lugar de seis:

```yaml
spec:
  containers:
    - name: web
     image: nginx:1.27.4
```

Guarda el archivo y ejecuta:

```bash
kubectl apply -n default -f pod.yaml \
  --dry-run=server --validate=strict
```

Puedes recibir un error similar a:

```text
error: error parsing pod.yaml: error converting YAML to JSON: yaml: line 8: did not find expected key
```

El número de línea y el mensaje exacto pueden variar. El cliente encuentra un problema al interpretar YAML antes de que el servidor pueda evaluar el objeto.

**Corrección:** alinea `image` con la letra `n` de `name`.

```yaml
spec:
  containers:
    - name: web
      image: nginx:1.27.4
```

Vuelve a validar:

```bash
kubectl apply -n default -f pod.yaml \
  --dry-run=server --validate=strict
```

Debes recuperar la respuesta `created (server dry run)`.

### Error 2. Campo en una ubicación incorrecta

Mueve `image` al mismo nivel que `containers`, con dos espacios iniciales:

```yaml
spec:
  containers:
    - name: web
  image: nginx:1.27.4
```

Ejecuta:

```bash
kubectl apply -n default -f pod.yaml \
  --dry-run=server --validate=strict
```

El archivo es YAML válido, pero la propiedad `image` quedó directamente dentro de `spec`.

Error representativo:

```text
strict decoding error: unknown field "spec.image"
```

También podrían aparecer mensajes sobre la ausencia de la imagen del contenedor.

Investiga ambas rutas:

```bash
kubectl explain pod.spec.image
```

Esta consulta debe indicar que el campo no existe en esa ubicación.

```bash
kubectl explain pod.spec.containers.image
```

Esta consulta muestra la propiedad correcta.

**Corrección:** devuelve `image` al elemento de la lista de contenedores.

```yaml
spec:
  containers:
    - name: web
      image: nginx:1.27.4
```

Comprueba la reparación:

```bash
kubectl apply -n default -f pod.yaml \
  --dry-run=server --validate=strict
```

### Error 3. Nombre de campo desconocido

Mantén la indentación correcta y sustituye únicamente `image` por `imagen`:

```yaml
spec:
  containers:
    - name: web
      imagen: nginx:1.27.4
```

Valida nuevamente:

```bash
kubectl apply -n default -f pod.yaml \
  --dry-run=server --validate=strict
```

Error representativo:

```text
strict decoding error: unknown field "spec.containers[0].imagen"
```

El índice `[0]` identifica el primer contenedor de la lista.

Consulta los nombres de los campos admitidos:

```bash
kubectl explain pod.spec.containers
```

**Corrección:** cambia `imagen` por `image` y guarda el archivo.

Evita desactivar la validación para ocultar el error. Un campo desconocido podría descartarse y producir una configuración diferente de la que pretendías aplicar.

### Resumen de diagnóstico

| Problema | Cómo identificarlo | Solución |
|---|---|---|
| Indentación incorrecta | Error al convertir YAML a JSON. | Alinear las propiedades del contenedor. |
| Campo fuera de lugar | Ruta desconocida `spec.image`. | Mover `image` dentro del contenedor. |
| Campo mal escrito | Ruta desconocida `spec.containers[0].imagen`. | Utilizar el nombre `image`. |

## 8. Demuestra que la simulación no creó el Pod

Comprueba que `pod.yaml` vuelve a contener el manifiesto correcto:

```bash
cat pod.yaml
```

Ejecuta la validación final:

```bash
kubectl apply -n default -f pod.yaml \
  --dry-run=server --validate=strict
```

Resultado esperado:

```text
pod/web created (server dry run)
```

Consulta el recurso:

```bash
kubectl get pod web -n default
```

Resultado esperado:

```text
Error from server (NotFound): pods "web" not found
```

La palabra `created` formaba parte de una simulación. El Pod todavía no está registrado en el clúster.

## 9. Revisa las diferencias antes de aplicar

Ejecuta los siguientes comandos consecutivamente en Bash:

```bash
kubectl diff -n default -f pod.yaml
echo $?
```

Como el Pod todavía no existe, deberías encontrar principalmente líneas con el signo `+`.

Extracto ilustrativo:

```diff
+apiVersion: v1
+kind: Pod
+metadata:
+  name: web
+spec:
+  containers:
+  - image: nginx:1.27.4
+    name: web
```

Pueden aparecer propiedades adicionales incorporadas por Kubernetes.

### Códigos de salida de kubectl diff

| Código | Significado |
|---|---|
| `0` | No existen diferencias. |
| `1` | Existen cambios pendientes. |
| Mayor que `1` | Ocurrió un error durante la comparación. |

En esta primera comparación esperamos `1`. Ejecuta `echo $?` inmediatamente después de `kubectl diff`, porque Bash conserva el código del último comando ejecutado.

Si aparecen cambios sobre un recurso existente que no reconoces o la comparación falla, detente antes de aplicar.

## 10. Crea el Pod desde el manifiesto

Una vez revisados los cambios, ejecuta la operación real:

```bash
kubectl apply -n default -f pod.yaml
```

Resultado esperado:

```text
pod/web created
```

Observa el arranque:

```bash
kubectl get pod web -n default -w
```

Ejemplo de evolución:

```text
NAME   READY   STATUS              RESTARTS   AGE
web    0/1     Pending             0          0s
web    0/1     ContainerCreating   0          2s
web    1/1     Running             0          8s
```

Algunos estados pueden pasar demasiado rápido para observarlos. Espera hasta ver `Running` y `1/1` en la columna `READY`.

Pulsa **Ctrl+C** para detener la observación. El Pod seguirá ejecutándose.

Si permanece en `Pending`, `ErrImagePull` o `ImagePullBackOff`, consulta los eventos:

```bash
kubectl describe pod web -n default
```

Revisa la sección `Events` antes de continuar.

## 11. Compara la configuración deseada con el estado observado

Recupera el objeto almacenado en Kubernetes:

```bash
kubectl get pod web -n default -o yaml
```

Compáralo con el archivo local:

```bash
cat pod.yaml
```

En la salida del clúster encontrarás información adicional, incluyendo valores predeterminados y campos administrados por Kubernetes.

- `spec` contiene la configuración deseada del Pod.
- `status` contiene información sobre su estado observado.
- `metadata` puede incluir identificadores, marcas de tiempo y anotaciones generadas automáticamente.

Cuando el Pod esté funcionando, podrás encontrar una sección similar a:

```yaml
status:
  phase: Running
```

Mantén el manifiesto local centrado en la configuración que deseas administrar. Evita copiar indiscriminadamente los campos generados por el servidor.

## 12. Comprueba la idempotencia de apply

Sin modificar `pod.yaml`, vuelve a ejecutar:

```bash
kubectl apply -n default -f pod.yaml
kubectl get pod web -n default
```

Resultado habitual:

```text
pod/web unchanged
```

Seguirás teniendo un único Pod llamado `web`.

Esta propiedad se conoce como **idempotencia**. Al repetir la operación con la misma configuración mantenemos el resultado deseado sin crear recursos duplicados.

## 13. Actualiza la imagen a la variante Alpine

Abre `pod.yaml` y sustituye `nginx:1.27.4` por `nginx:1.27.4-alpine`.

El archivo completo debe quedar así:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: web
spec:
  containers:
    - name: web
      image: nginx:1.27.4-alpine
```

Guardar el archivo modifica únicamente tu copia local. El Pod conserva la configuración anterior hasta que ejecutes `apply`.

### 13.1. Valida el cambio

```bash
kubectl apply -n default -f pod.yaml \
  --dry-run=server --validate=strict
```

Resultado esperado:

```text
pod/web configured (server dry run)
```

### 13.2. Inspecciona las diferencias

```bash
kubectl diff -n default -f pod.yaml
echo $?
```

Busca un cambio equivalente a:

```diff
-  - image: nginx:1.27.4
+  - image: nginx:1.27.4-alpine
```

El código esperado es `1`.

También pueden aparecer diferencias en la anotación que conserva la última configuración aplicada.

Antes de continuar, confirma que el recurso es el Pod `web`, que pertenece a `default` y que el cambio intencionado corresponde a la imagen.

### 13.3. Aplica la actualización

```bash
kubectl apply -n default -f pod.yaml
```

Resultado esperado:

```text
pod/web configured
```

Observa la actualización:

```bash
kubectl get pod web -n default -w
```

Kubernetes permite actualizar la imagen de un contenedor de un Pod existente. El contenedor puede reiniciarse para ejecutar la nueva imagen, lo que puede provocar una interrupción temporal. Muchos otros campos del Pod son inmutables.

Pulsa **Ctrl+C** cuando termine la transición. Si aparece inmediatamente `1/1`, comprueba igualmente la imagen en el siguiente paso, porque el estado anterior podría permanecer visible durante unos instantes.

### 13.4. Verifica la imagen en ejecución

```bash
kubectl describe pod web -n default
```

Localiza el contenedor `web` en la sección `Containers`. Espera hasta encontrar los valores correspondientes a:

```text
Containers:
  web:
    Image:  nginx:1.27.4-alpine
    State:  Running
    Ready:  True
```

Para contrastar la imagen declarada con la imagen reportada por el contenedor, consulta también:

```bash
kubectl get pod web -n default -o yaml
```

Revisa `spec.containers` y `status.containerStatuses`. La imagen observada puede incluir el nombre completo del registro. Confirma que corresponde a la variante `1.27.4-alpine` y que el contenedor está preparado.

Finalmente, compara de nuevo:

```bash
kubectl diff -n default -f pod.yaml
echo $?
```

El resultado esperado es una comparación sin modificaciones y el código `0`.

## 14. Reto práctico: recupera la imagen inicial

Tu misión es regresar a `nginx:1.27.4` utilizando el mismo manifiesto y el mismo Pod.

Antes de ejecutar los comandos, predice qué imagen aparecerá con el signo `-` y cuál aparecerá con el signo `+`.

### Paso 1. Recupera el contenido original de pod.yaml

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: web
spec:
  containers:
    - name: web
      image: nginx:1.27.4
```

### Paso 2. Valida y compara

```bash
kubectl apply -n default -f pod.yaml \
  --dry-run=server --validate=strict

kubectl diff -n default -f pod.yaml
echo $?
```

Diferencia esperada:

```diff
-  - image: nginx:1.27.4-alpine
+  - image: nginx:1.27.4
```

El código esperado antes de aplicar es `1`.

### Paso 3. Aplica la configuración restaurada

```bash
kubectl apply -n default -f pod.yaml
kubectl get pod web -n default -w
```

Espera a que el contenedor vuelva a estar preparado y detén la observación con **Ctrl+C**.

### Paso 4. Comprueba el resultado

```bash
kubectl describe pod web -n default
kubectl get pod web -n default -o yaml
kubectl diff -n default -f pod.yaml
echo $?
```

Si la transición todavía está en curso, repite las consultas hasta que el estado observado corresponda a la imagen inicial.

### Criterios de éxito

- [ ] El archivo `pod.yaml` contiene `nginx:1.27.4`.
- [ ] La validación estricta del servidor fue satisfactoria.
- [ ] El Pod `web` aparece en `default` con `READY 1/1` y `Running`.
- [ ] `kubectl describe` muestra la imagen inicial y `Ready: True`.
- [ ] El estado del contenedor corresponde a la imagen inicial.
- [ ] `kubectl diff` termina sin diferencias y devuelve `0`.

## 15. Limpia el entorno

Comprueba nuevamente el contexto antes de eliminar el recurso:

```bash
kubectl config current-context
```

Confirma que sigues en el mismo laboratorio y que el Pod corresponde al que creaste durante el ejercicio.

```bash
kubectl get pod web -n default
cat pod.yaml
```

Elimina el Pod utilizando su manifiesto:

```bash
kubectl delete -n default -f pod.yaml
```

Resultado esperado:

```text
pod "web" deleted
```

Comprueba que desapareció:

```bash
kubectl get pod web -n default
```

Resultado esperado:

```text
Error from server (NotFound): pods "web" not found
```

Comprueba que conservas el archivo local:

```bash
cat pod.yaml
```

El archivo debe seguir describiendo el Pod `web` con la imagen `nginx:1.27.4`.

Con esto termina la limpieza del clúster. Puedes conservar el manifiesto para repetir el ejercicio después de comprobar nuevamente el contexto, la disponibilidad del nombre y la validación.

## 16. Preguntas de repaso

1. ¿Qué diferencia existe entre `--dry-run=client` y `--dry-run=server`?
2. ¿Por qué Kubernetes puede rechazar un documento YAML correctamente indentado?
3. ¿Qué representa el índice `[0]` en `spec.containers[0].imagen`?
4. ¿Qué significa que `kubectl diff` termine con código `1`?
5. ¿Por qué una validación satisfactoria todavía no garantiza que NGINX pueda arrancar?
6. ¿Qué revisarías en `kubectl diff` antes de aplicar un cambio de imagen en producción?

## Documentación oficial

Consulta las referencias oficiales para conocer el comportamiento y las opciones disponibles en tu versión de Kubernetes.

- [Objetos de Kubernetes](https://kubernetes.io/docs/concepts/overview/working-with-objects/)
- [Pods](https://kubernetes.io/docs/concepts/workloads/pods/)
- [Administración declarativa mediante archivos de configuración](https://kubernetes.io/docs/tasks/manage-kubernetes-objects/declarative-config/)
- [Referencia de kubectl run](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_run/)
- [Referencia de kubectl explain](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_explain/)
- [Referencia de kubectl apply](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_apply/)
- [Referencia de kubectl diff](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_diff/)
- [Referencia de kubectl delete](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_delete/)
- [Imagen oficial de NGINX](https://hub.docker.com/_/nginx)
