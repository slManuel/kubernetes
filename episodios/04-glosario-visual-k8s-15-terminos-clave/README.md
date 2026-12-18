# Episodio 4: Glosario Visual K8s — 15 Términos Clave de la Vida Real al Código

Material práctico del **Episodio 4** del curso **Kubernetes** ([slManuel/kubernetes](https://github.com/slManuel/kubernetes)) — *Módulo 1: Puerta de Entrada a Kubernetes (Sin Jerga)*.

## Objetivos

- Traducir los **15 términos esenciales** de Kubernetes de analogías cotidianas a manifiestos YAML reales y comandos `kubectl`.
- Observar en un clúster real cómo conviven **Control Plane** (`kube-apiserver`, `etcd`, `kube-scheduler`), **Worker Nodes** (`kubelet`, `kube-proxy`) y tus cargas de trabajo (**Contenedor**, **Pod**, **ReplicaSet**, **Deployment**, **Service**, **Namespace**).
- Practicar el flujo declarativo con `kubectl` y archivos YAML.

## Requisitos

- `kubectl` instalado y configurado (`kubectl version --client`).
- Un clúster local de Kubernetes en ejecución (por ejemplo: **minikube**, **kind**, **k3d** o **Docker Desktop** con Kubernetes activado).

Verifica que tu clúster responde antes de empezar:

```bash
kubectl cluster-info
kubectl get nodes
```

## Estructura de archivos

- `manifests/01-namespace.yaml`: Crea el `Namespace` aislado `glosario-k8s`.
- `manifests/02-pod.yaml`: Crea un `Pod` individual con un contenedor `nginx:1.27-alpine`.
- `manifests/03-deployment.yaml`: Crea un `Deployment` que gestiona un `ReplicaSet` con 3 réplicas de `nginx`.
- `manifests/04-service.yaml`: Crea un `Service` (`ClusterIP`) que da un punto de acceso estable a los Pods del `Deployment`.

## Mapa de los 15 términos: de la vida real al código

| # | Término | Analogía cotidiana | Dónde verlo en código / comando |
|---|---------|--------------------|--------------------------------|
| 1 | **Contenedor** | Electrodoméstico sellado de fábrica listo para enchufar | Sección `spec.containers` (`nginx:1.27-alpine`) en `manifests/02-pod.yaml` |
| 2 | **Pod** | El apartamento donde vive uno o más contenedores | `manifests/02-pod.yaml` / `kubectl get pods -n glosario-k8s` |
| 3 | **ReplicaSet** | El supervisor que garantiza N apartamentos iguales | Creado por el Deployment / `kubectl get rs -n glosario-k8s` |
| 4 | **Deployment** | El gerente de obra que actualiza y mantiene réplicas | `manifests/03-deployment.yaml` / `kubectl get deploy -n glosario-k8s` |
| 5 | **Service** | La recepción con dirección fija que reparte visitas | `manifests/04-service.yaml` / `kubectl get svc -n glosario-k8s` |
| 6 | **Namespace** | El piso o distrito lógico que separa recursos | `manifests/01-namespace.yaml` / `kubectl get ns` |
| 7 | **Node** | Cada edificio físico o virtual donde corren los Pods | `kubectl get nodes -o wide` |
| 8 | **Cluster** | La ciudad o flota completa formada por todos los Nodes | `kubectl cluster-info` |
| 9 | **Kubelet** | El conserje de cada edificio que vigila sus Pods | `kubectl describe node` (estado y capacidad del agente) |
| 10 | **kube-proxy** | El sistema eléctrico/de red que conecta los Services en cada Node | `kubectl get pods -n kube-system` / `kubectl get endpoints -n glosario-k8s` |
| 11 | **Control Plane** | El cerebro o puente de mando que dirige toda la flota | `kubectl get pods -n kube-system` |
| 12 | **kube-apiserver** | La ventanilla única que recibe todas las peticiones | `kubectl get --raw='/readyz?verbose'` |
| 13 | **etcd** | La memoria oficial donde se guarda el estado del clúster | Pod `etcd-*` en `kubectl get pods -n kube-system` |
| 14 | **kube-scheduler** | El asignador que decide en qué edificio (Node) vive cada Pod | Evento `Scheduled` en `kubectl describe pod -n glosario-k8s` |
| 15 | **kubectl + YAML** | Tu control remoto y el plano escrito del estado deseado | `kubectl apply -f manifests/` |

## Laboratorio paso a paso

### 1. Inspeccionar el Cluster, los Nodes y el Control Plane

Antes de desplegar nada, observa la infraestructura base:

```bash
kubectl cluster-info
kubectl get nodes -o wide
kubectl get pods -n kube-system
```

> **Nota:** En clústeres gestionados (EKS, GKE, AKS), los componentes del Control Plane (`kube-apiserver`, `etcd`, `kube-scheduler`) los administra el proveedor y pueden no aparecer como Pods en `kube-system`. En clústeres locales como `minikube` o `kind`, sí los verás listados en `kube-system`.

### 2. Crear el Namespace (`glosario-k8s`)

```bash
kubectl apply -f manifests/01-namespace.yaml
kubectl get namespaces
```

**Verificación esperada:** Deberías ver `glosario-k8s` en estado `Active`.

### 3. Desplegar un Pod individual (Contenedor dentro de Pod)

```bash
kubectl apply -f manifests/02-pod.yaml
kubectl get pods -n glosario-k8s -o wide
```

**Verificación esperada:** El Pod `nginx-pod-aislado` pasa a estado `Running` (`1/1` en `READY`), con una IP asignada y un `NODE` asignado por `kube-scheduler`.

Para ver cómo `kube-scheduler` y `kubelet` pusieron en marcha el Pod:

```bash
kubectl describe pod nginx-pod-aislado -n glosario-k8s
```

### 4. Desplegar un Deployment y observar su ReplicaSet

Un Pod suelto no se recrea si lo borras. Ahora crea el `Deployment` con 3 réplicas:

```bash
kubectl apply -f manifests/03-deployment.yaml
kubectl get deployments -n glosario-k8s
kubectl get replicasets -n glosario-k8s
kubectl get pods -n glosario-k8s -l app=web-nginx
```

**Verificación esperada:**
- `deployment.apps/web-nginx` muestra `3/3` en `READY`.
- `replicaset.apps/web-nginx-...` muestra `DESIRED: 3`, `CURRENT: 3`, `READY: 3`.
- Existen 3 Pods `web-nginx-...` en estado `Running`.

Prueba la autorrecuperación borrando uno de los Pods del Deployment:

```bash
# Copia el nombre exacto de uno de los Pods web-nginx-...
kubectl delete pod <NOMBRE_DEL_POD> -n glosario-k8s
kubectl get pods -n glosario-k8s -l app=web-nginx
```

Verás que Kubernetes crea inmediatamente un reemplazo para mantener las 3 réplicas.

### 5. Exponer los Pods con un Service

```bash
kubectl apply -f manifests/04-service.yaml
kubectl get services -n glosario-k8s
kubectl get endpoints -n glosario-k8s
```

**Verificación esperada:**
- El Service `web-nginx-svc` tiene una IP interna estable (`CLUSTER-IP`) y puerto `80/TCP`.
- `kubectl get endpoints -n glosario-k8s` lista las 3 direcciones IP de los Pods `web-nginx`.

Para comprobar la respuesta real de `nginx` desde tu máquina usando el Service:

```bash
kubectl port-forward svc/web-nginx-svc -n glosario-k8s 8080:80
```

En otra terminal (o abriendo `http://localhost:8080` en tu navegador):

```bash
curl -I http://localhost:8080
```

Deberías recibir `HTTP/1.1 200 OK` servido por `nginx`.

## Limpieza

Elimina todo lo creado en este laboratorio borrando el Namespace (esto elimina también el Pod, Deployment, ReplicaSet y Service dentro de él):

```bash
kubectl delete -f manifests/01-namespace.yaml
```
