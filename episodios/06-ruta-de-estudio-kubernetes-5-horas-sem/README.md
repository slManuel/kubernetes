# Kubernetes desde cero #6 | Cómo estudiar 5 horas por semana sin gastar en la nube

**ManolitoAprende · Módulo 1 · Episodio 6**

Aprende a organizar una rutina semanal de estudio y a utilizar tu laboratorio local de Kubernetes sin contratar infraestructura en la nube.

 > **Actualización para quienes vienen del video original.** Si ves el perfil predeterminado minikube, conserva el laboratorio del episodio 5 y sigue la tabla. No hace falta crear otro perfil.

## Objetivo

Organiza cinco horas de estudio, comprueba tu laboratorio local y registra una evidencia sin aprovisionar infraestructura de nube.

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

### Antes de empezar · elige una sola ruta

Sigue con el entorno del [episodio 5](../05-montaje-de-entorno-local-kubernetes-pa/README.md). No necesitas instalar las dos herramientas.

| Herramienta | Perfil o clúster | Contexto de kubectl | Consulta local |
|---|---|---|---|
| Minikube | `laboratorio` | `laboratorio` | `minikube status -p laboratorio` |
| kind | `laboratorio` | `kind-laboratorio` | `kind get clusters` |

Ejecuta `kubectl config get-contexts` y `kubectl config current-context`. Si el destino no es el laboratorio que reconoces, detente. No ejecutes prácticas contra producción. Comprueba la configuración antes de seleccionar el contexto de tu ruta con `kubectl config use-context laboratorio` o `kubectl config use-context kind-laboratorio`. A partir de aquí los comandos de kubectl son comunes.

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

Primero comprueba que `docker version` devuelve las secciones Client y Server. Si el motor está detenido, arráncalo. Sigue solo la consulta local de tu columna.

- **Minikube.** Si el perfil está detenido, usa `minikube start -p laboratorio --driver=docker` y confirma el estado con `minikube status -p laboratorio`.
- **kind.** Verifica que `kind get clusters` incluye `laboratorio`. Si no existe, revisa la creación del episodio 5. No lo elimines para detenerlo.

```bash
kubectl version --client
kubectl config current-context
kubectl cluster-info
kubectl get nodes
```

Comprueba la versión del cliente, el contexto elegido, la respuesta de la API y el estado `Ready` de todos los nodos esperados. El nombre de un nodo puede ser distinto del nombre de contexto. Por ejemplo, en kind puede aparecer `laboratorio-control-plane`. No compartas credenciales ni direcciones privadas.

## 6. Si falla la consulta

| Síntoma | Siguiente comprobación |
|---|---|
| No aparece Server | Revisa el motor de Docker y sus permisos. |
| No existe el contexto | Verifica el perfil o clúster del E5 y tu kubeconfig. |
| La API no responde | Comprueba que el destino es el correcto y que el laboratorio está en marcha. |
| El nodo aparece NotReady | Revisa `kubectl describe node NOMBRE` y los eventos del nodo. |

## 7. Diario de estudio

Registra fecha, herramienta, contexto, comando, salida esperada, resultado y siguiente paso. Ejemplo: «Miércoles · kind · kind-laboratorio · kubectl get nodes · un nodo Ready · repetir el viernes».

## 8. Reto

Repite las cuatro comprobaciones en otra sesión. Explica qué prueba cada una. Puedes pausar Minikube con `minikube stop -p laboratorio` y recuperar ese mismo perfil antes de seguir. En kind conserva el clúster. El objetivo es volver al mismo entorno.

## 9. Preguntas de reflexión

1. ¿Cómo repartirás tus cinco horas entre estudiar, practicar, corregir y demostrar?
2. ¿Por qué la versión del cliente no demuestra conectividad?
3. ¿Qué dato guardarás para evitar seleccionar otro laboratorio?

## Documentación oficial

- [minikube status](https://minikube.sigs.k8s.io/docs/commands/status/)
- [minikube start](https://minikube.sigs.k8s.io/docs/commands/start/)
- [minikube stop](https://minikube.sigs.k8s.io/docs/commands/stop/)
- [kubectl cluster-info](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_cluster-info/)
- [Configuración de acceso a clústeres mediante kubeconfig](https://kubernetes.io/docs/concepts/configuration/organize-cluster-access-kubeconfig/)

## Siguiente episodio

**Episodio 7 — Checkpoint de inicio: comprueba tu laboratorio y recorre la nueva ruta completa.**

Ten preparada tu computadora, tu calendario y tu libreta de estudio.
