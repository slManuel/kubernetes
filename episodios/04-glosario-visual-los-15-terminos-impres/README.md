# Episodio 4 · Glosario Visual: Los 15 Términos Imprescindibles de Kubernetes

**Curso:** Kubernetes · **Módulo 1:** Puerta de Entrada — De Cero a Tu Primer Clúster sin Miedo
**Repositorio:** https://github.com/slManuel/kubernetes
**Carpeta:** `episodios/04-glosario-visual-los-15-terminos-impres`

> **Pregunta del arranque:** ¿Qué pasa si borras un Pod gestionado por un Deployment?
> **Respuesta en 3 segundos:** el Deployment (a través de su ReplicaSet) crea uno idéntico inmediatamente.
> En este laboratorio lo vas a comprobar con tus propios ojos en la terminal.

---

## 🎯 Objetivos

Al terminar este laboratorio podrás:

1. Nombrar y explicar los **15 términos imprescindibles** de Kubernetes con la analogía del puerto marítimo.
2. **Visualizar cada uno en la terminal** con `kubectl` (no solo en teoría).
3. **Leer cualquier manifiesto YAML** identificando la función exacta de cada componente.
4. Demostrar la **auto-reparación** (self-healing) y el **escalado** de un Deployment.

---

## 🧭 El puerto marítimo: mapa de analogías (los 15 términos)

| # | Término | Analogía del puerto | Qué hace realmente |
|---|---------|--------------------|--------------------|
| 1 | **Node** | El **muelle de carga** | Servidor físico o máquina virtual que forma parte del clúster y ejecuta cargas de trabajo. |
| 2 | **Kubelet** | La **grúa del muelle** | Agente que corre en cada nodo: arranca y monitorea los contenedores que le pide el Control Plane. Sin Kubelet, el muelle queda inoperativo. |
| 3 | **Container Runtime** (containerd) | El **motor mecánico de la grúa** | Abre y ejecuta las imágenes de contenedor. |
| 4 | **Pod** | La **caja estandarizada amarrada al piso del muelle** | Unidad mínima desplegable: envuelve uno o varios contenedores acoplados que comparten red y almacenamiento. |
| 5 | **ReplicaSet** | El **inventario obligatorio de cajas** | Garantiza que un número exacto de Pods idénticos esté siempre activo. |
| 6 | **Deployment** | El **jefe de operaciones del muelle** | Gestiona ReplicaSets: actualiza versiones sin caídas y escala (de 3 a 20 Pods en Black Friday). |
| 7 | **Service** | La **ventanilla única de atención** | IP fija y estable que balancea el tráfico entre los Pods sanos. |
| 8 | **Endpoints** | La **lista viva de cajas disponibles** | Lista en tiempo real de las IPs de los Pods activos detrás de un Service. |
| 9 | **Ingress** | La **puerta de entrada principal del puerto** | Reglas de acceso HTTP/HTTPS por dominio y ruta. |
| 10 | **Ingress Controller** | El **guardia real que abre la puerta** | Servidor web (NGINX) que ejecuta esas reglas. Sin él, el Ingress es solo un documento sin efecto. |
| 11 | **ConfigMap** | El **manifiesto de carga en texto plano** | Configuración no sensible (variables de entorno, ficheros). |
| 12 | **Secret** | La **caja fuerte del puerto** | Datos sensibles (passwords, tokens) en base64 / cifrados. |
| 13 | **PersistentVolume (PV)** | La **taquilla física del puerto** | Disco real montado en el clúster. |
| 14 | **PersistentVolumeClaim (PVC)** | El **contrato de alquiler de la taquilla** | Solicitud formal del Pod para reservar un tamaño de ese disco. |
| 15 | **Namespace** | El **sector del puerto** (Norte / Sur / Carga) | Divide el clúster físico en áreas virtuales aisladas: dev, staging, producción, sin colisiones de nombres. |

---

## ✅ Requisitos

- Un clúster local funcionando (del Episodio 3): **minikube** o **kind**.
- `kubectl` v1.27+ instalado y apuntando al clúster.
- Permisos para crear Namespaces, PV y PVC.

Comprueba antes de empezar:

```bash
kubectl version --short
kubectl cluster-info
kubectl get nodes
```

Habilita el **Ingress Controller** (Término #10):

```bash
# minikube
minikube addons enable ingress

# kind (si tu clúster se creó con extraPortMappings 80/443)
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml

# Verifica que el controller está vivo
kubectl get pods -n ingress-nginx
kubectl get ingressclass
```

---

## 🚀 Paso a paso

### Paso 0 · Catálogo de términos desde la propia terminal

```bash
# Los 15 términos existen como "recursos" de la API. Míralos:
kubectl api-resources | head -40

# La documentación oficial vive dentro de kubectl:
kubectl explain pod
kubectl explain deployment.spec.replicas
kubectl explain service.spec.type
```

### Paso 1 · Node, Kubelet y Container Runtime (términos 1, 2 y 3)

```bash
# El muelle (Node) y, en la misma salida, la versión del Kubelet y el Runtime
kubectl get nodes -o wide

# Detalle del nodo: capacidad, condiciones y Container Runtime Version
kubectl describe node $(kubectl get nodes -o jsonpath='{.items[0].metadata.name}