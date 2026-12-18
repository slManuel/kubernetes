# Episodio 04: Glosario Visual de Kubernetes: De la Vida Real al Código

Bienvenido al laboratorio del **Episodio 4** de la serie **Kubernetes: De la Vida Real al Código** en [slManuel/kubernetes](https://github.com/slManuel/kubernetes).

En este laboratorio traduciremos los 15 conceptos clave de la arquitectura de Kubernetes (explicados con la analogía del barco carguero y la ciudad) a comandos imperativos `kubectl` y manifiestos declarativos YAML funcionales.

---

## 🗺️ Mapa Mental del Glosario (15 Términos)

| # | Término K8s | Analogía Real | Función en Kubernetes |
|---|---|---|---|
| 1 | **Cluster** | La Ciudad / El Barco Carguero | Conjunto de todas las máquinas físicas o virtuales unificadas. |
| 2 | **Node (Worker)** | El Edificio / Cubierta de Trabajo | Servidor individual donde se ejecutan las aplicaciones. |
| 3 | **Control Plane** | La Alcaldía / Puente de Mando | Cerebro del cluster que toma decisiones de orquestación. |
| 4 | **Kubelet** | El Conserje del Edificio | Agente en cada Worker Node que asegura que los Pods estén corriendo. |
| 5 | **Kube-Proxy** | Conmutador Telefónico | Redirige el tráfico de red interno entre nodos y Pods. |
| 6 | **Container** | Habitación Prefabricada | Proceso aislado empaquetado con sus dependencias. |
| 7 | **Pod** | El Departamento | Unidad mínima desplegable en K8s; envuelve uno o más contenedores con IP compartida. |
| 8 | **ReplicaSet** | La Fotocopiadora | Mantiene un número exacto y constante de Pods idénticos. |
| 9 | **Deployment** | Administrador de Reformas | Modela cambios declarativos, actualizaciones graduales y rollback de versiones. |
| 10 | **Service** | Dirección Postal Única | Punto de acceso de red estable e IP fija para un conjunto de Pods. |
| 11 | **Namespace** | Distritos de la Ciudad | Aislamiento lógico dentro del mismo cluster físico. |
| 12 | **ConfigMap / Secret** | Manuales y Caja Fuerte | Inyección de configuración y credenciales desacopladas de la imagen. |
| 13 | **Volume** | Trastero / Almacén | Almacenamiento persistente o temporal compartido por el Pod. |
| 14 | **Label / Selector** | Etiquetas y Filtros de Búsqueda | Pares clave-valor para organizar y agrupar recursos. |
| 15 | **kubectl** | Teléfono Directo a la Alcaldía | CLI para comunicarse con el API Server del Control Plane. |

---

## 📋 Requisitos Previos

- Un cluster de Kubernetes local activo (`minikube`, `kind`, `k3d` o Docker Desktop).  
- Herramienta `kubectl` instalada y configurada.  
- Terminal Linux / macOS / WSL2.

Verifica tu cluster antes de empezar:
```bash
kubectl cluster-info
kubectl get nodes
```

---

## 🚀 Paso a Paso: De la Analogía al Código Real

### Paso 1: Explorar los Agentes del Nodo (Kubelet y Control Plane)
Ejecuta los siguientes comandos para observar los componentes del **Control Plane** (Alcaldía) y los **Nodes** (Edificios):

```bash
# Ver el estado del conserje (Kubelet) y los nodos
kubectl get nodes -o wide

# Inspeccionar los pods del sistema central (Control Plane)
kubectl get pods -n kube-system
```

### Paso 2: Crear un Pod Imperativo y Declarativo

1. **Modo Imperativo** (Creación rápida desde la línea de comandos):
```bash
kubectl run nginx-imperativo --image=nginx:alpine --port=80
```

2. **Modo Declarativo** (Usando el archivo `k8s/pod.yaml`):
```bash
kubectl apply -f k8s/pod.yaml
```

Verifica que ambos Pods (departamentos) tengan su propia dirección IP interna:
```bash
kubectl get pods -o wide
```

### Paso 3: Desplegar un Deployment y observar la Fotocopiadora (ReplicaSet)

Aplica el manifiesto del **Deployment** (`k8s/deployment.yaml`), el cual administrará un **ReplicaSet** con 3 réplicas:

```bash
kubectl apply -f k8s/deployment.yaml
```

Verifica la jerarquía **Deployment -> ReplicaSet -> Pods**:
```bash
# Ver el Deployment (Administrador)
kubectl get deployments

# Ver el ReplicaSet generado (La fotocopiadora)
kubectl get replicasets

# Ver los Pods creados por el ReplicaSet
kubectl get pods -l app=nginx-visual
```

### Paso 4: Demostración de Auto-Curación (Self-Healing)

Elimina intencionalmente uno de los Pods creados por el Deployment para ver a Kubelet y ReplicaSet actuar como en la analogía:

```bash
# Seleccionar un pod del deployment y borrarlo
POD_NAME=$(kubectl get pods -l app=nginx-visual -o jsonpath='{.items[0].metadata.name}')
kubectl delete pod $POD_NAME

# Observa de inmediato cómo se crea uno nuevo automáticamente
kubectl get pods -l app=nginx-visual
```

### Paso 5: Exponer con un Service (Dirección Postal Única)

Aplica el manifiesto de **Service** (`k8s/service.yaml`) para asignar una IP y puerto estables:

```bash
kubectl apply -f k8s/service.yaml
kubectl get svc nginx-service
```

Prueba la conectividad interna mediante `kubectl port-forward`:
```bash
kubectl port-forward service/nginx-service 8080:80 &
curl http://localhost:8080
# Detener el port-forward al terminar
kill %1
```

---

## 🧪 Verificación Automatizada

Puedes ejecutar el script de comprobación incluido para validar que todos los conceptos del glosario están operando correctamente:

```bash
chmod +x scripts/verify-glossary.sh
./scripts/verify-glossary.sh
```

---

## 🧹 Limpieza de Recursos

Para eliminar todos los recursos creados durante esta práctica:

```bash
kubectl delete -f k8s/service.yaml
kubectl delete -f k8s/deployment.yaml
kubectl delete -f k8s/pod.yaml
kubectl delete pod nginx-imperativo
```
