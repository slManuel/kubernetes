# Episodio 7 · Checkpoint de inicio de Kubernetes

**Módulo 1 · Puerta de Entrada a Kubernetes desde Cero**

En este laboratorio comprobarás que tu instalación funciona, provocarás un fallo de conexión controlado y recuperarás tu entorno local conservando sus datos.

## Objetivos

Al finalizar podrás demostrar que:

- `kubectl` está instalado y funciona localmente.
- El contexto seleccionado corresponde a tu laboratorio.
- El servidor de la API de Kubernetes responde.
- El nodo `minikube` aparece en estado `Ready`.
- Puedes identificar y recuperar un perfil detenido sin eliminarlo.
- Puedes repetir las comprobaciones mediante un script de Bash.

**Criterio de éxito:** recuperar el mismo perfil de Minikube, obtener `Ready`, completar el diagnóstico de diez preguntas y conseguir que el script termine con código `0`.

## 1. Mapa actualizado del curso

El curso conserva los vídeos publicados y organiza el recorrido completo en 15 módulos y 147 episodios.

| Módulo | Episodios | Recorrido |
|---|---|---|
| **M1** | **1–7** | **Fundamentos y laboratorio local · Estás aquí** |
| M2 | 8–20 | Contenedores, kubectl, Namespaces y Pods |
| M3 | 21–28 | Arquitectura, reconciliación y scheduling |
| M4 | 29–40 | Workloads, configuración, recursos y despliegues seguros |
| M5 | 41–51 | Redes, Services, Gateway API, DNS y HTTPS |
| M6 | 52–60 | Almacenamiento persistente y StatefulSets |
| M7 | 61–72 | Administración con kubeadm, alta disponibilidad y etcd |
| M8 | 73–82 | Kustomize, Helm, GitOps, CI/CD y operadores |
| M9 | 83–96 | Observabilidad, rendimiento, autoscaling y diagnóstico |
| M10 | 97–107 | Seguridad, Zero Trust y políticas de admisión |
| M11 | 108–113 | Terraform, AWS EKS y Google GKE |
| M12 | 114–123 | FinOps, Karpenter, Istio y entrega progresiva |
| M13 | 124–132 | Recuperación ante desastres y operación multiclúster |
| M14 | 133–139 | Proyecto profesional de portfolio y operación SRE |
| M15 | 140–147 | Preparación CKAD y CKA, simulacros y cierre profesional |

```text
M1 ──► M2 ──► M3 ──► M4 ──► M5
 ★                            │
 E7                           ▼
M10 ◄── M9 ◄── M8 ◄── M7 ◄── M6
 │
 ▼
M11 ──► M12 ──► M13 ──► M14 ──► M15
                                  │
                                  ▼
                             Episodio 147
```

Hoy completas el primer módulo. El cierre definitivo del curso corresponde al episodio 147.

## 2. Conceptos antes de comenzar

- **Terminal:** aplicación que permite introducir instrucciones mediante texto y observar sus resultados.
- **Comando:** instrucción que escribes en una terminal para solicitar una operación.
- **Archivo:** contenido almacenado con un nombre y una ubicación. Puede contener documentación o instrucciones ejecutables.
- **Bash:** intérprete que procesa comandos y permite ejecutar scripts.

Abre una terminal con Bash y prueba tu primer comando:

```bash
echo Hola
```

Resultado esperado:

```text
Hola
```

## 3. Requisitos

Necesitas el entorno local preparado en los episodios anteriores:

- Una terminal con Bash. En Windows puedes utilizar Git Bash o WSL, siempre que las herramientas y la configuración del laboratorio estén disponibles en ese entorno.
- `kubectl` instalado y accesible desde la terminal.
- Minikube instalado con un perfil local existente llamado `minikube`.
- El controlador utilizado por Minikube disponible y funcionando.
- Permisos para consultar los nodos del laboratorio.
- Git si decides clonar el repositorio. También puedes descargarlo como ZIP.

La demostración utiliza un perfil de Minikube con un nodo llamado `minikube`. Si trabajas con otra herramienta, puedes realizar las consultas generales de Kubernetes después de verificar tu contexto. La parada, el arranque y el script de este episodio están preparados para el laboratorio de Minikube descrito aquí.

Consulta las instrucciones oficiales para instalaciones, versiones y compatibilidad:

- [Instalación de kubectl](https://kubernetes.io/docs/tasks/tools/)
- [Primeros pasos con Minikube](https://minikube.sigs.k8s.io/docs/start/)

## 4. Localiza los materiales

Abre el [repositorio oficial del curso](https://github.com/slManuel/kubernetes) desde el enlace de la descripción del vídeo.

Si todavía no lo has descargado, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/07-cmxtn1l5800031eiehd50yloc
```

Si ya tienes el repositorio, ejecuta el siguiente comando desde su raíz:

```bash
cd episodios/07-cmxtn1l5800031eiehd50yloc
```

Si descargaste el ZIP, descomprímelo y abre la terminal en la carpeta de este episodio.

Comprueba el contenido:

```bash
ls
ls entorno
```

Debes encontrar esta estructura:

```text
.
├── README.md
└── entorno
    └── verificar.sh
```

`README.md` contiene la guía que estás leyendo. `entorno/verificar.sh` contiene las comprobaciones automatizadas.

Ejecuta los siguientes pasos desde la carpeta que contiene este README.

## 5. Comprende la comunicación

`kubectl` es el programa cliente que utilizas para consultar Kubernetes. El servidor de la API recibe las solicitudes, normalmente mediante HTTPS, y devuelve las respuestas.

Un clúster es un conjunto de máquinas coordinadas. Cada una de esas máquinas se denomina nodo. En este laboratorio, una misma máquina puede realizar funciones de coordinación y ejecución de aplicaciones.

```text
Tu ordenador
    │
    ├── Terminal y Bash
    │       │
    │       └── kubectl
    │              │
    │              ├── Contexto seleccionado
    │              │
    │              └── HTTPS ──► API de Kubernetes
    │                                  │
    │                                  └── Estado de los nodos
    │
    └── Minikube ──► Administración del perfil local
```

Por ejemplo, puedes comprobar la versión del cliente aunque el clúster esté detenido. Dentro de unos minutos lo demostrarás.

## 6. Comprueba el destino

Minikube utiliza perfiles para administrar laboratorios independientes. Consulta los perfiles disponibles:

```bash
minikube profile list
```

Localiza el perfil `minikube` y comprueba que aparece en ejecución (`Running`).

Si el perfil ya existe y está detenido, arráncalo antes de continuar:

```bash
minikube start -p minikube
```

Si el perfil no existe, vuelve a la preparación del entorno del episodio 5 antes de realizar este ejercicio de recuperación.

Un contexto de `kubectl` reúne la configuración del destino y la identidad utilizada para realizar las consultas. Comprueba el contexto activo:

```bash
kubectl config current-context
```

Resultado esperado:

```text
minikube
```

**Si aparece otro nombre, detente.** Confirma a qué laboratorio corresponde antes de realizar consultas. El perfil de Minikube y el contexto de kubectl son objetos diferentes, aunque en esta demostración compartan el mismo nombre.

Puedes consultar los contextos configurados localmente con:

```bash
kubectl config get-contexts
```

Continúa únicamente cuando hayas identificado y confirmado el contexto local previsto.

## 7. Primera prueba — Comprueba el cliente

```bash
kubectl version --client
```

Busca una salida similar a esta:

```text
Client Version: v1.32.0
Kustomize Version: v5.5.0
```

Los números anteriores son ilustrativos. Tu instalación puede mostrar versiones diferentes.

Esta prueba comprueba que el programa local puede ejecutarse. Todavía falta comprobar la comunicación con Kubernetes.

### Si aparece `command not found`

```bash
command -v kubectl
```

Un resultado posible es:

```text
/usr/local/bin/kubectl
```

Si no devuelve ninguna ubicación, revisa la instalación y la variable `PATH`. Esta variable contiene los directorios donde el intérprete busca los programas disponibles.

Resuelve el problema local antes de continuar.

## 8. Segunda prueba — Comprueba la API

```bash
kubectl cluster-info
```

Ejemplo de salida:

```text
Kubernetes control plane is running at https://127.0.0.1:8443
```

La dirección, el puerto y las líneas adicionales dependen de tu instalación.

Busca la información del plano de control y comprueba que la consulta termina correctamente. El plano de control coordina el funcionamiento del clúster.

## 9. Tercera prueba — Comprueba los nodos

```bash
kubectl get nodes
```

Ejemplo de salida:

```text
NAME       STATUS   ROLES           AGE   VERSION
minikube   Ready    control-plane   1d    v1.32.0
```

En este comando, `kubectl` identifica el programa, `get` solicita información y `nodes` identifica el recurso.

Revisa estas dos columnas:

| Columna | Qué debes comprobar |
|---|---|
| `NAME` | Aparece el nodo esperado, `minikube`. |
| `STATUS` | El nodo aparece en `Ready`. |

`Ready` indica que la condición de disponibilidad del nodo es positiva. Las aplicaciones ejecutadas dentro del clúster requieren sus propias comprobaciones.

Si tienes varios nodos, comprueba sus nombres y revisa cada fila. Una lista vacía o incompleta impide dar por superada la práctica.

### Guarda tu referencia inicial

Antes de provocar el fallo debes tener las tres comprobaciones satisfactorias:

- [ ] El cliente muestra `Client Version`.
- [ ] La consulta al plano de control responde.
- [ ] El nodo `minikube` aparece en `Ready`.

## 10. Provoca un fallo controlado

> Realiza esta sección exclusivamente sobre tu perfil local de prácticas. Confirma que puedes interrumpirlo y que no contiene trabajos que necesiten permanecer activos. Evita eliminar el perfil.

Detén el laboratorio:

```bash
minikube stop -p minikube
```

La opción `-p` identifica el perfil. La parada conserva el laboratorio para reanudarlo posteriormente.

Espera a que termine y vuelve a consultar los nodos:

```bash
kubectl get nodes
```

Ahora esperamos un error de conexión. Un ejemplo posible es:

```text
Unable to connect to the server: dial tcp 127.0.0.1:8443: connect: connection refused
```

También podrías recibir un tiempo de espera agotado u otro error de transporte. La dirección y el mensaje pueden variar.

Anota el destino y el motivo final del error. En esta fase esperamos que la consulta falle.

## 11. Diagnostica la interrupción

Ejecuta los comandos individualmente para observar cada resultado, incluso cuando una consulta falle.

### Comprueba el cliente otra vez

```bash
kubectl version --client
```

La versión debería seguir apareciendo. El cliente instalado continúa disponible.

### Confirma el contexto

```bash
kubectl config current-context
```

Deberías seguir viendo `minikube`. Si el contexto cambió, interrumpe las consultas y revisa el destino.

### Repite la consulta al servidor

```bash
kubectl cluster-info
```

En el escenario de la demostración, la comunicación continúa fallando.

### Consulta directamente a Minikube

```bash
minikube status -p minikube
```

Ejemplo abreviado:

```text
minikube
type: Control Plane
host: Stopped
kubelet: Stopped
apiserver: Stopped
```

Busca `Stopped`. Minikube puede devolver un código de salida diferente de cero cuando el perfil está detenido. En esta etapa es un resultado esperado.

### Distingue los síntomas

| Síntoma | Qué demuestra | Qué revisar |
|---|---|---|
| `command not found` | El intérprete no encuentra el programa. | Instalación y `PATH`. |
| `connection refused` | No se pudo establecer la conexión con el destino. | Contexto, dirección y estado del entorno. |
| Tiempo de espera agotado | La comunicación no se completó a tiempo. | Disponibilidad del destino y conectividad. |
| `Forbidden` o HTTP 403 | El servidor respondió y rechazó la operación por autorización. | Identidad y permisos. |
| `NotReady` | La API respondió y comunicó un problema de disponibilidad del nodo. | Estado del nodo y sus componentes. |

En este ejercicio conocemos la causa porque acabamos de detener el perfil y comprobamos su estado. Un error de conexión por sí solo no demuestra que Minikube esté detenido.

## 12. Recupera el mismo laboratorio

Arranca el perfil previamente detenido:

```bash
minikube start -p minikube
```

Espera a que termine el arranque. Después consulta su estado:

```bash
minikube status -p minikube
```

Ejemplo de resultado esperado:

```text
minikube
type: Control Plane
host: Running
kubelet: Running
apiserver: Running
kubeconfig: Configured
```

Si algún componente continúa detenido, revisa los mensajes del arranque antes de continuar.

Confirma nuevamente el destino y repite las consultas:

```bash
kubectl config current-context
```

Cuando hayas confirmado `minikube`, ejecuta:

```bash
kubectl cluster-info
kubectl get nodes
```

Si aparece `NotReady` durante el arranque, espera y repite:

```bash
kubectl get nodes
```

La recuperación queda demostrada cuando la API responde y vuelve a aparecer el nodo `minikube` en `Ready`.

### Compara los tres momentos

| Comprobación | Antes | Perfil detenido | Recuperado |
|---|---|---|---|
| Versión del cliente | Disponible | Disponible | Disponible |
| Contexto | `minikube` | `minikube` | `minikube` |
| Consulta a la API | Correcta | Error de conexión | Correcta |
| Consulta de nodos | `Ready` | Sin tabla por fallo de conexión | `Ready` |
| Perfil local | `Running` | `Stopped` | `Running` |

## 13. Automatiza las comprobaciones

Un script reúne instrucciones para repetir una tarea de manera consistente.

Desde la carpeta del episodio, revisa primero su contenido:

```bash
cat entorno/verificar.sh
```

Después ejecútalo:

```bash
bash entorno/verificar.sh
```

Consulta inmediatamente su código de salida:

```bash
echo $?
```

Resultado esperado tras recuperar el laboratorio:

```text
0
```

El script comprueba la disponibilidad de `kubectl`, el contexto, la versión del cliente, la respuesta de `cluster-info`, la lista de nodos y la condición `Ready` de cada nodo encontrado. También exige que exista el nodo `minikube`.

El script utiliza consultas de lectura y fija explícitamente el contexto `minikube` para las consultas remotas. No cambia el contexto, no instala programas y no arranca, detiene ni elimina perfiles.

### Códigos de salida

| Código | Significado |
|---|---|
| `0` | Las comprobaciones automatizadas fueron satisfactorias. |
| `1` | `kubectl` no está disponible o falló la consulta de su versión. |
| `2` | No se pudo determinar el contexto o es diferente de `minikube`. |
| `3` | Falló la consulta `cluster-info`. |
| `4` | Falló la consulta de nodos o no se pudo obtener su estado. |
| `5` | La lista está vacía, falta el nodo esperado o algún nodo no tiene `Ready=True`. |

El script se detiene ante una comprobación fallida. Lee también el mensaje original de `kubectl` para distinguir un problema de conexión de un problema de permisos.

En un laboratorio con más de un nodo, contrasta manualmente la lista completa con tu inventario esperado. El script conoce el nombre del nodo principal de esta demostración.

## 14. Diagnóstico inicial — Diez preguntas

Anota tus respuestas antes de desplegar el solucionario. Asigna un punto por cada respuesta correcta.

1. ¿Qué herramienta abres para introducir instrucciones mediante texto y observar sus resultados?
2. ¿Qué representa la línea completa `kubectl get nodes` y qué significa cada parte?
3. ¿Qué dos archivos necesitas localizar para repetir este laboratorio y para qué sirve cada uno?
4. Si `kubectl version --client` devuelve una versión válida, ¿puedes asegurar que el clúster está funcionando?
5. ¿Cómo compruebas que vas a consultar el laboratorio correcto?
6. ¿Qué comando de este ejercicio utilizas para comprobar la comunicación con Kubernetes?
7. ¿Qué comando y qué columnas permiten comprobar la disponibilidad de los nodos?
8. ¿Qué diferencia existe entre `connection refused` y `NotReady`?
9. ¿Cómo recuperas el perfil `minikube` detenido conservando su información?
10. ¿Qué cuatro resultados debe mostrar tu captura para que otra persona pueda comprobar el laboratorio?

<details>
<summary>Mostrar las diez respuestas explicadas</summary>

1. **La terminal.** Dentro de ella, el intérprete procesa las instrucciones y permite ejecutar programas.
2. **Es un comando.** `kubectl` es el programa, `get` es la operación de consulta y `nodes` es el recurso solicitado.
3. **`README.md` y `entorno/verificar.sh`.** El primero contiene la guía. El segundo automatiza las comprobaciones mediante Bash.
4. **No.** La opción `--client` comprueba el programa local, incluso cuando el servidor está detenido.
5. **`kubectl config current-context`.** Debes comparar el resultado con el contexto previsto, `minikube` en esta práctica.
6. **`kubectl cluster-info`.** Una respuesta satisfactoria con información del plano de control demuestra que esa consulta se completó.
7. **`kubectl get nodes`.** Revisa `NAME` para identificar los nodos esperados y `STATUS` para comprobar que aparecen en `Ready`.
8. **Son fallos de capas distintas.** `connection refused` indica que la conexión fue rechazada. `NotReady` aparece después de recibir información del servidor sobre un nodo que no está disponible.
9. **`minikube start -p minikube`.** Después comprueba `minikube status -p minikube`, el contexto, la consulta al servidor y el estado de los nodos.
10. **Versión del cliente, contexto previsto, respuesta satisfactoria de la API y nodos esperados en `Ready`.** Deben verse tanto los comandos como sus resultados reales.

</details>

**Mi resultado:** ____ / 10.

Repite las comprobaciones relacionadas con las preguntas que hayas fallado. Conserva tus respuestas y tu puntuación real.

## 15. Prepara y entrega una captura verificable

Realiza esta sección después de recuperar el laboratorio y antes de detenerlo nuevamente.

Amplía la terminal y ejecuta consecutivamente:

```bash
kubectl version --client
kubectl config current-context
kubectl cluster-info
kubectl get nodes
```

Puedes incluir la fecha de ejecución mediante:

```bash
date
```

La captura debe mostrar los comandos escritos y sus respuestas reales. Asegúrate de que se lean los siguientes elementos:

- [ ] La línea `Client Version`.
- [ ] El contexto `minikube`.
- [ ] La respuesta satisfactoria del plano de control.
- [ ] Las columnas `NAME` y `STATUS` y el nodo `minikube` en `Ready`.

Antes de compartirla, revisa que no exponga credenciales, tokens, nombres privados, rutas personales ni direcciones sensibles. Oculta únicamente los datos sensibles y conserva legibles los resultados técnicos.

Guarda la captura, por ejemplo, como `checkpoint-07.png`. Acompáñala con tus diez respuestas, tu puntuación y una explicación breve del fallo y su recuperación.

Puedes utilizar esta plantilla para tu entrega:

```text
Episodio 7 — Checkpoint de inicio
Fecha:
Contexto comprobado:
Estado inicial del nodo:
Error observado después de detener Minikube:
Comprobación que siguió funcionando:
Causa confirmada del fallo:
Comando utilizado para recuperar el perfil:
Estado final del nodo:
Código de salida del script:
Resultado del diagnóstico: __ / 10
Respuestas numeradas del 1 al 10:
```

Adjunta la captura y el texto en el espacio de entrega indicado por tu curso, si está disponible. Si estudias de forma independiente, conserva ambos como evidencia de progreso. No necesitas publicar información de tu clúster en GitHub.

## 16. Limpieza del entorno

La práctica no crea aplicaciones ni recursos adicionales en Kubernetes.

Cuando hayas guardado tu evidencia, puedes detener el perfil local para liberar recursos:

```bash
minikube stop -p minikube
minikube status -p minikube
```

Comprueba que aparece `Stopped`. El perfil queda disponible para reanudarlo posteriormente.

Para volver a utilizarlo:

```bash
minikube start -p minikube
```

Conserva el laboratorio para los próximos episodios. No necesitas eliminarlo ni recrearlo.

## 17. Lista final de comprobación

- [ ] Identifiqué el cliente, el contexto, la API y el nodo.
- [ ] Comprobé el funcionamiento inicial del laboratorio.
- [ ] Detuve exclusivamente el perfil local autorizado.
- [ ] Observé un fallo de conexión y comprobé que el cliente seguía funcionando.
- [ ] Confirmé el estado detenido mediante Minikube.
- [ ] Recuperé el mismo perfil y comprobé `Ready`.
- [ ] Ejecuté el script y obtuve código `0` antes de la limpieza.
- [ ] Respondí y corregí las diez preguntas.
- [ ] Guardé una captura verificable y una explicación del incidente.

## Para comentar en el vídeo

1. ¿Qué comprobarías primero si `kubectl` muestra su versión, pero no consigue conectarse al clúster?
2. ¿Cómo distinguirías un nodo `NotReady` de un servidor de Kubernetes inaccesible?
3. ¿Qué parte de la nueva ruta del curso te gustaría dominar y qué proyecto construirías con ella?

## Referencias oficiales

- [Referencia de kubectl](https://kubernetes.io/docs/reference/kubectl/)
- [Organización del acceso mediante kubeconfig](https://kubernetes.io/docs/concepts/configuration/organize-cluster-access-kubeconfig/)
- [Nodos y condiciones de disponibilidad](https://kubernetes.io/docs/concepts/architecture/nodes/)
- [Comandos de Minikube](https://minikube.sigs.k8s.io/docs/commands/)

---

**Módulo 1 completado.** En el episodio 8 comenzarás a construir y ejecutar tu primera imagen de contenedor.
