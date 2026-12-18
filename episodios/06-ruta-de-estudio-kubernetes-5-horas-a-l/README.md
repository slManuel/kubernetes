# Episodio 06: Ruta de Estudio Kubernetes: 5 Horas a la Semana y $0 en Nube

Bienvenido al laboratorio del Episodio 06 de **ManolitoAprende** en el repositorio [`slManuel/kubernetes`](https://github.com/slManuel/kubernetes).

En este episodio establecemos una metodología sostenible para aprender Kubernetes en **5 horas semanales (1 hora diaria de Lunes a Viernes)** sin gastar un solo dólar en la nube, optimizando los recursos de tu equipo local mediante **Minikube Profiles** y **Kind (Kubernetes in Docker)**.

---

## 📅 Calendario y Ruta de Estudio (5 Horas / Semana)

| Día | Bloque 1 (20 min) | Bloque 2 (30 min) | Bloque 3 (10 min) |
|---|---|---|---|
| **Lunes** | Conceptos de arquitectura (Control Plane vs Workers) | Crear y verificar clúster local (`minikube` / `kind`) | Documentar nodos y estados en repositorio |
| **Martes** | Declarativo vs Imperativo (`kubectl`) | Desplegar workloads y probar Pods con YAMLs | Subir YAMLs modificados a GitHub |
| **Miércoles** | Redes y Servicios (`ClusterIP`, `NodePort`) | Exponer aplicaciones y realizar port-forward | Tomar notas de comandos de depuración |
| **Jueves** | Persistencia y Configuración (`ConfigMap`, `Secret`) | Montar volúmenes y variables de entorno | Limpiar objetos no utilizados |
| **Viernes** | Alta disponibilidad y Multi-nodo con Kind | Probar balanceo y fallos simulados de nodos | Detener/destruir clústeres para liberar RAM |

---

## 🚀 Laboratorio 1: Perfiles de Minikube (Aislamiento Ligero)

Los perfiles de Minikube te permiten tener distintos clústeres independientes (ej. `dev` y `test`) consumiendo solo la memoria necesaria cuando los utilizas.

### Paso 1: Crear clúster con perfil `dev`
```bash
minikube start -p dev --memory=2048 --cpus=2
```

### Paso 2: Listar perfiles activos y verificar uso de recursos
```bash
minikube profile list
```

### Paso 3: Cambiar entre contextos o detener para liberar memoria
```bash
# Cambiar al contexto dev
kubectl config use-context dev

# Apagar el cluster dev al finalizar tu hora de estudio diaria
minikube stop -p dev
```

---

## 🌐 Laboratorio 2: Clúster Multi-nodo con Kind (Alta Disponibilidad en Docker)

Kind ejecuta nodos de Kubernetes como contenedores Docker. Permite simular clústeres multi-nodo (1 Control Plane + 2 Workers) consumiendo menos de 2 GB de RAM total.

### Paso 1: Crear el clúster multi-nodo
```bash
kind create cluster --config kind-config.yaml --name estudio-k8s
```

### Paso 2: Verificar la arquitectura de 3 nodos
```bash
kubectl get nodes -o wide
```

### Paso 3: Desplegar una aplicación de prueba distribuida
```bash
kubectl apply -f k8s/sample-app.yaml
```

### Paso 4: Verificar la distribución de Pods en los worker nodes
```bash
kubectl get pods -o wide
```
*Observa como Kubernetes distribuye las réplicas entre `estudio-k8s-worker` y `estudio-k8s-worker2`.*

### Paso 5: Limpieza del entorno Kind al terminar el estudio
```bash
kind delete cluster --name estudio-k8s
```

---

## 🛠️ Laboratorio 3: Script de Automatización de Entorno Local

Usa el script provisto en la carpeta `scripts/` para gestionar la rutina de estudio rápidamente:

```bash
# Hacer ejecutable el script
chmod +x scripts/manage-lab.sh

# Iniciar sesión diaria de estudio con Kind
./scripts/manage-lab.sh start-kind

# Verificar estado de recursos locales
./scripts/manage-lab.sh status

# Limpiar todo al finalizar
./scripts/manage-lab.sh stop-all
```

---

## 💡 Reglas de Oro Free Tier & Seguridad en Nube
1. **$0 en Nube Primero:** Aprende todos los conceptos fundamentales (Pods, Deployments, Services, ConfigMaps, RBAC) localmente antes de crear recursos en AWS (EKS), GCP (GKE) o Azure (AKS).
2. **Billing Alerts:** Si vas a probar servicios gestionados de nube pública en fases avanzadas, configura una alerta de presupuesto de **$1 USD** el mismo día que crees la cuenta.
3. **Cero Retención Nocturna:** Nunca dejes un cluster Managed EKS/GKE encendido durante la noche. Desmantela inmediatamente con Terraform o `eksctl delete cluster` al terminar la sesión.