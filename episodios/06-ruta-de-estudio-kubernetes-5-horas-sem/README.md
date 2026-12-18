# Episodio 6: Ruta de Estudio Kubernetes (5 Horas/Semana y Clúster Local a $0 USD)

Material oficial del **Módulo 1 · Episodio 6** del curso de Kubernetes en [slManuel/kubernetes](https://github.com/slManuel/kubernetes).

Carpeta del episodio: `episodios/06-ruta-de-estudio-kubernetes-5-horas-sem`

---

## 🎯 Objetivos

Diseñar un sistema sostenible para dominar Kubernetes dedicando **5 horas semanales** con **$0 USD en infraestructura en la nube**, combinando:

1. **Estrategia financiera $0**: Practicar en entorno local gratuito y reservar el presupuesto real únicamente para la certificación oficial.
2. **Motor local (Minikube)**: Levantar y verificar un clúster real de Kubernetes de un solo nodo sobre Docker.
3. **Calendario de 5 horas/semana**: Evitar el agotamiento de sesiones maratónicas de fin de semana.
4. **Ruta progresiva por módulos**: Seguir el repositorio oficial paso a paso.
5. **Escudo anti-facturas (Free Tier)**: Apagar recursos al terminar cada sesión y evitar gastos inesperados en la nube.

---

## 💰 Estrategia $0 vs. Certificación Oficial

Entrenar en la nube pagando servidores diarios equivale a rentar un avión real cada tarde en lugar de usar un simulador gratuito.

- **Laboratorio diario**: `$0 USD/hora` usando Docker + Minikube en tu equipo.
- **Certificación oficial (CKA / CKAD)**:
  - [Consulta la tarifa y las condiciones vigentes de CKA y CKAD](https://docs.linuxfoundation.org/tc-docs/certification/faq-cka-ckad-cks)
  - Incluye **1 reintento gratuito (1 Free Retake)** válido por **12 meses**
  - Vigencia de la certificación: **2 años**

---

## 💻 Requisitos del Motor Local (Minikube)

Antes de comenzar, debes tener instalado **Docker Desktop** y **`kubectl`** (del episodio anterior) funcionando correctamente.

Requisitos mínimos oficiales para un clúster Minikube de un solo nodo:

| Recurso | Mínimo requerido |
| :--- | :--- |
| **CPU** | 2 CPUs |
| **Memoria RAM libre** | 2 GB |
| **Espacio en disco** | 20 GB |
| **Driver** | Docker (Docker Desktop / Docker Engine) |

Verifica las herramientas instaladas:

```bash
docker --version
kubectl version --client
minikube version
```

---

## 🚀 Paso a Paso en Terminal

### 1. Encender tu clúster local

Inicia tu sesión de estudio creando/arrancando tu clúster de un solo nodo:

```bash
minikube start
```

### 2. Verificar el estado del clúster

Confirma que el plano de control (`control-plane`) y `kubelet` estén corriendo:

```bash
minikube status
```

Salida esperada:

```text
minikube
type: Control Plane
host: Running
kubelet: Running
apiserver: Running
kubeconfig: Configured
```

### 3. Comprobar Pods del sistema e información del clúster

Lista todos los Pods en todos los namespaces y verifica la conexión de `kubectl`:

```bash
kubectl get po -A
kubectl cluster-info
```

**Verificación esperada:**
- En `kubectl get po -A`, los Pods del sistema (en el namespace `kube-system`, como `coredns`, `etcd-minikube`, `kube-apiserver-minikube`, `kube-controller-manager-minikube`, `kube-proxy`, `kube-scheduler-minikube`, `storage-provisioner`) deben aparecer con estado `Running`.
- En `kubectl cluster-info`, debe mostrarse que `Kubernetes control plane is running at https://...`.

### 4. Terminar tu sesión: `stop` vs. `delete`

Nunca dejes el clúster consumiendo CPU y RAM cuando termines de estudiar:

- **Estacionar y apagar el motor (`minikube stop`)**: Detiene el clúster, libera CPU y RAM, pero conserva tu configuración y estado para la siguiente sesión.

```bash
minikube stop
```

- **Reciclar el vehículo (`minikube delete`)**: Elimina por completo el clúster y libera todo el espacio en disco. Úsalo cuando algún experimento rompa tu laboratorio o quieras empezar con un entorno limpio.

```bash
minikube delete
```

---

## 🛠️ Script auxiliar de verificación

En este directorio cuentas con [scripts/check-lab.sh](scripts/check-lab.sh) para automatizar el chequeo rápido de requisitos y estado del clúster:

```bash
chmod +x scripts/check-lab.sh
./scripts/check-lab.sh
```

---

## 📅 Plantilla de Calendario y Escudo Free Tier

Consulta el archivo [calendario-5h-semanales.md](calendario-5h-semanales.md) para organizar tus 5 horas de estudio semanales y aplicar las reglas del escudo anti-facturas.


## Cómo usar el calendario en los doce módulos

Abre [el calendario semanal](./calendario-5h-semanales.md). Reserva cinco horas y anota una evidencia que puedas repetir sin mirar la solución.

| Módulos | Práctica | Evidencia |
|---|---|---|
| 1 a 4 | Conectar un Pod y un Service | Explica qué ocurre si cambia la IP del Pod. |
| 5 a 8 | Desplegar con persistencia y permisos mínimos | Reemplaza el Pod y comprueba los datos y los permisos. |
| 9 a 12 | Automatizar, medir y recuperar | Documenta el coste y el tiempo de restauración del proyecto. |
