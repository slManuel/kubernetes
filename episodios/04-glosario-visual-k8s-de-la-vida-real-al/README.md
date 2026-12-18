# Episodio 4: Glosario Visual K8s: De la Vida Real al Código

¡Bienvenido al laboratorio del **Episodio 4**! En este episodio transformamos la jerga técnica de Kubernetes en conceptos claros usando analogías de la vida real (un complejo residencial) y manifests YAML totalmente ejecutables.

---

## 📋 Tabla de los 15 Términos Clave

| # | Término K8s | Analogía Real | Descripción Corta | Comando / Objeto |
|---|-------------|----------------|-------------------|------------------|
| 1 | **Cluster** | Complejo Residencial | Conjunto total de nodos y recursos. | `kubectl cluster-info` |
| 2 | **Node** | Edificio | Máquina física o VM que aporta CPU/RAM. | `kubectl get nodes` |
| 3 | **Pod** | Departamento | Unidad mínima ejecutable (1 o más contenedores). | `kind: Pod` |
| 4 | **Contenedor** | Inquilino / Mueble | Proceso aislado (ej. Nginx, Node.js). | Spec `containers:` |
| 5 | **Control Plane**| Oficina de Administración | Cerebro central que gestiona el cluster. | Componentes máster |
| 6 | **API Server** | Recepción Principal | Puerta de entrada HTTP/gRPC a la que todos consultan. | `kube-apiserver` |
| 7 | **etcd** | Libro Contable | Base de datos clave-valor con el estado del cluster. | Estado del cluster |
| 8 | **Scheduler** | Conserje de Asignación | Asigna Pods a Nodos según recursos libres. | `kube-scheduler` |
| 9 | **Kubelet** | Encargado de Edificio | Agente en el nodo que garantiza ejecución de Pods. | Agente de Node |
| 10| **Kube-Proxy** | Conserje de Red | Enruta el tráfico de red interno y balancea cargas. | Agente de Red |
| 11| **ReplicaSet**| Plantilla de Construcción | Garantiza un número exacto de pods idénticos activos. | `kind: ReplicaSet` |
| 12| **Deployment**| Gestor de Reformas | Administra actualizaciones progresivas sin caídas. | `kind: Deployment` |
| 13| **Service** | Teléfono Fijo Directo | IP estable y balanceador para acceder a los Pods. | `kind: Service` |
| 14| **Ingress** | Portón Principal / Recepción | Enrutador HTTP/S por dominio o ruta URL. | `kind: Ingress` |
| 15| **ConfigMap / Secret / Volume** | Muebles / Caja Fuerte / Depósito | Configuración externa, secretos y almacenamiento. | `ConfigMap`, `Secret`, `Volume` |

---

## 🛠️ Requisitos Previos

1. Tener instalado `kubectl`.
2. Tener un cluster local activo (`minikube`, `kind` o `k3d`).

---

## 🚀 Paso a Paso de Laboratorio

### Paso 1: Explorar Cluster, Nodos y Control Plane
Ejecuta los comandos para inspeccionar la estructura del complejo:
```bash
# Verificar el Control Plane y componentes
kubectl cluster-info

# Listar los Nodos (Edificios)
kubectl get nodes -o wide
```

### Paso 2: Desplegar un Pod individual (El Departamento)
```bash
kubectl apply -f k8s/01-pod.yaml

# Verificar la IP local asignada al Pod
kubectl get pod web-pod -o wide
```

### Paso 3: Desplegar un Deployment (Gestor de Reformas) y ReplicaSet
```bash
kubectl apply -f k8s/02-deployment.yaml

# Ver el Deployment, ReplicaSet y los 3 Pods creados automáticamente
kubectl get deployments
kubectl get replicasets
kubectl get pods -l app=web
```

### Paso 4: Exponer los Pods mediante un Service (Teléfono Fijo)
```bash
kubectl apply -f k8s/03-service.yaml

# Obtener la ClusterIP estable
kubectl get service web-service
```

### Paso 5: Manejo de Datos: ConfigMap, Secret y Volume
```bash
kubectl apply -f k8s/04-config-secret-vol.yaml

# Inspeccionar los logs del Pod para verificar la lectura de variables y archivos montados
kubectl logs pod-config-demo
```

### Paso 6: Configurar Enrutamiento Avanzado con Ingress
```bash
kubectl apply -f k8s/05-ingress.yaml

# Verificar las reglas de Ingress creadas
kubectl get ingress web-ingress
```

---

## 🧹 Limpieza del Laboratorio

```bash
kubectl delete -f k8s/05-ingress.yaml
kubectl delete -f k8s/04-config-secret-vol.yaml
kubectl delete -f k8s/03-service.yaml
kubectl delete -f k8s/02-deployment.yaml
kubectl delete -f k8s/01-pod.yaml
```