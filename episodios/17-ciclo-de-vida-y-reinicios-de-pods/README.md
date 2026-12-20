# Kubernetes #17 | Ciclo de vida de un Pod, restartPolicy y apagado seguro

### Antes de empezar · elige una sola ruta

Sigue con el entorno del [episodio 5](../05-montaje-de-entorno-local-kubernetes-pa/README.md). No necesitas instalar las dos herramientas.

| Herramienta | Perfil o clúster | Contexto de kubectl | Consulta local |
|---|---|---|---|
| Minikube | `laboratorio` | `laboratorio` | `minikube status -p laboratorio` |
| kind | `laboratorio` | `kind-laboratorio` | `kind get clusters` |

Ejecuta `kubectl config get-contexts` y `kubectl config current-context`. Si el destino no es el laboratorio que reconoces, detente. No ejecutes prácticas contra producción. Comprueba la configuración antes de seleccionar el contexto de tu ruta con `kubectl config use-context laboratorio` o `kubectl config use-context kind-laboratorio`. A partir de aquí los comandos de kubectl son comunes.


**Módulo 2 — Contenedores, kubectl, Namespaces y Ciclo de Vida de los Pods**

En este laboratorio de ManolitoAprende experimentarás con un único Pod llamado `ciclo` y un contenedor llamado `tarea`. Modificarás su comportamiento para observar cuándo termina, cuándo vuelve a arrancar y qué ocurre cuando solicitas su eliminación.

## Objetivos

Al finalizar podrás demostrar con evidencia obtenida del clúster que puedes:

- Diferenciar las cinco fases de un Pod de los tres estados de un contenedor.
- Interpretar `state`, `lastState`, `restartCount` y `exitCode`.
- Comprobar las seis combinaciones de `restartPolicy` y códigos de salida 0 y 1.
- Distinguir un reinicio del contenedor de una recreación del Pod mediante su UID.
- Capturar `SIGTERM` y comprobar cómo afecta el periodo de gracia al apagado.

**Meta observable:** completar las seis pruebas de reinicio y conseguir que una limpieza de 20 segundos imprima `guardado` antes de que desaparezca el Pod.

## 1. Requisitos

- Un clúster Kubernetes de prácticas en funcionamiento.
- `kubectl` instalado y configurado para acceder al clúster.
- Permisos para crear y eliminar Namespaces y Pods, consultar eventos y leer registros.
- Acceso desde los nodos a la imagen `busybox:1.36`, o la imagen disponible localmente.
- Git, un editor de texto y dos terminales. Para el ejercicio de apagado puedes utilizar una tercera terminal.
- Una terminal Bash, como Linux, macOS, WSL o Git Bash, para ejecutar los comandos tal como aparecen aquí.

No necesitas construir imágenes ni instalar componentes adicionales en Kubernetes.

## 2. Descargar el laboratorio

Abre el [repositorio del curso desde el enlace de la descripción](https://github.com/slManuel/kubernetes).

Si todavía no tienes el repositorio, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/17-ciclo-de-vida-y-reinicios-de-pods
```

Si ya lo tienes clonado, ejecuta desde la raíz del repositorio:

```bash
cd episodios/17-ciclo-de-vida-y-reinicios-de-pods
```

Comprueba los archivos del episodio:

```bash
ls README.md lifecycle.yaml
```

| Archivo | Propósito |
|---|---|
| `README.md` | Instrucciones, resultados esperados, diagnóstico y reto |
| `lifecycle.yaml` | Pod inicial con `Never`, salida 0 y diez segundos de gracia |

Realiza todas las modificaciones del laboratorio sobre `lifecycle.yaml`. Guarda el archivo después de cada cambio.

## 3. Entender el ciclo de vida

Imagina una imprenta que recibe un pedido de cien etiquetas. El pedido representa el Pod y la impresora representa el contenedor. El pedido puede seguir abierto mientras la impresora se detiene y vuelve a arrancar.

Kubernetes registra ambos niveles de información por separado.

### Fases del Pod

El campo `status.phase` resume la situación general del Pod.

| Fase | Interpretación |
|---|---|
| `Pending` | Kubernetes aceptó el Pod y todavía está preparando uno o más contenedores. Puede estar esperando un nodo o descargando una imagen. |
| `Running` | El Pod está asignado a un nodo, sus contenedores fueron creados y al menos uno está ejecutándose, arrancando o reiniciándose. |
| `Succeeded` | Todos los contenedores terminaron correctamente y no volverán a iniciarse. |
| `Failed` | Todos los contenedores terminaron, al menos uno falló o fue detenido por el sistema y no habrá nuevos intentos. |
| `Unknown` | Kubernetes no pudo obtener el estado del Pod, normalmente por problemas de comunicación con el nodo. |

`Unknown` es poco habitual. No necesitas interrumpir la comunicación con tu nodo para completar este laboratorio.

### Estados del contenedor

Dentro de `status.containerStatuses[0]` encontrarás la información del único contenedor de este ejercicio.

| Estado | Significado | Campos útiles |
|---|---|---|
| `Waiting` | Está esperando para iniciar o reiniciar. | `reason`, `message` |
| `Running` | Su proceso está ejecutándose. | `startedAt` |
| `Terminated` | Su proceso finalizó. | `reason`, `exitCode`, `signal`, `startedAt`, `finishedAt` |

También consultarás estos campos:

- `state` muestra el estado actual.
- `lastState` conserva información de la ejecución anterior cuando está disponible.
- `restartCount` indica los reinicios registrados del contenedor.
- `metadata.uid` identifica de forma única al Pod.

La columna `STATUS` de `kubectl get pods` presenta una descripción resumida. Valores como `Completed`, `Error`, `ContainerCreating` y `CrashLoopBackOff` pueden aparecer en esa columna sin formar parte de las cinco fases del Pod.

## 4. Verificar el contexto y crear el Namespace

Antes de modificar recursos, comprueba el contexto activo en cada terminal que utilizarás:

```bash
kubectl config current-context
```

Confirma que corresponde a tu clúster de prácticas. Si apunta a otro entorno, detente y selecciona el contexto correcto antes de continuar.

Crea el Namespace exclusivo del episodio:

```bash
kubectl create namespace ciclo-vida
kubectl get namespace ciclo-vida
```

Resultado esperado:

```text
namespace/ciclo-vida created
NAME         STATUS   AGE
ciclo-vida   Active   5s
```

Si recibes `AlreadyExists`, revisa primero su contenido:

```bash
kubectl get all -n ciclo-vida
kubectl get configmaps,secrets,pvc -n ciclo-vida
```

Estas consultas son una inspección inicial. Confirma que el Namespace pertenece exclusivamente a tus prácticas antes de reutilizarlo o eliminarlo. `kubectl get all` no enumera todos los tipos de recursos posibles.

## 5. Revisar el manifiesto inicial

Abre el archivo:

```bash
cat lifecycle.yaml
```

Encontrarás esta configuración:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: ciclo
  namespace: ciclo-vida
  labels:
    app: ciclo
spec:
  restartPolicy: Never
  terminationGracePeriodSeconds: 10
  containers:
    - name: tarea
      image: busybox:1.36
      command: ["sh", "-c"]
      args:
        - |
          echo inicio; sleep 10
          echo fin; exit 0
```

El proceso imprime `inicio`, espera diez segundos, imprime `fin` y termina correctamente.

Hay dos tiempos independientes en este manifiesto:

- `sleep 10` controla cuánto dura el trabajo de la aplicación.
- `terminationGracePeriodSeconds: 10` establece el periodo de gracia para la terminación del Pod.

El valor predeterminado del periodo de gracia es 30 segundos. Aquí utilizamos diez para observar el comportamiento durante el laboratorio.

## 6. Terminal A — Observar los cambios

Antes de crear el Pod, ejecuta:

```bash
kubectl get pods -n ciclo-vida -l app=ciclo -w
```

Mantén esta terminal abierta durante las pruebas. El selector `app=ciclo` permite seguir las sucesivas recreaciones del Pod.

Si el seguimiento se interrumpe, vuelve a ejecutar el comando.

## 7. Prueba 1 — Never con salida 0

En la terminal B, dentro de la carpeta del episodio, ejecuta:

```bash
kubectl apply -f lifecycle.yaml
```

Resultado esperado:

```text
pod/ciclo created
```

La terminal A puede mostrar una secuencia como esta:

```text
NAME    READY   STATUS              RESTARTS   AGE
ciclo   0/1     Pending             0          0s
ciclo   0/1     ContainerCreating   0          1s
ciclo   1/1     Running             0          3s
ciclo   0/1     Completed           0          13s
```

Los tiempos son ilustrativos. Algunas transiciones pueden ser demasiado rápidas para observarlas.

Espera a que la aplicación termine y consulta la fase real:

```bash
kubectl get pod ciclo -n ciclo-vida -o jsonpath='{.status.phase}{"\n"}'
```

Resultado esperado:

```text
Succeeded
```

Inspecciona el contenedor:

```bash
kubectl describe pod ciclo -n ciclo-vida
```

Busca estos valores en la sección `Containers`:

```text
State:          Terminated
  Reason:       Completed
  Exit Code:    0
Restart Count:  0
```

Consulta los registros:

```bash
kubectl logs ciclo -n ciclo-vida -c tarea
```

Resultado esperado:

```text
inicio
fin
```

**Conclusión:** el proceso terminó correctamente y `Never` impidió cualquier reinicio.

## 8. Prueba 2 — Never con salida 1

En `lifecycle.yaml`, conserva `restartPolicy: Never` y sustituye únicamente la última línea del programa por `echo fallo; exit 1`.

El bloque debe quedar así:

```yaml
      args:
        - |
          echo inicio; sleep 10
          echo fallo; exit 1
```

Antes de recrear el Pod, consulta y anota su UID:

```bash
kubectl get pod ciclo -n ciclo-vida -o jsonpath='{.metadata.uid}{"\n"}'
```

Los argumentos del contenedor y la política de reinicio requieren recrear este Pod. Ejecuta los comandos en orden y espera a que termine la eliminación:

```bash
kubectl delete -f lifecycle.yaml
kubectl apply -f lifecycle.yaml
kubectl get pod ciclo -n ciclo-vida -o jsonpath='{.metadata.uid}{"\n"}'
```

El nuevo Pod conserva el nombre `ciclo` y recibe un UID diferente.

Cuando termine el proceso, ejecuta:

```bash
kubectl get pod ciclo -n ciclo-vida -o jsonpath='{.status.phase}{"\n"}'
kubectl describe pod ciclo -n ciclo-vida
kubectl logs ciclo -n ciclo-vida -c tarea
```

Resultado esperado:

```text
Failed
```

En `describe` encontrarás:

```text
State:          Terminated
  Reason:       Error
  Exit Code:    1
Restart Count:  0
```

Registros esperados:

```text
inicio
fallo
```

**Conclusión:** el código 1 indica un fallo y `Never` conserva el resultado sin volver a ejecutar el contenedor.

## 9. Prueba 3 — OnFailure con salida 1

Cambia solamente la política en `lifecycle.yaml`:

```yaml
  restartPolicy: OnFailure
```

Mantén el programa con `echo fallo; exit 1`.

Recrea el Pod y consulta su identidad:

```bash
kubectl delete -f lifecycle.yaml
kubectl apply -f lifecycle.yaml
kubectl get pod ciclo -n ciclo-vida -o jsonpath='{.metadata.uid}{"\n"}'
```

Observa la terminal A. Después del primer fallo, espera hasta que `RESTARTS` sea mayor que cero.

Ejemplo orientativo:

```text
NAME    READY   STATUS             RESTARTS   AGE
ciclo   1/1     Running            0          4s
ciclo   0/1     Error              0          12s
ciclo   1/1     Running            1          15s
ciclo   0/1     CrashLoopBackOff   1          28s
```

Consulta nuevamente el UID y el contador:

```bash
kubectl get pod ciclo -n ciclo-vida -o jsonpath='{.metadata.uid}{" "}{.status.containerStatuses[0].restartCount}{"\n"}'
```

El UID debe coincidir con el registrado después de crear este Pod. El contador debe aumentar conforme se registren nuevos arranques.

### Investigar el estado actual y el anterior

```bash
kubectl describe pod ciclo -n ciclo-vida
```

Si consultas durante una pausa entre reinicios, podrías observar:

```text
State:          Waiting
  Reason:       CrashLoopBackOff
Last State:     Terminated
  Reason:       Error
  Exit Code:    1
Restart Count:  3
```

Si consultas mientras el proceso está activo, `State` puede indicar `Running`.

Consulta directamente los campos de la API:

```bash
kubectl get pod ciclo -n ciclo-vida -o jsonpath='Fase: {.status.phase}{"\n"}Estado actual: {.status.containerStatuses[0].state}{"\n"}Estado anterior: {.status.containerStatuses[0].lastState}{"\n"}Reinicios: {.status.containerStatuses[0].restartCount}{"\n"}'
```

Durante una pausa puedes encontrar la fase `Running` junto con el estado `Waiting` y el motivo `CrashLoopBackOff`.

El kubelet aplica esperas progresivas entre reinicios repetidos. Los intervalos dependen de la configuración y del comportamiento del clúster.

### Recuperar los registros anteriores

Una vez que haya ocurrido al menos un reinicio, ejecuta:

```bash
kubectl logs ciclo -n ciclo-vida -c tarea --previous
```

Resultado esperado, si los registros anteriores siguen disponibles:

```text
inicio
fallo
```

Revisa también la sección `Events`:

```bash
kubectl describe pod ciclo -n ciclo-vida
```

Podrías encontrar eventos `BackOff` relacionados con los reinicios.

**Diagnóstico:** el fallo está programado en `exit 1`. Recrear el Pod reiniciaría el contador, pero el programa volvería a fallar.

## 10. Prueba 4 — OnFailure con salida 0

Conserva `restartPolicy: OnFailure` y corrige la última línea del programa:

```yaml
      args:
        - |
          echo inicio; sleep 10
          echo fin; exit 0
```

Recrea el Pod:

```bash
kubectl delete -f lifecycle.yaml
kubectl apply -f lifecycle.yaml
```

Espera a que termine la ejecución y consulta la fase junto con los reinicios:

```bash
kubectl get pod ciclo -n ciclo-vida -o jsonpath='{.status.phase}{" "}{.status.containerStatuses[0].restartCount}{"\n"}'
```

Resultado esperado:

```text
Succeeded 0
```

Verifica el resultado del programa:

```bash
kubectl logs ciclo -n ciclo-vida -c tarea
kubectl describe pod ciclo -n ciclo-vida
```

Debes encontrar `inicio`, `fin`, código de salida 0 y cero reinicios.

**Conclusión:** `OnFailure` deja de repetir la tarea cuando finaliza correctamente.

## 11. Prueba 5 — Always con salida 0

Cambia la política y conserva el programa exitoso:

```yaml
  restartPolicy: Always
```

La última línea debe seguir siendo `echo fin; exit 0`.

```bash
kubectl delete -f lifecycle.yaml
kubectl apply -f lifecycle.yaml
```

Espera a observar al menos un reinicio en la terminal A. Después ejecuta:

```bash
kubectl get pod ciclo -n ciclo-vida
kubectl describe pod ciclo -n ciclo-vida
kubectl logs ciclo -n ciclo-vida -c tarea --previous
```

Durante una nueva ejecución podrías encontrar:

```text
State:          Running
Last State:     Terminated
  Reason:       Completed
  Exit Code:    0
Restart Count:  1
```

Registros anteriores esperados:

```text
inicio
fin
```

**Conclusión:** `Always` también reinicia contenedores que terminaron correctamente. Es la política predeterminada de un Pod. Un contador positivo por sí solo no demuestra que haya ocurrido un error.

## 12. Prueba 6 — Always con salida 1

Conserva `restartPolicy: Always` y cambia nuevamente el final del programa:

```yaml
      args:
        - |
          echo inicio; sleep 10
          echo fallo; exit 1
```

Recrea el Pod:

```bash
kubectl delete -f lifecycle.yaml
kubectl apply -f lifecycle.yaml
```

Cuando el contador sea mayor que cero, ejecuta:

```bash
kubectl describe pod ciclo -n ciclo-vida
kubectl get pod ciclo -n ciclo-vida -o jsonpath='Codigo anterior: {.status.containerStatuses[0].lastState.terminated.exitCode}{"\n"}Reinicios: {.status.containerStatuses[0].restartCount}{"\n"}'
kubectl logs ciclo -n ciclo-vida -c tarea --previous
```

Resultado esperado después del primer reinicio:

```text
Codigo anterior: 1
Reinicios: 1
```

El número de reinicios puede ser superior según el momento de la consulta.

## 13. Comparar las seis combinaciones

Contrasta tus observaciones con esta matriz para el Pod de un solo contenedor del laboratorio:

| restartPolicy | Salida 0 | Salida 1 |
|---|---|---|
| `Never` | `Succeeded`, cero reinicios | `Failed`, cero reinicios |
| `OnFailure` | `Succeeded`, cero reinicios | Reinicia el contenedor |
| `Always` | Reinicia el contenedor | Reinicia el contenedor |

En los casos con reinicios, la fase puede permanecer en `Running` mientras el contenedor atraviesa estados `Running`, `Terminated` o `Waiting`.

Para comprobar cualquier combinación, utiliza:

```bash
kubectl get pod ciclo -n ciclo-vida -o jsonpath='UID: {.metadata.uid}{"\n"}Politica: {.spec.restartPolicy}{"\n"}Fase: {.status.phase}{"\n"}Estado: {.status.containerStatuses[0].state}{"\n"}Anterior: {.status.containerStatuses[0].lastState}{"\n"}Reinicios: {.status.containerStatuses[0].restartCount}{"\n"}'
```

**Criterio de éxito:** debes poder justificar los seis resultados mediante la política, el código de salida y el contador de reinicios.

## 14. Apagado seguro — Capturar SIGTERM

Ahora mantendremos el proceso activo hasta que solicitemos la eliminación del Pod.

Durante una eliminación normal, el kubelet solicita al entorno de ejecución que detenga el contenedor. En este ejemplo, el shell que actúa como PID 1 recibe `SIGTERM` y ejecuta una rutina de limpieza mediante `trap`.

Reemplaza el contenido completo de `lifecycle.yaml` por el siguiente manifiesto:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: ciclo
  namespace: ciclo-vida
  labels:
    app: ciclo
spec:
  restartPolicy: Never
  terminationGracePeriodSeconds: 10
  containers:
    - name: tarea
      image: busybox:1.36
      command: ["sh", "-c"]
      args:
        - |
          trap 'echo cerrando; sleep 3; echo guardado; exit 0' TERM
          echo listo
          while true; do sleep 1; done
```

El programa realiza estas acciones:

1. Instala una captura para la señal `TERM`.
2. Imprime `listo` y permanece activo.
3. Cuando recibe `SIGTERM`, imprime `cerrando`.
4. Simula una limpieza de tres segundos.
5. Imprime `guardado` y termina con código 0.

El mensaje `guardado` representa la finalización de la limpieza simulada. Este ejercicio no escribe datos en almacenamiento persistente.

### Terminal B — Crear y seguir los registros

Elimina el Pod de la prueba anterior y aplica la nueva configuración:

```bash
kubectl delete -f lifecycle.yaml
kubectl apply -f lifecycle.yaml
kubectl wait -n ciclo-vida --for=condition=Ready pod/ciclo --timeout=90s
kubectl logs -f ciclo -n ciclo-vida -c tarea
```

Resultado esperado:

```text
pod/ciclo condition met
listo
```

Mantén abierto el seguimiento de registros. Espera a ver `listo` antes de solicitar la eliminación.

### Terminal C — Solicitar la eliminación

Comprueba el contexto y elimina el Pod normalmente:

```bash
kubectl config current-context
kubectl delete pod ciclo -n ciclo-vida
```

Observa la terminal B:

```text
listo
cerrando
guardado
```

Entre `cerrando` y `guardado` deberían transcurrir aproximadamente tres segundos.

Cuando termine la eliminación, comprueba que el Pod desapareció:

```bash
kubectl get pod ciclo -n ciclo-vida
```

Resultado esperado:

```text
Error from server (NotFound): pods "ciclo" not found
```

**Criterio de éxito:** los registros contienen `cerrando` y `guardado` en ese orden antes de finalizar el seguimiento.

## 15. Agotar el periodo de gracia

En `lifecycle.yaml`, cambia únicamente el `sleep 3` de la captura por `sleep 20`.

Mantén `terminationGracePeriodSeconds: 10` y conserva el `sleep 1` del bucle.

El bloque de ejecución debe quedar así:

```yaml
      args:
        - |
          trap 'echo cerrando; sleep 20; echo guardado; exit 0' TERM
          echo listo
          while true; do sleep 1; done
```

### Terminal B

Como el Pod anterior ya fue eliminado, aplica directamente el archivo:

```bash
kubectl apply -f lifecycle.yaml
kubectl wait -n ciclo-vida --for=condition=Ready pod/ciclo --timeout=90s
kubectl logs -f ciclo -n ciclo-vida -c tarea
```

### Terminal C

Espera a que aparezca `listo` y ejecuta:

```bash
kubectl delete pod ciclo -n ciclo-vida
```

La terminal B normalmente mostrará:

```text
listo
cerrando
```

El mensaje `guardado` normalmente faltará porque la limpieza necesita veinte segundos y el plazo configurado es de diez.

Cuando se agota el periodo de gracia, el entorno de ejecución puede terminar forzosamente los procesos restantes mediante `SIGKILL`. Esta señal no puede capturarse con `trap`.

Comprueba la eliminación:

```bash
kubectl get pod ciclo -n ciclo-vida
```

Debes recibir `NotFound`.

El periodo de gracia cubre el proceso de terminación. Los tiempos observados pueden variar y la ausencia de una línea de registro, por sí sola, no demuestra qué señal recibió el proceso.

## 16. Reto — Conseguir que termine la limpieza

Tu aplicación necesita veinte segundos para guardar su progreso. Amplía el periodo de gracia para que pueda completar el trabajo.

Modifica únicamente este campo de `lifecycle.yaml`:

```yaml
  terminationGracePeriodSeconds: 30
```

Conserva la captura con `sleep 20`, el bucle con `sleep 1` y la política `Never`.

### Terminal B

```bash
kubectl apply -f lifecycle.yaml
kubectl wait -n ciclo-vida --for=condition=Ready pod/ciclo --timeout=90s
kubectl get pod ciclo -n ciclo-vida -o jsonpath='{.spec.terminationGracePeriodSeconds}{"\n"}'
kubectl logs -f ciclo -n ciclo-vida -c tarea
```

La consulta debe devolver `30`. Espera a que aparezca `listo`.

### Terminal C

```bash
kubectl delete pod ciclo -n ciclo-vida
```

Después de finalizar la eliminación:

```bash
kubectl get pod ciclo -n ciclo-vida
```

### Criterios de éxito del reto

- [ ] El periodo de gracia consultado en la API es de 30 segundos.
- [ ] La rutina de limpieza conserva `sleep 20`.
- [ ] La aplicación imprime `listo` antes de la eliminación.
- [ ] La aplicación imprime `cerrando` al recibir `SIGTERM`.
- [ ] Aproximadamente veinte segundos después aparece `guardado`.
- [ ] La consulta final del Pod devuelve `NotFound`.

Compara los tres experimentos:

| Limpieza simulada | Periodo de gracia | Resultado esperado |
|---|---|---|
| 3 segundos | 10 segundos | Aparece `guardado` |
| 20 segundos | 10 segundos | Normalmente falta `guardado` |
| 20 segundos | 30 segundos | Aparece `guardado` |

## 17. Diagnóstico de problemas frecuentes

### El Pod permanece en Pending o ContainerCreating

```bash
kubectl describe pod ciclo -n ciclo-vida
kubectl get events -n ciclo-vida --sort-by=.metadata.creationTimestamp
```

Revisa los eventos de asignación del nodo y descarga de la imagen. Comprueba que el clúster puede obtener `busybox:1.36`.

### kubectl apply informa que el campo es inmutable

Los cambios de `args` y `restartPolicy` requieren recrear el Pod del ejercicio:

```bash
kubectl delete -f lifecycle.yaml --ignore-not-found
kubectl apply -f lifecycle.yaml
```

### No aparecen registros con --previous

Comprueba si ya ocurrió un reinicio:

```bash
kubectl get pod ciclo -n ciclo-vida -o jsonpath='{.status.containerStatuses[0].restartCount}{"\n"}'
```

Si el contador es cero, todavía no existe un reinicio registrado. Si el Pod fue recreado, los registros del Pod anterior pertenecían a otro UID. La disponibilidad de registros también depende de su conservación en el nodo.

### kubectl wait alcanza el tiempo máximo

```bash
kubectl get pod ciclo -n ciclo-vida
kubectl describe pod ciclo -n ciclo-vida
kubectl logs ciclo -n ciclo-vida -c tarea
```

Comprueba que estás utilizando el programa con la captura de `TERM` y el bucle infinito. Las primeras seis pruebas ejecutan tareas que terminan voluntariamente.

### No aparece guardado durante el reto

Comprueba la configuración efectiva antes de eliminar nuevamente el Pod:

```bash
kubectl get pod ciclo -n ciclo-vida -o jsonpath='{.spec.terminationGracePeriodSeconds}{"\n"}{.spec.containers[0].args[0]}{"\n"}'
```

Verifica que la gracia sea 30, la captura utilice `sleep 20` y el seguimiento de registros esté conectado antes de eliminar el Pod. Utiliza la eliminación normal del ejercicio, sin `--force` ni `--grace-period=0`.

## 18. Limpieza del entorno

Detén los seguimientos que continúen abiertos mediante `Ctrl+C`.

Comprueba nuevamente el contexto y los recursos del Namespace:

```bash
kubectl config current-context
kubectl get all -n ciclo-vida
kubectl get configmaps,secrets,pvc -n ciclo-vida
```

Confirma que el Namespace está dedicado exclusivamente a este laboratorio. Eliminarlo también elimina los recursos que contenga.

```bash
kubectl delete namespace ciclo-vida
```

Resultado esperado:

```text
namespace "ciclo-vida" deleted
```

Verifica que desapareció:

```bash
kubectl get namespace ciclo-vida
```

Resultado esperado:

```text
Error from server (NotFound): namespaces "ciclo-vida" not found
```

Si deseas devolver el archivo local a su configuración inicial y descartar únicamente las modificaciones realizadas durante esta práctica, ejecuta desde la carpeta del episodio:

```bash
git restore -- lifecycle.yaml
```

## 19. Autoevaluación

Responde utilizando las evidencias que obtuviste durante el laboratorio:

1. ¿Cómo puede un Pod estar en `Running` mientras su contenedor está en `Waiting`?
2. ¿Qué diferencia existe entre `Completed` y `Succeeded`?
3. ¿Qué política elegirías para una tarea que debe repetirse únicamente si falla?
4. ¿Por qué puede aumentar `RESTARTS` aunque el código de salida anterior sea 0?
5. ¿Qué campo permite distinguir una recreación del Pod de un reinicio del contenedor?
6. ¿Qué cambiarías si una aplicación necesita veinte segundos para cerrar y solamente dispone de diez?

## Documentación oficial

Consulta las referencias oficiales para verificar el comportamiento y los detalles correspondientes a tu versión de Kubernetes:

- [Ciclo de vida de los Pods, políticas de reinicio y terminación](https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/)
- [Referencia de la API de Pod v1](https://kubernetes.io/docs/reference/kubernetes-api/workload-resources/pod-v1/)
- [JSONPath en kubectl](https://kubernetes.io/docs/reference/kubectl/jsonpath/)
- [Referencia de kubectl logs](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_logs/)
- [Referencia de kubectl wait](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_wait/)
- [Referencia de kubectl delete](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_delete/)
