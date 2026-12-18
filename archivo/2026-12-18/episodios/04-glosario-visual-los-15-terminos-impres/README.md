# Episodio 4: Glosario Visual — Los 15 Términos Imprescindibles de Kubernetes

Bienvenido al laboratorio del **Episodio 4** del curso de Kubernetes en **ManolitoAprende**. En este episodio relacionamos los conceptos clave de Kubernetes con la **analogía canónica del puerto marítimo** y los inspeccionamos visualmente en la terminal mediante `kubectl`.

---

## 🗺️ Tabla del Glosario de 15 Términos

| # | Término | Analogía del Puerto Marítimo | Función en Kubernetes | Comando de inspección |
|---|---|---|---|---|
| **1** | **Control Plane** | Torre de control del puerto | Componentes de gestión (`kube-apiserver`, `etcd`, `scheduler`, `controller-manager`). | `kubectl get nodes -l node-role.kubernetes.io/control-plane` |
| **2** | **Node (Worker)** | Muelle de carga / Terreno | Máquina física/virtual donde corren los Pods de aplicación. | `kubectl get nodes -o wide` |
| **3** | **Kubelet** | Capataz del muelle | Agente que corre en cada nodo y reporta el estado a la API. | `systemctl status kubelet` (en el nodo) |
| **4** | **etcd** | Cuaderno de bitácora central | Base de datos clave-valor con todo el estado deseado del clúster. | `kubectl get pods -n kube-system -l component=etcd` |
| **5** | **Pod** | Grúa + Contenedor de carga | Unidad mínima desplegable; envoltorio de uno o varios contenedores. | `kubectl get pods -o wide` |
| **6** | **Container** | Caja metálica estandarizada | Aplicación empaquetada con sus dependencias (vía Docker/containerd). | `kubectl describe pod <pod-name>` |
| **7** | **ReplicaSet** | Supervisor de existencias | Garantiza que una cantidad N fija de Pods idénticos esté activa. | `kubectl get rs` |
| **8** | **Deployment** | Jefe de operaciones | Controlador declarativo para desplegar, pausar y actualizar Pods/ReplicaSets. | `kubectl get deployments` |
| **9** | **Service** | Ventanilla única de recepción | Punto de red estable (IP virtual) que balancea tráfico hacia Pods con selector. | `kubectl get svc` |
| **10** | **Ingress** | Puerta de entrada del recinto | Enrutador HTTP/HTTPS externo basado en rutas URL y nombres de dominio. | `kubectl get ingress` |
| **11** | **ConfigMap** | Manual de usuario del puerto | Guarda variables de configuración no confidenciales en texto plano. | `kubectl get configmap` |
| **12** | **Secret** | Caja fuerte de la oficina | Guarda datos sensibles (contraseñas, tokens) codificados en base64. | `kubectl get secrets` |
| **13** | **Namespace** | Zonas delimitadas del puerto | Aislamiento lógico/división de recursos dentro del mismo clúster. | `kubectl get namespaces` |
| **14** | **PersistentVolumeClaim (PVC)** | Contrato de alquiler de almacén | Solicitud de almacenamiento persistente desacoplado del ciclo de vida del Pod. | `kubectl get pvc` |
| **15** | **ServiceAccount** | Credencial/Carnet del operario | Identidad asignada a Pods para autenticarse contra la API de Kubernetes. | `kubectl get serviceaccount` |

---

## 🚀 Requisitos Previos

1. Tener un clúster de pruebas local (`minikube`, `kind` o `k3d`).
2. Herramienta `kubectl` configurada y en funcionamiento.

---

## 🛠️ Instrucciones Paso a Paso

### Paso 1: Crear el Namespace de la Aplicación
```bash
kubectl apply -f k8s/01-namespace-config-secret.yaml
```

### Paso 2: Desplegar el Deployment y el Service
```bash
kubectl apply -f k8s/02-deployment-service.yaml
```

### Paso 3: Desplegar los Recursos Restantes (Ingress, PVC, ServiceAccount y DaemonSet)
```bash
kubectl apply -f k8s/03-demas-recursos.yaml
```

### Paso 4: Inspección Interactiva en la Terminal
Ejecuta el script automatizado para visualizar los 15 recursos en acción:
```bash
chmod +x scripts/glosario-inspect.sh
./scripts/glosario-inspect.sh
```

---

## 🧪 Verificación y Limpieza

Para verificar la IP de los Pods y observar cómo el Service abstrae sus direcciones efímeras:
```bash
kubectl get pods -n puerto-app -o wide
kubectl get svc api-puerto-svc -n puerto-app
```

Para limpiar todos los recursos creados en este laboratorio:
```bash
kubectl delete namespace puerto-app
```
