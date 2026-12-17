# Episodio 03 · Mapa Mental del Curso y Anatomía del Examen CKA

> **Curso:** Kubernetes · **Módulo 1:** Puerta de Entrada — De Cero a Tu Primer Clúster sin Miedo
> **Episodio:** 03/24

---

## 🎯 Objetivos del episodio

Al terminar este laboratorio serás capaz de:

1. Dibujar de memoria el mapa del clúster: **Control Plane** (torre de control) y **Worker Nodes** (grúas y muelles).
2. Nombrar los componentes de cada zona: `kube-apiserver`, `etcd`, `kube-scheduler`, `kube-controller-manager` / `kubelet`, `kube-proxy`, *container runtime*.
3. Recitar la **anatomía oficial del examen CKA**: 120 minutos, 17–20 preguntas de laboratorio, ~395 USD, aprobado con 66%.
4. **Evitar el error #1 del examen**: resolver la pregunta correcta en el clúster equivocado, usando `kubectl config current-context`.

---

## 📦 Requisitos

| Herramienta | Versión mínima | Comprobación |
|---|---|---|
| `kubectl` | 1.28+ | `kubectl version --client` |
| `kind` (opcional, para el lab multi-clúster) | 0.20+ | `kind version` |
| Docker / Podman (solo si usas `kind`) | — | `docker info` |

> ℹ️ Si todavía no tienes clúster, el episodio 04 lo monta paso a paso. Aquí puedes hacer **solo la parte teórica + el bloque de contextos** con cualquier clúster existente (`kind`, `minikube`, `k3s`, nube...).

---

## 🗺️ Parte 1 · El mapa general del clúster

```
┌──────────────────────────────────────────────────────────────┐
│                        CONTROL PLANE                         │
│                  (la torre de control del puerto)            │
│                                                              │
│   kube-apiserver   ·   etcd                                  │
│   kube-scheduler   ·   kube-controller-manager               │
└──────────────────────────────┬───────────────────────────────┘
                               │  (toda orden entra por la API)
        ┌──────────────────────┴──────────────────────┐
        ▼                                             ▼
┌────────────────────────┐                 ┌────────────────────────┐
│   WORKER NODE 1        │                 │   WORKER NODE 2        │
│  kubelet               │                 │  kubelet               │
│  kube-proxy            │                 │  kube-proxy            │
│  container runtime     │                 │  container runtime     │
│  ─────────────────     │                 │  ─────────────────     │
│  Pod: api-pagos        │                 │  Pod: frontend-web     │
└────────────────────────┘                 └────────────────────────┘
```

**Regla de oro:** los Worker Nodes **nunca ejecutan comandos por su cuenta**; obedecen al `kube-apiserver`.
Si modificas un Pod directamente en el nodo sin pasar por el Control Plane, creas una **inconsistencia grave** de estado.

Detalle ampliado de cada componente: 👉 [`docs/mapa-mental.md`](docs/mapa-mental.md)

---

## 📜 Parte 2 · Anatomía literal del examen CKA

| Dato oficial | Valor |
|---|---|
| Nombre | **Certified Kubernetes Administrator** |
| Código oficial | **CKA** |
| Administra | The Linux Foundation / CNCF |
| Formato | **100% práctico**, terminal real (no hay opción múltiple) |
| Preguntas | **17 – 20** escenarios de laboratorio |
| Duración | **120 minutos** |
| Coste aproximado | **~$395 USD** |
| Nota de aprobado | **66%** |
| Recursos permitidos | Solo la **documentación oficial de Kubernetes** (sin buscadores externos) |
| Entorno | **Múltiples clústeres**, se cambia con un comando de contexto |

Ficha completa y checklist de preparación: 👉 [`docs/cka-cheatsheet.md`](docs/cka-cheatsheet.md)

---

## 🧪 Parte 3 · Laboratorio: evitar el error #1 del CKA

> El fallo más común: responder bien… en el clúster equivocado.
> **Antes de tocar un solo YAML, verifica tu contexto.**

### 3.1 Saber dónde estoy (el comando del episodio)

```bash
kubectl config current-context
```

Salida esperada (ejemplo):

```
kind-cka-lab-a
```

### 3.2 Ver todos los clústeres disponibles

```bash
kubectl config get-contexts
```

Salida esperada (la columna `CURRENT` marca con `*` dónde estás):

```
CURRENT   NAME             CLUSTER          AUTHINFO              NAMESPACE
*         kind-cka-lab-a   kind-cka-lab-a   kind-cka-lab-a
          kind-cka-lab-b   kind-cka-lab-b   kind-cka-lab-b
```

### 3.3 Cambiar de contexto (lo que te darán escrito en el examen)

```bash
kubectl config use-context kind-cka-lab-b
kubectl config current-context
```

Salida esperada:

```
Switched to context "kind-cka-lab-b".
kind-cka-lab-b
```

### 3.4 Confirmar el mapa: Control Plane vs Worker Nodes

```bash
kubectl get nodes -o wide
```

Salida esperada (fíjate en la columna `ROLES`):

```
NAME                        STATUS   ROLES           AGE   VERSION
cka-lab-b-control-plane     Ready    control-plane   2m    v1.29.2
cka-lab-b-worker            Ready    <none>          2m    v1.29.2
cka-lab-b-worker2           Ready    <none>          2m    v1.29.2
```

### 3.5 Ver los componentes del Control Plane con tus propios ojos

```bash
kubectl get pods -n kube-system -o wide
```

Deberías reconocer: `kube-apiserver-*`, `etcd-*`, `kube-scheduler-*`, `kube-controller-manager-*` (todos en el nodo `control-plane`) y un `kube-proxy-*` **por cada nodo**.

Filtro rápido solo para los 4 componentes de la torre de control:

```bash
kubectl get pods -n kube-system \
  -l tier=control-plane \
  -o custom-columns='POD:.metadata.name,NODO:.spec.nodeName,ESTADO:.status.phase'
```

### 3.6 Script de seguridad (úsalo como reflejo antes de cada tarea)

```bash
chmod +x scripts/check-context.sh
./scripts/check-context.sh                  # solo informa
./scripts/check-context.sh kind-cka-lab-b   # informa y valida que es el contexto esperado
```

Salida esperada cuando el contexto coincide:

```
==> Contexto actual : kind-cka-lab-b
==> Namespace       : default
==> Nodos del clúster:
    cka-lab-b-control-plane   control-plane
    cka-lab-b-worker          <none>
    cka-lab-b-worker2         <none>
==> OK: estás en el contexto esperado 'kind-cka-lab-b'.
```

Y cuando **no** coincide (sale con código 1, tu red de seguridad):

```
==> ALERTA: estás en 'kind-cka-lab-a' y se esperaba 'kind-cka-lab-b'.
    Corrige con: kubectl config use-context kind-cka-lab-b
```

---

## 🧰 Parte 4 (opcional) · Monta dos clústeres para practicar el cambio de contexto

Simula el entorno multi-clúster del examen con `kind`:

```bash
kind create cluster --config kind/cka-lab-a.yaml
kind create cluster --config kind/cka-lab-b.yaml

kubectl config get-contexts
```

Practica el reflejo:

```bash
kubectl config use-context kind-cka-lab-a && ./scripts/check-context.sh kind-cka-lab-a
kubectl config use-context kind-cka-lab-b && ./scripts/check-context.sh kind-cka-lab-b
```

Limpieza:

```bash
kind delete cluster --name cka-lab-a
kind delete cluster --name cka-lab-b
```

---

## ✅ Verificación final del episodio

Márcate estos puntos antes de pasar al episodio 04:

- [ ] Sé explicar qué hace el Control Plane y qué hacen los Worker Nodes.
- [ ] Sé nombrar los 4 componentes del Control Plane y los 3 del Worker Node.
- [ ] `kubectl config current-context` me devuelve el nombre de mi clúster.
- [ ] `kubectl config get-contexts` me lista todos mis clústeres y marca el actual con `*`.
- [ ] `kubectl get nodes` me muestra la columna `ROLES` con `control-plane` y `<none>`.
- [ ] Tengo memorizados los números del CKA: **120 min · 17–20 preguntas · ~$395 · 66%**.

---

## 🧭 Dónde estás en la hoja de ruta

```
[ETAPA 1] Fundamentos y primer clúster   <-- ESTÁS AQUÍ (Ep 01-06)
[ETAPA 2] Workloads: Pods, Deployments, Services
[ETAPA 3] Configuración, almacenamiento y seguridad
[ETAPA 4] Troubleshooting, mantenimiento y simulacro CKA
```

**Siguiente episodio:** montar tu primer clúster local y perder el miedo a la terminal.\