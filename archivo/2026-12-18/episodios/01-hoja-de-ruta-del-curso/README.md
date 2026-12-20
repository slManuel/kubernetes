# Episodio 1: Bienvenida y Hoja de Ruta del Curso de Kubernetes 2026

¡Bienvenido al curso **Kubernetes: De Cero a Producción sin Miedo** por **ManolitoAprende**!

En este primer episodio sentamos las bases teóricas y conceptuales de la plataforma de orquestación de contenedores más relevante de la industria. A lo largo de este curso avanzarás desde los conceptos fundamentales hasta el despliegue y gestión de entornos productivos alineados a las certificaciones oficiales **CKA (Certified Kubernetes Administrator)** y **CKAD (Certified Kubernetes Application Developer)**.

---

## 🎯 Objetivos del Episodio

1. Comprender la necesidad de un orquestador como Kubernetes frente al despliegue manual o local con Docker.
2. Visualizar la **Hoja de Ruta** completa dividida en 4 grandes módulos.
3. Entender la arquitectura conceptual de Kubernetes: **Control Plane** (Plano de Control) y **Worker Nodes** (Nodos de Trabajo).
4. Verificar que tu entorno local cuenta con las herramientas necesarias para los siguientes laboratorios prácticos.

---

## 🗺️ Hoja de Ruta del Curso

```
+---------------------------------------------------------------------------------+
|                                 HOJA DE RUTA                                    |
+------------------------------------+--------------------------------------------+
| Módulo 1: Puerta de Entrada        | Módulo 2: Objetos Primarios y CLI          |
| - ¿Por qué K8s?                    | - Qué es un Pod                            |
| - Control Plane vs Worker Nodes    | - Comandos imperativos con `kubectl`      |
| - Instalación de entorno local     | - Solución de fallos e imágenes (Debugging)|
+------------------------------------+--------------------------------------------+
| Módulo 3: Arquitectura Interna     | Módulo 4: Redes y Exposición de Servicios  |
| - API Server, etcd, Scheduler      | - IPs Efímeras y DNS interno               |
| - Kubelet y Container Runtime      | - ClusterIP, NodePort e Ingress Controller |
+------------------------------------+--------------------------------------------+
```

---

## 🏗️ Arquitectura General de Kubernetes

Kubernetes divide sus responsabilidades en dos capas principales:

### 1. Control Plane (Plano de Control)
Es el "cerebro" del cluster. Toma decisiones globales, programa pods y responde a eventos del cluster.
* **kube-apiserver:** Punto de entrada para todas las peticiones REST / `kubectl`.
* **etcd:** Base de datos clave-valor distribuida que guarda el estado del cluster.
* **kube-scheduler:** Decidir en qué nodo debe ejecutarse cada Pod.
* **kube-controller-manager:** Ejecuta controladores que regulan el estado deseado frente al real.

### 2. Worker Nodes (Nodos de Trabajo)
Son las máquinas (físicas o virtuales) donde se ejecutan tus aplicaciones dentro de contenedores.
* **kubelet:** Agente en cada nodo que asegura que los contenedores estén corriendo en un Pod.
* **kube-proxy:** Mantiene las reglas de red en los nodos para permitir la comunicación entre Pods o externa.
* **Container Runtime (ej. containerd, CRI-O):** El motor que ejecuta físicamente los contenedores.

---

## 🛠️ Verificación de Requisitos previos

Ejecuta el script incluido en este laboratorio para validar si tienes instaladas las herramientas recomendadas para los siguientes episodios:

```bash
chmod +x scripts/check-prerequisites.sh
./scripts/check-prerequisites.sh