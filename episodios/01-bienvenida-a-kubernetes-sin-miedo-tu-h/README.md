# Episodio 1: Bienvenida a Kubernetes Sin Miedo - Tu Hoja de Ruta Desde Cero

¡Bienvenido/a al curso **Kubernetes Sin Miedo** con **ManolitoAprende**!

En este primer episodio sentaremos las bases conceptuales, entenderemos la brecha entre los contenedores aislados y la orquestación en producción, y realizaremos la primera prueba práctica desplegando un Pod de prueba en tu entorno local.

---

## 🗺️ Hoja de Ruta del Curso

1. **Módulo 1: Puerta de Entrada a Kubernetes (Sin Jerga)**
   - Contenedores vs Pods.
   - Comandos imperativos (`kubectl run`) y manifiestos declarativos YAML.
2. **Módulo 2: Objetos Fundamentales**
   - Deployments, ReplicaSets y Self-Healing (autoreparación).
3. **Módulo 3: Arquitectura Interna del Clúster**
   - Control Plane (`kube-apiserver`, `etcd`, `kube-scheduler`) y Worker Nodes (`kubelet`, `kube-proxy`).
4. **Módulo 4: Redes, Almacenamiento y Diagnóstico**
   - Services, Ingress Controllers, PersistentVolumes y troubleshooting (`CrashLoopBackOff`, análisis de logs).

---

## 📋 Requisitos Previos

Para ejecutar la práctica de este episodio y del resto del curso necesitas:
- **kubectl** instalado en tu sistema.
- Un clúster local de Kubernetes (opciones recomendadas): [Minikube](https://minikube.sigs.k8s.io/), [Kind](https://kind.sigs.k8s.io/), [k3d](https://k3d.io/) o **Kubernetes en Docker Desktop**.
- Terminal de comandos (Linux/macOS Bash/Zsh, o Windows PowerShell/WSL2).

---

## 🚀 Práctica Paso a Paso

### Paso 1: Verificación del Entorno

Ejecuta el script de verificación automatizado para comprobar que tu clúster y `kubectl` estén correctamente configurados:

```bash
bash scripts/verificar-entorno.sh