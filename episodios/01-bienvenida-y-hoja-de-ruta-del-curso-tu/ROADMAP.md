# 🗺️ Hoja de Ruta: Ruta de Aprendizaje de Cero a CKA

Esta hoja de ruta está diseñada de forma incremental. Cada módulo construye sobre el anterior y se alinea con los dominios oficiales del examen **Certified Kubernetes Administrator (CKA)** de The Linux Foundation y CNCF.

---

## 📌 Módulo 1: Puerta de Entrada — De Cero a Tu Primer Clúster sin Miedo
- **Ep. 01:** Bienvenida, analogía del puerto marítimo y hoja de ruta.
- **Ep. 02:** El dolor original: Limitaciones del escalado manual de contenedores.
- **Ep. 03:** Instalación y configuración de Minikube + kubectl en Linux, macOS y WSL2.
- **Ep. 04:** Tu primer clúster en marcha: Comandos `kubectl cluster-info` y `kubectl get nodes`.

## 📦 Módulo 2: Objetos Fundamentales y Gestión Imperativa
- **Ep. 05:** Pods: La unidad mínima de despliegue en Kubernetes.
- **Ep. 06:** Comandos imperativos de `kubectl` (`run`, `exec`, `logs`, `delete`).
- **Ep. 07:** Namespaces: Aislamiento lógico y gestión de entornos (dev, staging, prod).
- **Ep. 08:** Labels y Selectors: Etiquetado estratégico de recursos.

## 📝 Módulo 3: Configuración Declarativa con YAML y Despliegues
- **Ep. 09:** Anatomía de un manifiesto YAML (`apiVersion`, `kind`, `metadata`, `spec`).
- **Ep. 10:** Deployments: Auto-healing, réplicas y actualizaciones sin caída (Rolling Updates).
- **Ep. 11:** Services (ClusterIP, NodePort, LoadBalancer): Exposición de tráfico.
- **Ep. 12:** ConfigMaps y Secrets: Inyección de variables y datos sensibles.

## 🏛️ Módulo 4: Arquitectura Interna del Control Plane & Networking
- **Ep. 13:** El cerebro de K8s: API Server, etcd, Scheduler y Controller Manager.
- **Ep. 14:** Componentes del Worker Node: kubelet, kube-proxy y container runtime (containerd).
- **Ep. 15:** Redes en Kubernetes (CNI) e Ingress Controllers (Nginx Ingress).

## 💾 Módulo 5: Almacenamiento, Persistencia y Mantenimiento
- **Ep. 16:** PersistentVolumes (PV) y PersistentVolumeClaims (PVC).
- **Ep. 17:** StorageClasses y aprovisionamiento dinámico de volumen.
- **Ep. 18:** Backup y restauración del almacén clave-valor `etcd` (Tema crítico CKA).

## 🎓 Módulo 6: Seguridad, Troubleshooting y Laboratorios de Examen CKA
- **Ep. 19:** RBAC (Role-Based Access Control): Users, ServiceAccounts, Roles y RoleBindings.
- **Ep. 20:** TroubleShooting de Cluster: Diagnóstico de nodos y componentes de Control Plane.
- **Ep. 21:** TroubleShooting de Aplicaciones: `CrashLoopBackOff`, `ImagePullBackOff` y `Pending`.
- **Ep. 22:** Simulacro Práctico CKA Parte 1.
- **Ep. 23:** Simulacro Práctico CKA Parte 2.
- **Ep. 24:** Cierre del curso, consejos para el día del examen y siguientes pasos.