# Kubernetes desde cero #6 | Cómo estudiar 5 horas por semana sin gastar en la nube

**ManolitoAprende · Módulo 1 · Episodio 6**

Aprende a organizar una rutina semanal de estudio y a utilizar tu laboratorio local de Kubernetes sin contratar infraestructura en la nube.

## Objetivos

Al finalizar esta práctica podrás:

- Distribuir cinco horas de estudio en cuatro sesiones semanales.
- Comprobar el estado de tu clúster local de Minikube.
- Iniciar el laboratorio cuando esté detenido.
- Verificar la comunicación con la API de Kubernetes mediante `kubectl`.
- Detener el clúster conservando su estado.
- Registrar los resultados y errores para la siguiente sesión.

**Meta observable:** completar el ciclo de inicio, comprobación, consulta y detención del laboratorio, dejando constancia de los resultados en tu libreta de estudio.

## 1. Material del episodio

Abre el [repositorio del curso](https://github.com/slManuel/kubernetes) desde el enlace de la descripción del video y busca la carpeta `episodios/06-ruta-de-estudio-kubernetes-5-horas-sem`.

Si todavía no tienes el repositorio en tu computadora, puedes descargarlo con Git:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/06-ruta-de-estudio-kubernetes-5-horas-sem
```

Esta carpeta contiene los siguientes archivos:

| Archivo | Para qué sirve |
|---|---|
| [README.md](README.md) | Guía paso a paso del laboratorio. |
| [calendario-semanal.md](calendario-semanal.md) | Plantilla editable para organizar los 300 minutos semanales. |
| [libreta-estudio.md](libreta-estudio.md) | Plantilla para registrar comandos, resultados, errores y pendientes. |

Puedes editar las plantillas con cualquier editor de texto o utilizar una libreta física.

## 2. Requisitos

Utilizaremos el entorno preparado en el episodio anterior.

- Docker Desktop en funcionamiento, o Docker Engine local en Linux.
- Minikube instalado con el perfil predeterminado `minikube` configurado para utilizar Docker.
- `kubectl` instalado y disponible desde la terminal.
- Una terminal en Windows, macOS o Linux.
- Recursos locales suficientes para ejecutar el laboratorio.

Para la primera descarga de imágenes o componentes puede ser necesaria una conexión a Internet.

Si instalaste Kind en el episodio anterior, puedes conservarlo. La demostración de este episodio utiliza Minikube y sus comandos de administración son específicos de esa herramienta.

Consulta la documentación oficial para conocer los requisitos y procedimientos de instalación vigentes:

- [Minikube — Getting Started](https://minikube.sigs.k8s.io/docs/start/)
- [Minikube — Docker driver](https://minikube.sigs.k8s.io/docs/drivers/docker/)
- [Docker Desktop](https://docs.docker.com/desktop/)
- [Instalación de kubectl](https://kubernetes.io/docs/tasks/tools/)
- [Kind — Quick Start](https://kind.sigs.k8s.io/docs/user/quick-start/)

## 3. Organiza tus cinco horas semanales

Cinco horas equivalen a **300 minutos**.

Abre [calendario-semanal.md](calendario-semanal.md) y reserva los horarios en los que practicarás.

| Día | Primera actividad | Segunda actividad | Total | Acumulado |
|---|---|---|---:|---:|
| Lunes | 40 min de estudio | 20 min para ordenar ideas | 60 min | 60 min |
| Miércoles | 10 min para preparar el entorno | 50 min de práctica | 60 min | 120 min |
| Viernes | 30 min para revisar dificultades | 30 min de práctica sin guía | 60 min | 180 min |
| Sábado | 90 min de ejercicio completo | 30 min para revisar resultados | 120 min | 300 min |
| **Total** | | | **300 min** | **5 horas** |

### Lunes — Comprender

Escribe la pregunta que guiará esta semana:

> ¿Cómo puedo comprobar que mi laboratorio local de Kubernetes funciona?

Identifica la función de cada herramienta antes de comenzar.

| Herramienta | Función en el laboratorio |
|---|---|
| Docker | Proporciona el entorno local donde se ejecuta el nodo. |
| Minikube | Administra el clúster local. |
| kubectl | Permite consultar la API de Kubernetes. |

### Miércoles — Practicar

Prepara Docker y ejecuta los pasos de la sección 5. Lee cada resultado antes de continuar.

### Viernes — Corregir

Revisa los errores y dudas que registraste. Después intenta completar el ejercicio sin copiar los comandos de esta guía.

### Sábado — Demostrar

Repite el ciclo completo desde el principio. Explica en voz alta qué comprueba cada comando y registra las evidencias.

### Si pierdes una sesión

Si el miércoles tienes una reunión, puedes redistribuir sus 60 minutos.

| Día | Minutos |
|---|---:|
| Lunes | 60 |
| Jueves | 30 |
| Viernes | 60 |
| Sábado | 120 |
| Domingo | 30 |
| **Total** | **300** |

Si únicamente dispones de 240 minutos, reduce el objetivo de esa semana y registra lo que retomarás en la siguiente.

## 4. Estrategia para evitar gastos en la nube

Esta práctica utiliza exclusivamente el laboratorio de tu computadora.

- No necesitas contratar servidores remotos.
- No necesitas abrir una cuenta con un proveedor cloud.
- No necesitas activar créditos promocionales.
- No se aprovisionan recursos de infraestructura en la nube.

El laboratorio utiliza procesador, memoria, almacenamiento y electricidad de tu equipo.

**Gasto previsto en infraestructura cloud para este ejercicio: 0 USD**, siempre que utilices el entorno local indicado.

### Antes de utilizar cualquier Free Tier

Una modalidad gratuita puede estar sujeta a condiciones específicas. Revisa siempre en la documentación oficial del proveedor:

- [ ] Servicios incluidos.
- [ ] Límites de consumo.
- [ ] Duración del beneficio.
- [ ] Condiciones de facturación al superar los límites.
- [ ] Necesidad de activar una cuenta de pago.
- [ ] Funcionamiento de las alertas de presupuesto.

Una alerta de presupuesto puede avisarte de un aumento del gasto. Por sí sola, no garantiza que el consumo se detenga.

Referencias oficiales para consultar las condiciones vigentes cuando las necesites:

- [AWS Free Tier](https://aws.amazon.com/free/)
- [Google Cloud Free Program](https://cloud.google.com/free/docs/free-cloud-features)
- [Azure Free Account](https://azure.microsoft.com/free/)

Para completar este episodio puedes continuar directamente con el laboratorio local.

## 5. Laboratorio práctico

**Duración propuesta:** 10 minutos de preparación y 50 minutos de práctica durante la sesión del miércoles.

Ejecuta los comandos individualmente y observa la salida de cada uno. Los ejemplos de terminal son orientativos y pueden variar según tu sistema y las versiones instaladas.

### Paso 1. Preparar Docker

Abre Docker Desktop y espera hasta que el motor esté funcionando. Si utilizas Docker Engine en Linux, comprueba que el servicio local esté activo.

Abre una terminal y prepara tu [libreta de estudio](libreta-estudio.md).

La demostración utiliza el perfil predeterminado `minikube` del episodio anterior y el contexto local del mismo nombre.

### Paso 2. Consultar el estado del laboratorio

Ejecuta:

```bash
minikube status
```

Ejemplo de un laboratorio activo:

```text
minikube
type: Control Plane
host: Running
kubelet: Running
apiserver: Running
kubeconfig: Configured
```

Interpreta los valores principales:

| Campo | Resultado esperado | Significado |
|---|---|---|
| `host` | `Running` | El entorno que aloja el nodo está activo. |
| `kubelet` | `Running` | El agente del nodo está funcionando. |
| `apiserver` | `Running` | El servidor de la API está activo. |
| `kubeconfig` | `Configured` | La configuración de acceso está preparada. |

Si el laboratorio está detenido, puedes encontrar una salida similar a esta:

```text
minikube
type: Control Plane
host: Stopped
```

- Si los tres componentes aparecen como `Running`, continúa con el paso 4.
- Si el perfil está detenido, continúa con el paso 3.
- Si el perfil no existe, revisa la preparación del entorno del episodio anterior antes de continuar.

### Paso 3. Iniciar el clúster si está detenido

Ejecuta:

```bash
minikube start
```

Espera a que finalice el arranque. La salida y el tiempo necesario pueden variar.

Vuelve a consultar el estado:

```bash
minikube status
```

Resultado esperado:

```text
minikube
type: Control Plane
host: Running
kubelet: Running
apiserver: Running
kubeconfig: Configured
```

Antes de avanzar, comprueba que `host`, `kubelet` y `apiserver` estén activos.

Si el arranque falla, conserva el mensaje completo y revisa que Docker esté funcionando.

### Paso 4. Comprobar la comunicación con Kubernetes

Ejecuta:

```bash
kubectl cluster-info --context=minikube
```

Ejemplo de respuesta satisfactoria:

```text
Kubernetes control plane is running at https://127.0.0.1:32769
```

Pueden aparecer líneas adicionales. La dirección y el puerto de tu laboratorio pueden ser diferentes.

El parámetro `--context=minikube` indica a `kubectl` que utilice expresamente el contexto `minikube` configurado para este laboratorio. Así evitamos depender del contexto seleccionado anteriormente en la terminal.

**¿Qué acabas de comprobar?**

1. Minikube informó que los componentes locales están activos.
2. `kubectl` utilizó la configuración del contexto indicado.
3. La API de Kubernetes respondió a las consultas HTTPS.
4. La terminal mostró la dirección del plano de control.

Una respuesta satisfactoria confirma que puedes comunicarte con la API del clúster. Guarda la línea correspondiente en tu libreta.

### Paso 5. Detener el laboratorio y liberar recursos

Al finalizar la práctica, ejecuta:

```bash
minikube stop
```

Espera a que termine la operación y comprueba el resultado:

```bash
minikube status
```

Busca el siguiente estado:

```text
minikube
type: Control Plane
host: Stopped
```

El comando `minikube stop` detiene el clúster y conserva su estado para retomarlo posteriormente. Puede permanecer almacenamiento ocupado por el laboratorio.

Cuando el clúster está detenido, `minikube status` puede devolver un código de salida distinto de cero. Para esta comprobación, verifica que aparezca `host: Stopped`.

Si todavía aparece `Running`, revisa la salida de `minikube stop` y deja la comprobación de apagado pendiente hasta resolverla.

**Limpieza completada:** el host está detenido y el perfil se conserva para la próxima sesión. Este ejercicio no requiere eliminar el clúster ni borrar recursos de Kubernetes.

## 6. Resolución de problemas

### Aparece `connection refused`

Ejemplo de error abreviado:

```text
connection refused
```

La conexión con el destino indicado fue rechazada. Una posible causa es que el clúster local esté detenido.

1. Comprueba que Docker esté funcionando.
2. Consulta el estado del laboratorio.

```bash
minikube status
```

3. Si aparece `host: Stopped`, inicia el clúster.

```bash
minikube start
```

4. Espera a que finalice y verifica los componentes.

```bash
minikube status
```

5. Cuando estén activos, repite la consulta.

```bash
kubectl cluster-info --context=minikube
```

6. Si Kubernetes responde correctamente, registra la recuperación y completa la limpieza del paso 5.

Si el error persiste, guarda el mensaje completo, el comando que lo produjo y el estado observado. Si el laboratorio quedó activo, intenta detenerlo al finalizar la sesión.

### Otros problemas frecuentes

| Situación | Qué revisar |
|---|---|
| `minikube start` falla | Comprueba que Docker esté funcionando y conserva el error exacto. |
| El perfil `minikube` no existe | Revisa la configuración del laboratorio del episodio anterior. |
| `kubectl` no encuentra el contexto `minikube` | Comprueba que estás utilizando el entorno y la configuración preparados para este perfil. |
| `apiserver` todavía no está activo | Espera a que termine el arranque y vuelve a consultar el estado. |
| El puerto es diferente al del ejemplo | Es normal que la dirección o el puerto varíen. Comprueba que la consulta termine correctamente. |
| El host continúa en `Running` después de detenerlo | Revisa el mensaje de `minikube stop` y vuelve a comprobar el estado. |

No reinstales las herramientas antes de identificar en qué paso aparece el problema.

## 7. Registrar lo aprendido

Abre [libreta-estudio.md](libreta-estudio.md) y completa una entrada por sesión.

Ejemplo de una práctica satisfactoria:

| Campo | Registro de ejemplo |
|---|---|
| Objetivo | Comprobar el laboratorio local. |
| Acción | `kubectl cluster-info --context=minikube` |
| Resultado | La API respondió y mostró la dirección HTTPS del plano de control. |
| Pendiente | Repetir el ejercicio sin consultar la guía. |
| Apagado | Confirmado mediante `host: Stopped`. |

Si aparece un error, registra el mensaje completo en tu libreta privada. Antes de compartirlo públicamente, elimina cualquier credencial, token o dato sensible que pudiera contener.

## 8. Reto semanal

El sábado, intenta realizar el ejercicio sin consultar los pasos anteriores.

1. Prepara Docker.
2. Consulta el estado inicial del laboratorio.
3. Inicia el clúster si está detenido.
4. Comprueba el estado de sus componentes.
5. Consulta Kubernetes utilizando expresamente el contexto local.
6. Explica el significado de la respuesta.
7. Detén el laboratorio.
8. Verifica el apagado y registra los resultados.

### Criterios de éxito

Marca cada elemento únicamente después de comprobarlo.

- [ ] Reservé los 300 minutos de estudio semanal.
- [ ] Puedo explicar la función de Docker, Minikube y kubectl.
- [ ] Inicié el laboratorio local desde un estado detenido.
- [ ] Comprobé `host: Running`.
- [ ] Comprobé `kubelet: Running`.
- [ ] Comprobé `apiserver: Running`.
- [ ] Ejecuté `kubectl cluster-info --context=minikube` correctamente.
- [ ] Identifiqué la dirección del plano de control y expliqué qué demuestra la respuesta.
- [ ] Detuve el laboratorio y confirmé `host: Stopped`.
- [ ] Registré los resultados y los pendientes.
- [ ] Repetí el ciclo completo sin copiar las instrucciones.
- [ ] Realicé la práctica sin crear infraestructura cloud.

**Práctica superada:** puedes completar el ciclo por tu cuenta, explicar las comprobaciones y demostrar mediante tu registro que el laboratorio quedó detenido.

## 9. Preguntas de reflexión

1. ¿Qué días reservarías para completar tus cinco horas semanales?
2. ¿Cómo comprobarías que estás practicando en tu clúster local?
3. ¿Qué harías si una práctica consume toda la sesión sin funcionar?

Puedes compartir tus respuestas en los comentarios del episodio.

## Documentación oficial

- [minikube status](https://minikube.sigs.k8s.io/docs/commands/status/)
- [minikube start](https://minikube.sigs.k8s.io/docs/commands/start/)
- [minikube stop](https://minikube.sigs.k8s.io/docs/commands/stop/)
- [kubectl cluster-info](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_cluster-info/)
- [Configuración de acceso a clústeres mediante kubeconfig](https://kubernetes.io/docs/concepts/configuration/organize-cluster-access-kubeconfig/)

## Siguiente episodio

**Episodio 7 — Checkpoint de inicio: comprueba tu laboratorio y recorre la nueva ruta completa.**

Ten preparada tu computadora, tu calendario y tu libreta de estudio.
