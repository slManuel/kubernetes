# Episodio 7 · Checkpoint de inicio de Kubernetes

**Módulo 1 · Puerta de Entrada a Kubernetes desde Cero**

En este laboratorio comprobarás que tu instalación funciona, provocarás un fallo de conexión controlado y recuperarás tu entorno local conservando sus datos.

> **Corrección del video original.** La prueba ahora sirve para las dos rutas. Omite los pasos de parada y reinicio del perfil predeterminado. Simularemos la conexión fallida con un archivo aislado. No cambies tu contexto para hacer que coincida con la grabación.

## Objetivo

Validar cliente, destino, API y nodos. Diagnosticar una conexión fallida, repetir la prueba original y guardar evidencia.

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

Docker activo, el laboratorio del E5 y kubectl. Para el verificador utiliza Bash en Linux, macOS, Git Bash o WSL con acceso al mismo kubeconfig.

### Antes de empezar · elige una sola ruta

Sigue con el entorno del [episodio 5](../05-montaje-de-entorno-local-kubernetes-pa/README.md). No necesitas instalar las dos herramientas.

| Herramienta | Perfil o clúster | Contexto de kubectl | Consulta local |
|---|---|---|---|
| Minikube | `laboratorio` | `laboratorio` | `minikube status -p laboratorio` |
| kind | `laboratorio` | `kind-laboratorio` | `kind get clusters` |

Ejecuta `kubectl config get-contexts` y `kubectl config current-context`. Si el destino no es el laboratorio que reconoces, detente. No ejecutes prácticas contra producción. Comprueba la configuración antes de seleccionar el contexto de tu ruta con `kubectl config use-context laboratorio` o `kubectl config use-context kind-laboratorio`. A partir de aquí los comandos de kubectl son comunes.

## 4. Localiza los materiales

Abre el [repositorio oficial del curso](https://github.com/slManuel/kubernetes) desde el enlace de la descripción del vídeo.

Si todavía no lo has descargado, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/07-verificar-el-laboratorio-de-kubernetes
```

Si ya tienes el repositorio, ejecuta el siguiente comando desde su raíz:

```bash
cd episodios/07-verificar-el-laboratorio-de-kubernetes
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
    └── Minikube o kind → entorno local
```

## 6–9. Establece la referencia

```bash
kubectl version --client
kubectl config current-context
kubectl cluster-info
kubectl get nodes
```

Comprueba la versión del cliente, el contexto elegido, la respuesta de la API y el estado `Ready` de todos los nodos esperados. El nombre de un nodo puede ser distinto del nombre de contexto. Por ejemplo, en kind puede aparecer `laboratorio-control-plane`. No compartas credenciales ni direcciones privadas.

## 10–12. Provoca, diagnostica y recupera

Desde la carpeta del episodio, abre [fallo-local.yaml](entorno/fallo-local.yaml). Apunta a una dirección local de prueba. El valor simulado-sin-acceso es ficticio y evita que kubectl pida un usuario. No proporciona acceso a ningún servicio. Nunca introduzcas credenciales reales. Usa un puerto local sin servicio. Si ya se usa el puerto 1, cambia únicamente el puerto de esa copia. No exportes KUBECONFIG ni sustituyas tu configuración personal.

```bash
kubectl --kubeconfig entorno/fallo-local.yaml get nodes
```

Espera un rechazo de conexión a 127.0.0.1. Esta prueba cambia el destino de una única consulta. No detiene Kubernetes. Un nodo NotReady es otro caso: allí la API sí respondió. Recupera el acceso omitiendo el archivo de prueba y repite las cuatro comprobaciones iniciales.

## 13. Verificador

Revisa [verificar.sh](entorno/verificar.sh). Ejecuta una sola variante desde la carpeta del episodio.

```bash
# Minikube
bash entorno/verificar.sh laboratorio
# kind
bash entorno/verificar.sh kind-laboratorio
```

El script admite también la llamada de la grabación sin argumentos si el contexto activo coincide con una de las dos rutas. Comprueba el nombre y el destino antes de ejecutarlo. Códigos de salida: 0 éxito, 1 cliente, 2 contexto, 3 API, 4 consulta de nodos, 5 nodos ausentes o no preparados.

## 14. Diez preguntas de control

| Pregunta | Cómo comprobar tu respuesta |
|---|---|
| ¿Dónde escribes las instrucciones? | En una terminal, desde la carpeta del episodio. |
| ¿Qué es un comando? | Una instrucción para un programa, por ejemplo `kubectl get nodes`. |
| ¿Qué función cumplen los archivos? | README explica, el YAML aísla la prueba y el script verifica. |
| ¿La versión local demuestra conexión? | No, funciona sin API. |
| ¿Cuál es tu destino? | Contrasta current-context con la tabla de la ruta. |
| ¿Cómo sabes si responde la API? | cluster-info debe completarse sin errores. |
| ¿Qué compruebas en los nodos? | Número esperado y estado Ready. |
| ¿Una conexión rechazada equivale a NotReady? | No, en el segundo caso recibiste una respuesta. |
| ¿Cómo recuperas el destino original? | Omite --kubeconfig de prueba y vuelve a comprobar el contexto. |
| ¿Qué evidencia entregas? | Las cuatro comprobaciones y la salida correcta del verificador. |

## 15–17. Evidencia y cierre

Guarda una captura anonimizada. Comprueba que puedes explicar la causa del fallo y que el script termina con código 0. No se crearon recursos remotos. Conserva el laboratorio para el episodio 8.

## Referencias oficiales

- [Referencia de kubectl](https://kubernetes.io/docs/reference/kubectl/)
- [Organización del acceso mediante kubeconfig](https://kubernetes.io/docs/concepts/configuration/organize-cluster-access-kubeconfig/)
- [Nodos y condiciones de disponibilidad](https://kubernetes.io/docs/concepts/architecture/nodes/)
- [Comandos de Minikube](https://minikube.sigs.k8s.io/docs/commands/)

---

**Módulo 1 completado.** En el episodio 8 comenzarás a construir y ejecutar tu primera imagen de contenedor.
