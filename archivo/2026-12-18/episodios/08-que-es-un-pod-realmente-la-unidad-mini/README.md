# Episodio 8 — ¿Qué es un Pod realmente? La unidad mínima de despliegue

> Curso **Kubernetes** · Módulo 2: Capa A & B — Objetos Básicos y Trabajo Imperativo con Pods
> Repo: https://github.com/slManuel/kubernetes · Carpeta: `episodios/08-que-es-un-pod-realmente-la-unidad-mini`

---

## 🎯 Objetivos del laboratorio

Al terminar este laboratorio serás capaz de:

1. Explicar por qué **Kubernetes no despliega contenedores Docker directamente, sino Pods**.
2. Demostrar en una terminal que los contenedores de un mismo Pod **comparten la misma IP** y se hablan por **`localhost`**.
3. Demostrar que los contenedores de un mismo Pod pueden **compartir un volumen de disco** (patrón *sidecar*).
4. Reproducir y diagnosticar el error clásico de examen CKA: **colisión de puertos → `CrashLoopBackOff` → `address already in use`**.

### 🫛 La analogía del guisante

```
   ╭───────────────────────────── Pod (unidad atómica) ─────────────────────────────╮
   │                                                                                │
   │   ┌──────────────────────┐              ┌──────────────────────┐               │
   │   │  container api-pagos │              │ container sidecar-logs│              │
   │   │  (guisante 1)        │   localhost  │  (guisante 2)         │              │
   │   │                      │ ───────────► │  escucha :8080        │              │
   │   └──────────┬───────────┘              └───────────┬──────────┘              │
   │              │        volumen compartido: emptyDir  │                         │
   │              └──────────────► /var/log/app ◄─────────┘                         │
   │                                                                                │
   │   IP del Pod: 10.244.x.y   ← UNA sola IP para TODOS los contenedores            │
   ╰────────────────────────────────────────────────────────────────────────────────╯
```

La vaina es el **Pod**, cada guisante es un **contenedor**. Nacen juntos, comparten la misma cáscara
(namespaces de Linux: red + IPC) y se mueven siempre al mismo nodo.

---

## ✅ Requisitos

- Un clúster Kubernetes funcionando (`minikube`, `kind`, `k3s` o el del curso).
- `kubectl` configurado (`kubectl get nodes` debe responder `Ready`).
- Salida a Internet en los nodos para bajar la imagen `busybox:1.36`.

```bash
kubectl version --client
kubectl get nodes
```

Clona el repo y sitúate en la carpeta del episodio:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/08-que-es-un-pod-realmente-la-unidad-mini
```

---

## 🧪 Parte 1 — El Pod multi-contenedor `api-pagos` (patrón Sidecar)

`k8s/pod-api-pagos.yaml` define **un Pod con dos contenedores**:

- `api-pagos`: simula la aplicación de e-commerce y escribe logs en `/var/log/app/pagos.log`.
- `sidecar-logs`: lee ese mismo directorio y lo expone por HTTP en el puerto **8080**.

### Paso 1.1 — Crear el Pod

```bash
kubectl apply -f k8s/pod-api-pagos.yaml
```

Salida esperada:

```
pod/api-pagos created
```

### Paso 1.2 — Comprobar que hay DOS contenedores listos

```bash
kubectl get pod api-pagos
```

**Salida esperada:**

```
NAME        READY   STATUS    RESTARTS   AGE
api-pagos   2/2     Running   0          20s
```

> ✔️ **Cómo verificar que funcionó:** revisa que la columna `READY` diga **2/2**.
> Un solo objeto Pod, dos contenedores dentro. Esa es la unidad mínima.

Si aún ves `0/2 ContainerCreating`, espera unos segundos:

```bash
kubectl wait --for=condition=Ready pod/api-pagos --timeout=120s
```

### Paso 1.3 — Inspección técnica con `kubectl describe`

```bash
kubectl describe pod api-pagos
```

Fíjate en estas tres zonas de la salida:

```
IP:               10.244.0.17          <-- UNA sola IP para el Pod
IPs:
  IP:  10.244.0.17
Containers:
  api-pagos:                           <-- guisante 1
    ...
    Mounts:
      /var/log/app from logs (rw)
  sidecar-logs:                        <-- guisante 2
    Port:           8080/TCP
    Mounts:
      /var/log/app from logs (rw)
Volumes:
  logs:
    Type:       EmptyDir (a temporary directory that shares a pod's lifetime)
```

Versión corta y filtrada:

```bash
kubectl get pod api-pagos -o jsonpath='{.status.podIP}{"\n"}'
kubectl get pod api-pagos -o jsonpath='{range .spec.containers[*]}{.name}{"\n"}{end}