# Episodio 1: Bienvenida y Hoja de Ruta - Domina Kubernetes desde Cero Absoluto

¡Bienvenido/a al repositorio oficial del curso **Kubernetes desde Cero** con **ManolitoAprende**!

Este primer episodio sienta las bases del aprendizaje por capas. Aquí encontrarás la hoja de ruta completa del curso y un script para verificar que tu equipo cuenta con las herramientas necesarias para los laboratorios prácticos.

---

## 🚀 Objetivos del Episodio

1. Entender la arquitectura pedagógica por capas del curso.
2. Conocer la hoja de ruta de los Módulos 1 al 4.
3. Comprobar el estado de tu entorno de desarrollo local (Docker, kubectl, Kind/Minikube).
4. Desplegar un Pod de prueba rápida (*smoke test*) para validar el acceso al cluster.

---

## 🗺️ Hoja de Ruta del Curso

- **Módulo 1: Puerta de Entrada a Kubernetes (Sin Jerga)**
  - Introducción al dolor de la gestión manual de contenedores.
  - Mapa mental del ecosistema Cloud Native.
  - Visión general de certificaciones (CKAD / CKA).
  - Configuración del entorno local 100% gratuito.
- **Módulo 2: Objetos Primarios y Gestión Imperativa**
  - Pods, anatomía de archivos YAML y `kubectl`.
  - Troubleshooting básico (`CrashLoopBackOff`, `ImagePullBackOff`).
- **Módulo 3: Arquitectura Interna del Cluster**
  - Control Plane vs. Worker Nodes (API Server, etcd, Scheduler, Kubelet, Kube-Proxy).
- **Módulo 4: Redes, Servicios y Conectividad Externa**
  - ClusterIP, NodePort, LoadBalancer e Ingress Controllers.

---

## 🛠️ Verificación de Prerrequisitos

Antes de avanzar a los siguientes episodios, ejecuta el script de comprobación incluido en esta carpeta:

```bash
chmod +x scripts/check-prerequisites.sh
./scripts/check-prerequisites.sh
```

---

## 🧪 Smoke Test: Tu Primer Despliegue de Prueba

Si ya dispones de un cluster local activo (`minikube`, `kind`, o `Docker Desktop Kubernetes`), puedes verificar la conectividad aplicando el manifiesto de prueba:

```bash
# 1. Crear el Pod de prueba
kubectl apply -f k8s/00-hello-world-pod.yaml

# 2. Verificar que el Pod está en estado Running
kubectl get pods

# 3. Ver detalles del Pod
kubectl describe pod pod-bienvenida

# 4. Eliminar el recurso de prueba
kubectl delete -f k8s/00-hello-world-pod.yaml
```
