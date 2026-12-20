# Laboratorio Kubernetes #18 | Init Containers, Sidecars y emptyDir

### Antes de empezar · elige una sola ruta

Sigue con el entorno del [episodio 5](../05-montaje-de-entorno-local-kubernetes-pa/README.md). No necesitas instalar las dos herramientas.

| Herramienta | Perfil o clúster | Contexto de kubectl | Consulta local |
|---|---|---|---|
| Minikube | `laboratorio` | `laboratorio` | `minikube status -p laboratorio` |
| kind | `laboratorio` | `kind-laboratorio` | `kind get clusters` |

Ejecuta `kubectl config get-contexts` y `kubectl config current-context`. Si el destino no es el laboratorio que reconoces, detente. No ejecutes prácticas contra producción. Comprueba la configuración antes de seleccionar el contexto de tu ruta con `kubectl config use-context laboratorio` o `kubectl config use-context kind-laboratorio`. A partir de aquí los comandos de kubectl son comunes.


**Curso Kubernetes · Módulo 2 · ManolitoAprende**

## Objetivos

Al finalizar este laboratorio podrás construir un Pod que genere una página HTML antes de iniciar su servidor web, compartir archivos entre contenedores mediante `emptyDir`, comprobar el orden de arranque y recuperar un inicializador bloqueado.

La meta observable es conseguir que el Pod `web-lab` entregue mediante HTTP el mismo contenido que registra su contenedor auxiliar, después de que el inicializador termine con código de salida `0`.

## 1. Requisitos y archivos

Necesitas un clúster Kubernetes de prácticas operativo, `kubectl` configurado, permisos para administrar los recursos del ejercicio y acceso desde los nodos a la imagen `busybox:1.36`. Los comandos de edición y copia utilizan Bash, disponible también mediante Git Bash o WSL en Windows.

Desde el [repositorio enlazado en la descripción](https://github.com/slManuel/kubernetes), abre el [README del episodio 18](https://github.com/slManuel/kubernetes/tree/main/episodios/18-init-containers-y-sidecars).

Si todavía no tienes una copia local, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/18-init-containers-y-sidecars
```

Si ya clonaste el repositorio, entra desde su raíz con:

```bash
cd episodios/18-init-containers-y-sidecars
```

Trabaja durante todo el laboratorio desde esta carpeta.

| Archivo | Uso |
|---|---|
| `multicontainer.yaml` | Manifiesto inicial con auxiliar convencional. Será nuestro archivo de trabajo. |
| `variantes/sidecar-nativo.yaml` | Observador declarado como sidecar nativo. |
| `variantes/inicializador-bloqueado.yaml` | Fallo intencional por espera infinita. |
| `variantes/reto-resuelto.yaml` | Solución del reto con la espera retirada y el HTML actualizado. |

Todos los manifiestos representan el mismo Pod `web-lab` en `lab18`. Utiliza una variante cada vez. No apliques la carpeta completa.

## 2. Comprende el diseño

```text
Pod web-lab
│
├── preparar (Init Container)
│   └── /datos/index.html ───── escritura ────┐
│                                             │
│                                    contenido (emptyDir)
│                                             │
├── web                                       │
│   └── /www/index.html ◀──── solo lectura ────┤
│       └── httpd :8080                       │
│                                             │
└── observador                                │
    └── /lectura/index.html ◀─ solo lectura ───┘
        └── cat cada 10 segundos
```

Los tres contenedores comparten la red del Pod y montan explícitamente el mismo volumen. Cada contenedor conserva su propio sistema de archivos.

El volumen `emptyDir` comienza vacío cuando el Pod se asigna a un nodo. Sus archivos sobreviven a los reinicios individuales de los contenedores dentro del mismo Pod. Al eliminar el Pod del nodo, se pierde el contenido del volumen. En este ejercicio podemos regenerarlo.

| Componente | Declaración | Comportamiento |
|---|---|---|
| Inicializador tradicional | `spec.initContainers` | Debe terminar correctamente para permitir que avance la inicialización. |
| Auxiliar convencional | `spec.containers` | Se ejecuta junto a la aplicación, sin una dependencia de arranque garantizada entre ambos. |
| Sidecar nativo | `spec.initContainers` con `restartPolicy: Always` | Participa en la secuencia de inicialización y continúa ejecutándose junto a la aplicación. |

## 3. Comprueba el contexto y la versión

Antes de crear cualquier recurso, ejecuta:

```bash
kubectl config current-context
kubectl version
```

Confirma que el contexto corresponde a tu entorno de prácticas. Si apunta a otro clúster, detente y selecciona el contexto correcto antes de continuar.

En la salida de `kubectl version`, revisa `Server Version`.

Los sidecars nativos se introdujeron como característica alfa en Kubernetes 1.28, están habilitados por defecto desde 1.29 y son estables desde 1.33. En versiones anteriores a la estabilidad, comprueba también la configuración de `SidecarContainers` en tu clúster.

Consulta la [documentación oficial de sidecars](https://kubernetes.io/docs/concepts/workloads/pods/sidecar-containers/) para comprobar la compatibilidad de tu entorno. Si carece de soporte, puedes completar el laboratorio con el auxiliar convencional y omitir el paso 10.

## 4. Crea el Namespace de prácticas

```bash
kubectl create namespace lab18
kubectl get namespace lab18
```

Resultado esperado:

```text
NAME    STATUS   AGE
lab18   Active   3s
```

Si recibes `AlreadyExists`, inspecciona el Namespace antes de utilizarlo.

```bash
kubectl get all -n lab18
kubectl get pod web-lab -n lab18 --ignore-not-found
```

`kubectl get all` muestra una selección de recursos. Confirma que tienes autorización para utilizar el Namespace y que `web-lab` no pertenece a otra práctica. Si ya existía, conserva sus recursos y evita eliminar el Namespace durante la limpieza.

## 5. Examina el manifiesto base

```bash
cat multicontainer.yaml
```

Localiza las siguientes secciones:

- `spec.restartPolicy: Always` controla la política de reinicio del Pod.
- `spec.volumes` declara una única vez el volumen `contenido` de tipo `emptyDir`.
- `preparar` monta `/datos` con permiso de escritura.
- `web` monta `/www` con `readOnly: true`.
- `observador` monta `/lectura` con `readOnly: true`.

El inicializador ejecuta este script mediante `sh -ec`:

```sh
echo '<h1>Hola Kubernetes</h1>' > /datos/index.html
test -s /datos/index.html
echo 'contenido listo'
```

La opción `-e` permite terminar ante errores como una escritura fallida. `test -s` comprueba que el archivo existe y contiene datos. La redirección `>` reemplaza el contenido anterior para evitar duplicados en futuras ejecuciones.

El servidor utiliza `httpd -f -p 8080 -h /www`. La opción `-f` mantiene el proceso en primer plano y `-h` establece la raíz del sitio.

El observador ejecuta `cat /lectura/index.html` cada diez segundos. Ambos contenedores normales dependen del archivo generado por `preparar` y pueden iniciar en cualquier orden entre ellos.

## 6. Valida y despliega el Pod

Comprueba primero que el servidor acepta el manifiesto sin almacenarlo.

```bash
kubectl apply --dry-run=server -f multicontainer.yaml
```

Salida esperada para una creación nueva:

```text
pod/web-lab created (server dry run)
```

Si aparece un error, comprueba la indentación, los nombres de los montajes y la ubicación de los campos. Esta validación todavía no comprueba la descarga de imágenes ni la ejecución de los procesos.

Abre dos terminales con el mismo contexto de Kubernetes.

**Terminal 1.** Observa los cambios del Pod.

```bash
kubectl get pods -n lab18 --watch
```

**Terminal 2.** Aplica el manifiesto y espera a que el Pod esté preparado.

```bash
kubectl apply -f multicontainer.yaml
kubectl wait -n lab18 --for=condition=Ready pod/web-lab --timeout=180s
kubectl get pods -n lab18
```

Secuencia ilustrativa de la primera terminal:

```text
NAME      READY   STATUS            RESTARTS   AGE
web-lab   0/2     Pending           0          0s
web-lab   0/2     Init:0/1          0          1s
web-lab   0/2     PodInitializing   0          3s
web-lab   2/2     Running           0          5s
```

Algunos estados pueden ser demasiado breves para aparecer. Los tiempos dependen del entorno. `STATUS` resume información de los contenedores y puede diferir del campo `.status.phase`.

Pulsa `Ctrl+C` en la primera terminal para detener la observación. El Pod seguirá ejecutándose.

## 7. Reconstruye el orden de arranque

```bash
kubectl describe pod web-lab -n lab18
```

Busca `Init Containers` y comprueba el estado de `preparar`.

```text
State:       Terminated
  Reason:    Completed
  Exit Code: 0
```

Compara `Started` y `Finished` del inicializador con `Started` de `web` y `observador`. También puedes extraer las marcas de tiempo directamente.

```bash
kubectl get pod web-lab -n lab18 -o jsonpath='{range .status.initContainerStatuses[*]}{.name}{" inicio="}{.state.terminated.startedAt}{" fin="}{.state.terminated.finishedAt}{" salida="}{.state.terminated.exitCode}{"\n"}{end}'
kubectl get pod web-lab -n lab18 -o jsonpath='{range .status.containerStatuses[*]}{.name}{" inicio="}{.state.running.startedAt}{"\n"}{end}'
```

Los dos contenedores normales deben comenzar en un instante igual o posterior a la finalización de `preparar`, considerando la precisión de las marcas de tiempo. Entre `web` y `observador` no hay un orden obligatorio.

## 8. Comprueba los registros, los montajes y HTTP

Consulta los registros de cada proceso por separado.

```bash
kubectl logs web-lab -n lab18 -c preparar
kubectl logs web-lab -n lab18 -c observador --tail=3
```

El inicializador debe mostrar:

```text
contenido listo
```

Después de varias iteraciones, el observador mostrará:

```html
<h1>Hola Kubernetes</h1>
<h1>Hola Kubernetes</h1>
<h1>Hola Kubernetes</h1>
```

Si acaba de arrancar, puede haber menos líneas. Para observar nuevas lecturas en directo, ejecuta el siguiente comando y termina con `Ctrl+C`.

```bash
kubectl logs -n lab18 web-lab -c observador --follow
```

Lee el archivo desde los dos montajes de solo lectura.

```bash
kubectl exec -n lab18 web-lab -c web -- cat /www/index.html
kubectl exec -n lab18 web-lab -c observador -- cat /lectura/index.html
```

Ambos comandos deben devolver exactamente:

```html
<h1>Hola Kubernetes</h1>
```

El proceso de `preparar` ya terminó, pero el archivo sigue disponible en el volumen.

Ahora realiza una petición HTTP desde `observador`.

```bash
kubectl exec -n lab18 web-lab -c observador -- wget -qO- http://127.0.0.1:8080/
```

Respuesta esperada:

```html
<h1>Hola Kubernetes</h1>
```

La dirección `127.0.0.1` funciona porque los contenedores comparten la red del Pod. Esta última prueba comprueba que el servidor entrega el archivo mediante HTTP.

## 9. Abre la página desde tu equipo

```bash
kubectl port-forward -n lab18 pod/web-lab 8080:8080
```

Mantén la terminal abierta y visita [http://127.0.0.1:8080/](http://127.0.0.1:8080/). Debes ver el encabezado **Hola Kubernetes**.

Si el puerto local está ocupado, utiliza:

```bash
kubectl port-forward -n lab18 pod/web-lab 8081:8080
```

En ese caso abre [http://127.0.0.1:8081/](http://127.0.0.1:8081/).

Pulsa `Ctrl+C` para detener el reenvío antes de continuar.

## 10. Convierte el observador en sidecar nativo

Este paso es opcional y requiere soporte del clúster para sidecars nativos.

Comprueba el esquema disponible.

```bash
kubectl explain pod.spec.initContainers.restartPolicy
cat variantes/sidecar-nativo.yaml
```

En la variante nativa, el bloque completo de `observador` se mueve desde `containers` hasta `initContainers`, inmediatamente después de `preparar`. Se añade `restartPolicy: Always` dentro de `observador`, al mismo nivel que `image`. La política del Pod permanece intacta.

La secuencia resultante es:

```text
preparar termina correctamente
    ↓
observador comienza y permanece activo
    ↓
web comienza y atiende peticiones
```

Sin una `startupProbe`, Kubernetes puede considerar iniciado al sidecar en cuanto su proceso está ejecutándose. Esto no garantiza que haya terminado una tarea interna. En este ejercicio el único archivo necesario ya fue generado por `preparar`.

Antes de eliminar el Pod convencional, valida una creación de prueba con otro nombre. El comando conserva el archivo original y no almacena el Pod de prueba.

```bash
sed 's/^  name: web-lab$/  name: web-lab-prueba/' variantes/sidecar-nativo.yaml | kubectl create --dry-run=server -n lab18 -f -
```

Si el servidor rechaza la variante por incompatibilidad, conserva el Pod convencional y continúa en el paso 11. Si la acepta y tu clúster admite la funcionalidad, copia la variante al archivo de trabajo.

```bash
cp variantes/sidecar-nativo.yaml multicontainer.yaml
kubectl delete pod web-lab -n lab18 --wait=true
kubectl apply --dry-run=server -f multicontainer.yaml
kubectl apply -f multicontainer.yaml
kubectl wait -n lab18 --for=condition=Ready pod/web-lab --timeout=180s
```

Recreamos el Pod porque cambiar su composición afecta campos que Kubernetes normalmente restringe durante una actualización. El nuevo Pod obtiene otro `emptyDir` y debe regenerar la página.

Comprueba el resultado.

```bash
kubectl describe pod web-lab -n lab18
kubectl logs -n lab18 web-lab -c observador --tail=3
kubectl exec -n lab18 web-lab -c observador -- wget -qO- http://127.0.0.1:8080/
```

En `describe` debes encontrar:

```text
Init Containers:
  preparar:
    State: Terminated
      Reason: Completed
      Exit Code: 0
  observador:
    State: Running
Containers:
  web:
    State: Running
```

Compara las marcas de tiempo. `preparar` debe finalizar antes de que comience `observador`, y el sidecar debe alcanzar el estado de iniciado antes de que Kubernetes avance a `web`. La respuesta HTTP y los registros deben conservar `<h1>Hola Kubernetes</h1>`.

Durante el apagado, Kubernetes procura terminar los sidecars nativos después de los contenedores principales y en orden inverso al de declaración entre los propios sidecars. Si se agota el periodo de gracia, los procesos restantes pueden terminar de forma forzada.

## 11. Provoca un inicializador bloqueado

Esta variante recupera el diseño convencional. `observador` vuelve a `containers` y pierde su política individual de reinicio.

Examina el archivo antes de utilizarlo.

```bash
cat variantes/inicializador-bloqueado.yaml
```

El fallo intencional está en estas cuatro líneas insertadas antes de generar el HTML:

```sh
until [ -f /datos/permiso ]; do
  echo 'esperando permiso'
  sleep 5
done
```

Ningún proceso crea el archivo. Además, `web` y `observador` deben esperar a que termine `preparar`.

Recrea exclusivamente el Pod de laboratorio.

```bash
cp variantes/inicializador-bloqueado.yaml multicontainer.yaml
kubectl delete pod web-lab -n lab18 --wait=true
kubectl apply --dry-run=server -f multicontainer.yaml
kubectl apply -f multicontainer.yaml
kubectl get pods -n lab18 --watch
```

Cuando aparezca `Init:0/1`, observa que el Pod permanece en ese estado y pulsa `Ctrl+C`.

## 12. Diagnostica antes de intervenir

Ejecuta dos consultas separadas por unos segundos.

```bash
kubectl get pods -n lab18
sleep 15
kubectl get pods -n lab18
kubectl describe pod web-lab -n lab18
kubectl logs web-lab -n lab18 -c preparar --tail=3
```

Resultado ilustrativo:

```text
NAME      READY   STATUS     RESTARTS   AGE
web-lab   0/2     Init:0/1   0          45s
```

Registros esperados:

```text
esperando permiso
esperando permiso
esperando permiso
```

Busca estas evidencias en `describe`:

- `preparar` continúa en `Running`.
- `web` y `observador` permanecen en `Waiting`.
- La antigüedad del Pod aumenta y el contador de reinicios puede seguir en cero.

El inicializador está activo y su condición de salida nunca se cumple. Un proceso puede bloquear el arranque sin haber fallado ni haberse reiniciado.

## 13. Desbloquea el Pod temporalmente

Mientras `preparar` siga ejecutándose, crea el archivo que espera.

```bash
kubectl exec -n lab18 web-lab -c preparar -- touch /datos/permiso
kubectl get pods -n lab18 --watch
```

En la siguiente iteración, el inicializador detectará el archivo, generará la página y terminará. Cuando observes `2/2 Running`, pulsa `Ctrl+C`.

```bash
kubectl wait -n lab18 --for=condition=Ready pod/web-lab --timeout=180s
kubectl logs -n lab18 web-lab -c preparar --tail=3
kubectl exec -n lab18 web-lab -c observador -- wget -qO- http://127.0.0.1:8080/
```

El último mensaje de `preparar` debe ser `contenido listo` y la petición debe devolver `<h1>Hola Kubernetes</h1>`.

La intervención es temporal. Al recrear el Pod desaparecerá `/datos/permiso` junto con el `emptyDir`. Para corregir la causa, elimina del manifiesto las cuatro líneas comprendidas entre `until` y `done` dentro de `preparar`.

Si una aplicación real necesita esperar una dependencia, identifica quién la proporciona, define un límite de espera y registra un error claro cuando no esté disponible. Evita que un inicializador dependa de un contenedor que solo podrá arrancar después de él.

## 14. Reto práctico — Laboratorio completado

Edita `multicontainer.yaml` y realiza estos cambios:

1. Retira la espera de `/datos/permiso` del inicializador.
2. Sustituye `Hola Kubernetes` por `Laboratorio completado`.
3. Conserva `test -s`, el mensaje `contenido listo` y el observador convencional.

El script de `preparar` debe quedar así:

```sh
echo '<h1>Laboratorio completado</h1>' > /datos/index.html
test -s /datos/index.html
echo 'contenido listo'
```

Si quieres comparar tu edición con la solución incluida, ejecuta:

```bash
diff -u variantes/reto-resuelto.yaml multicontainer.yaml
```

Si los archivos son idénticos, `diff` no imprime diferencias. También puedes utilizar directamente la solución preparada.

```bash
cp variantes/reto-resuelto.yaml multicontainer.yaml
```

Recrea el Pod para comprobar la corrección con un volumen nuevo. Esta vez no ejecutes `touch`.

```bash
kubectl delete pod web-lab -n lab18 --wait=true
kubectl apply --dry-run=server -f multicontainer.yaml
kubectl apply -f multicontainer.yaml
kubectl wait -n lab18 --for=condition=Ready pod/web-lab --timeout=180s
kubectl get pods -n lab18
```

Verifica las tres condiciones de éxito.

```bash
kubectl describe pod web-lab -n lab18
kubectl get pod web-lab -n lab18 -o jsonpath='{.status.initContainerStatuses[?(@.name=="preparar")].state.terminated.reason}{" "}{.status.initContainerStatuses[?(@.name=="preparar")].state.terminated.exitCode}{"\n"}'
kubectl logs -n lab18 web-lab -c observador --tail=1
kubectl exec -n lab18 web-lab -c observador -- wget -qO- http://127.0.0.1:8080/
```

Los últimos tres comandos deben producir, respectivamente:

```text
Completed 0
<h1>Laboratorio completado</h1>
<h1>Laboratorio completado</h1>
```

**Criterio de éxito:** el nuevo Pod alcanza `2/2 Running` sin intervención manual, `preparar` termina con código cero y tanto los registros del observador como la respuesta HTTP contienen exactamente el nuevo HTML.

## 15. Limpieza

Detén cualquier `--watch`, seguimiento de registros o `port-forward` que siga abierto mediante `Ctrl+C`.

Elimina el Pod definido en el archivo de trabajo y comprueba su ausencia.

```bash
kubectl delete -f multicontainer.yaml --ignore-not-found --wait=true
kubectl get pod web-lab -n lab18 --ignore-not-found
```

La segunda consulta debe finalizar sin mostrar el Pod. Su volumen `emptyDir` se elimina con él.

**Únicamente si creaste `lab18` para este ejercicio y continúa siendo de uso exclusivo**, elimina también el Namespace.

```bash
kubectl delete namespace lab18
kubectl get namespace lab18 --ignore-not-found
```

La última consulta debe finalizar sin mostrar el Namespace.

Si trabajaste sobre una copia Git y quieres recuperar el manifiesto inicial, puedes restaurar solamente el archivo de trabajo. Este comando descarta sus modificaciones locales, así que guarda antes cualquier cambio que quieras conservar.

```bash
git restore -- multicontainer.yaml
```

## Preguntas de repaso

1. ¿Qué tarea de tu aplicación trasladarías a un Init Container y cómo demostrarías que terminó correctamente?
2. ¿Cuándo elegirías un sidecar nativo frente a un auxiliar convencional?
3. Si un Pod permanece en `Init:0/1`, ¿qué comprobarías antes de eliminarlo?
4. ¿Qué ocurriría con `index.html` si se reiniciara únicamente `web`? ¿Y si eliminaras el Pod completo?

## Documentación oficial

- [Init Containers](https://kubernetes.io/docs/concepts/workloads/pods/init-containers/)
- [Sidecar Containers](https://kubernetes.io/docs/concepts/workloads/pods/sidecar-containers/)
- [Volúmenes emptyDir](https://kubernetes.io/docs/concepts/storage/volumes/#emptydir)
- [Ciclo de vida de los Pods](https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/)
- [Diagnóstico de Init Containers](https://kubernetes.io/docs/tasks/debug/debug-application/debug-init-containers/)
- [Compartir datos entre contenedores de un Pod](https://kubernetes.io/docs/tasks/access-application-cluster/communicate-containers-same-pod-shared-volume/)
