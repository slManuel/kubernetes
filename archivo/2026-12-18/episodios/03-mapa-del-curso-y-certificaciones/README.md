# Episodio 3: Mapa Mental del Curso y Certificación Oficial CKAD/CKA

¡Bienvenido al Episodio 3! En esta lección trazamos el mapa mental completo del curso y analizamos la estructura técnica de las certificaciones oficiales **CKAD** (*Certified Kubernetes Application Developer*) y **CKA** (*Certified Kubernetes Administrator*) otorgadas por la **CNCF** (*Cloud Native Computing Foundation*) y la **Linux Foundation**.

---

## 📌 Cuadro Comparativo de Certificaciones

| Parámetro | CKAD (Application Developer) | CKA (Administrator) |
| :--- | :--- | :--- |
| **Código Oficial** | `CKAD` | `CKA` |
| **Perfil Objetivo** | Desarrolladores / Cloud Engineers | DevOps / SRE / SysAdmins |
| **Enfoque Principal** | Diseño, construcción y despliegue de Apps | Instalación, etcd, redes CNI, troubleshooting |
| **Duración** | 2 Horas | 2 Horas |
| **Formato** | 15 a 20 tareas prácticas en consola Linux real | 15 a 20 tareas prácticas en consola Linux real |
| **Costo Oficial** | $395 USD (Incluye 1 retake gratuito) | $395 USD (Incluye 1 retake gratuito) |
| **Nota de Aprobación** | **66%** | **66%** |

---

## 🗺️ Desglose de Dominios Oficiales por Certificación

### Dominios CKAD
- **Application Design and Build (20%)**: Contenedores de inicio, patrones multi-contenedor (sidecar, adapter, ambasssador).
- **Application Deployment (20%)**: Estrategias de despliegue (Canary, Blue/Green), Helm, Kustomize.
- **Application Observability and Maintenance (15%)**: Liveness/Readiness probes, logging, depuración de pods.
- **Application Environment, Configuration and Security (25%)**: ConfigMaps, Secrets, SecurityContext, ServiceAccounts.
- **Services and Networking (20%)**: Services (ClusterIP, NodePort), Ingress Rules, NetworkPolicies.

### Dominios CKA
- **Storage (10%)**: StorageClasses, PersistentVolumes (PV), PersistentVolumeClaims (PVC), volúmenes efímeros.
- **Troubleshooting (30%)**: Diagnóstico de nodos down, fallos de Control Plane, resolución de fallos de red y pods.
- **Workloads & Scheduling (15%)**: Deployments, DaemonSets, Taints/Tolerations, NodeAffinity, Resource Limits.
- **Cluster Architecture, Installation & Configuration (25%)**: Kubeadm, actualización de cluster, respaldo/restauración de etcd, RBAC.
- **Services & Networking (20%)**: CNI CoreDNS, Ingress Controllers, NetworkPolicies avanzadas.

---

## ⚡ Estrategia Clave: Velocidad con Comandos Imperativos

En un examen práctico de 2 horas sin preguntas de opción múltiple, escribir archivos YAML a mano desde cero garantiza fallar por falta de tiempo. La técnica dorada es utilizar la opción `--dry-run=client -o yaml` de `kubectl` para generar plantillas en milisegundos.

### Ejemplos Esenciales:

1. **Crear un Pod Nginx rápidamente:**
   ```bash
   kubectl run mi-pod --image=nginx:1.25-alpine --dry-run=client -o yaml > pod.yaml
   ```

2. **Crear un Deployment de 3 réplicas:**
   ```bash
   kubectl create deployment mi-app --image=redis:7-alpine --replicas=3 --dry-run=client -o yaml > deployment.yaml
   ```

3. **Exponer un Deployment mediante un Service ClusterIP:**
   ```bash
   kubectl expose deployment mi-app --name=mi-service --port=80 --target-port=6379 --dry-run=client -o yaml > service.yaml
   ```

---

## 🛠️ Práctica Incluida en este Repositorio

En esta carpeta dispones de:
1. `mapa-mental.json`: Representación estructurada en JSON con el mapa completo del curso y ponderaciones de examen.
2. `scripts/ckad_cli_practice.sh`: Script interactivo de terminal para simular preguntas tipo examen contra reloj.
3. `k8s/imperative-cheat-sheet.yaml`: Manifiestos de referencia rápida.

### Cómo ejecutar la simulación rápida:
```bash
   chmod +x scripts/ckad_cli_practice.sh
   ./scripts/ckad_cli_practice.sh
   ```
