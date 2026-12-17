# Episodio 7 · Ruta de Estudio y Promesa del Curso: Calendario hasta el Examen CKA

> Curso **Kubernetes** · Módulo 1: Puerta de Entrada — De Cero a Tu Primer Clúster sin Miedo
> Repositorio: <https://github.com/slManuel/kubernetes>
> Carpeta: `episodios/07-ruta-de-estudio-y-promesa-del-curso-ca`

---

## 🎯 Objetivos del episodio

Al terminar este episodio serás capaz de:

1. Planificar tu estudio con **bloques fijos de 1 hora/día, de lunes a viernes = 5 horas/semana**, durante **8 semanas**.
2. Conocer el desglose por fases (Semanas 1–4 cimientos, Semanas 5–8 arquitectura avanzada y simulacros).
3. Entender la **promesa del curso**: ninguna teoría sin laboratorio, ningún acrónimo sin definir.
4. Completar tu **primer reto de calentamiento**: verificar que tu entorno local (Minikube + kubectl) está operativo.
5. Diagnosticar el error más común: `The connection to the server localhost:8080 was refused`.

---

## ✅ Requisitos previos

Vienes del Episodio 6, así que deberías tener ya:

| Requisito | Comprobación |
|---|---|
| **Minikube** instalado | `minikube version` |
| **kubectl** instalado | `kubectl version --client` |
| Un motor de contenedores (Docker / Podman) | `docker info` o `podman info` |
| Git (para clonar el repo) | `git --version` |

> **Glosario exprés (promesa del curso: nada de jerga sin explicar)**
> - **CKA** = *Certified Kubernetes Administrator*. Examen **práctico** (terminal real, con tiempo) de la CNCF.
> - **CNCF** = *Cloud Native Computing Foundation*. Fundación que gobierna Kubernetes.
> - **kubectl** = cliente de línea de comandos que habla con el **API Server** del clúster.
> - **Minikube** = herramienta que levanta un clúster de Kubernetes de **un solo nodo** en tu máquina.
> - **Nodo (Node)** = máquina (física o virtual) que ejecuta cargas de trabajo del clúster.
> - **Pod** = la unidad mínima desplegable en Kubernetes (uno o varios contenedores que comparten red y almacenamiento).

---

## 📥 Paso 0 · Clonar el repositorio oficial

Tal y como se dice en la Escena 11: todo el código, manifiestos YAML y scripts están en GitHub. No copies texto desde el vídeo.

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/07-ruta-de-estudio-y-promesa-del-curso-ca
ls -la
```

Salida esperada (aproximada):

```text
README.md
calendario-cka-8-semanas.md
checklist-promesa-del-curso.md
scripts/
```

---

## 🗓️ Paso 1 · Fija tus bloques de estudio (5 h/semana × 8 semanas)

Abre el calendario completo y cópialo a tu agenda:

```bash
cat calendario-cka-8-semanas.md
```

Resumen ejecutivo:

| Semana | Foco | Horas |
|:--:|---|:--:|
| 1 | Arquitectura básica + trabajo **imperativo** con Pods | 5 h |
| 2 | Arquitectura básica + trabajo **imperativo** con Pods | 5 h |
| 3 | Enfoque **declarativo** con archivos YAML | 5 h |
| 4 | **Namespaces** y organización del clúster | 5 h |
| 5 | **Control Plane** y **etcd** | 5 h |
| 6 | Red y **Services** | 5 h |
| 7 | **Seguridad** (RBAC, ServiceAccounts, contextos de seguridad) | 5 h |
| 8 | **Simulacros de examen cronometrados** | 5 h |
| | **TOTAL** | **40 h** |

**Regla de oro (Escena 2 y 3):** 1 hora al día de lunes a viernes. No 10 horas el sábado.
La terminal del CKA exige **memoria muscular**: igual que un instrumento o el gimnasio, se entrena con *frecuencia*, no con *maratones*.

---

## 🤝 Paso 2 · La promesa inquebrantable del curso

```bash
cat checklist-promesa-del-curso.md
```

1. **Nunca** verás un concepto teórico sin su laboratorio práctico en terminal.
2. **Cada** acrónimo o término técnico en inglés se define en el instante en que aparece por primera vez.
3. Nada se da por sentado.

---

## 🔥 Paso 3 · Primer reto de calentamiento (Escenas 8 y 9)

### 3.1 Comprobar el estado del entorno local

```bash
minikube status
```

Salida esperada (todo operativo):

```text
minikube
type: Control Plane
host: Running
kubelet: Running
apiserver: Running
kubeconfig: Configured
```

### 3.2 Inspeccionar los nodos con kubectl

```bash
kubectl get nodes
```

Este comando consulta al **API Server** y lista todos los nodos registrados en el clúster.

Salida esperada:

```text
NAME       STATUS   ROLES           AGE   VERSION
minikube   Ready    control-plane   10m   v1.30.0
```

> ✅ **Criterio de éxito del reto:** el nodo `minikube` aparece con `STATUS = Ready`, es decir, listo para recibir cargas de trabajo.

### 3.3 Hazlo en un solo comando

```bash
chmod +x scripts/reto-calentamiento.sh
./scripts/reto-calentamiento.sh
```

Salida esperada al final del script:

```text
[OK] Reto de calentamiento superado: nodo 'minikube' en estado Ready.
```

---

## 🛠️ Error típico: el clúster detenido (Escena 10)

Si ejecutas `kubectl get nodes` y recibes:

```text
The connection to the server localhost:8080 was refused - did you specify the right host or port?
```

Significa que **Minikube no se está ejecutando**: `kubectl` no encuentra ningún API Server al que hablar y cae al puerto por defecto `localhost:8080`.

**Solución inmediata:**

```bash
minikube start
```

Y vuelve a verificar:

```bash
minikube status
kubectl get nodes
```

### Otros diagnósticos rápidos

```bash
# ¿A qué clúster está apuntando kubectl?
kubectl config current-context

# Lista de contextos disponibles
kubectl config get-contexts

# Forzar el contexto de minikube
kubectl config use-context minikube

# ¿El motor de contenedores está vivo?
docker info | head -n 5
```

---

## 🧪 Verificación final del episodio

Marca estas casillas antes de pasar al Episodio 8:

- [ ] He clonado el repositorio oficial del curso.
- [ ] He bloqueado 5 franjas de 1 hora (L–V) en mi calendario para las próximas 8 semanas.
- [ ] `minikube status` muestra `host`, `kubelet` y `apiserver` en `Running`.
- [ ] `kubectl get nodes` muestra `minikube   Ready   control-plane`.
- [ ] Sé qué hacer si veo `connection to the server localhost:8080 was refused`.

---

## 🧹 Limpieza opcional

Si vas a apagar el equipo y quieres liberar recursos (sin borrar el clúster):

```bash
minikube stop
```

Para eliminar el clúster por completo (lo recrearemos cuando quieras):

```bash
minikube delete
```

---

## ➡️ Siguiente episodio

**Episodio 8** — seguimos en el Módulo 1 con la Semana 1 del plan: arquitectura básica y trabajo imperativo con Pods.
