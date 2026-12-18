# Kubernetes

Repositorio oficial con laboratorios, ejemplos de código, manifiestos y recursos del curso.

## Temario y recursos por episodio

### Módulo 1: Puerta de Entrada a Kubernetes (Sin Jerga)

- **Episodio 1:** Bienvenida y Hoja de Ruta del Curso — [📂 Recursos del episodio](./episodios/01-bienvenida-a-kubernetes-sin-miedo-tu-h)
- **Episodio 2:** ¿Qué problema real resuelve Kubernetes? (El dolor antes de la solución) — [📂 Recursos del episodio](./episodios/02-que-problema-real-resuelve-kubernetes)
- **Episodio 3:** Mapa Mental del Curso y Certificación Oficial CKAD/CKA — [📂 Recursos del episodio](./episodios/03-mapa-mental-del-curso-y-certificacion)
- **Episodio 4:** Glosario Visual K8s: De la vida real al código
- **Episodio 5:** Montaje de Entorno Local Guiado Paso a Paso (Windows, macOS y Linux)
- **Episodio 6:** Ruta de Estudio, Calendario y Trucos Free Tier / Entorno Local Gratuito
### Módulo 2: Fundamentos Básicos y Objetos Primarios (Pods y CLI)

- **Episodio 7:** Píldora: ¿Qué es realmente un Pod en Kubernetes?
- **Episodio 8:** Creando tu primer Pod de forma imperativa con kubectl run
- **Episodio 9:** El Manifiesto YAML: Estructura básica de un Pod (apiVersion, kind, metadata, spec)
- **Episodio 10:** Troubleshooting Nivel 1: CrashLoopBackOff y ErrorImagePull en Pods
- **Episodio 11:** Checkpoint Módulo 2: 10 Preguntas Examen CKAD + Reto Práctico Pods
### Módulo 3: Arquitectura Interna del Cluster (Control Plane & Nodes)

- **Episodio 12:** Anatomía del Cluster: Control Plane vs Worker Nodes
- **Episodio 13:** Componentes del Control Plane: kube-apiserver, etcd, kube-scheduler, kube-controller-manager
- **Episodio 14:** Píldora: ¿Qué hace realmente el Kubelet y el Kube-Proxy en el nodo?
- **Episodio 15:** Caso Real: Caída de etcd o saturación de API Server en producción
- **Episodio 16:** Checkpoint Módulo 3: Preguntas de Arquitectura e Inspección de Componentes Internos
### Módulo 4: Redes y Exposición de Servicios (ClusterIP, NodePort, Ingress)

- **Episodio 17:** Píldora: ¿Por qué las IP de los Pods son efímeras y cambian siempre?
- **Episodio 18:** Servicios K8s Parte 1: ClusterIP y comunicación interna entre Pods
- **Episodio 19:** Servicios K8s Parte 2: NodePort y LoadBalancer para acceso externo
- **Episodio 20:** Ingress Controller e Ingress Resources: El enrutador HTTP/HTTPS inteligente
- **Episodio 21:** Troubleshooting Redes Avanzado: Fallos en Endpoints, Labels y Reglas de Ingress
- **Episodio 22:** Checkpoint Módulo 4: Reto de Enrutamiento de Red + 10 Preguntas CKAD
### Módulo 5: Almacenamiento y Persistencia de Datos

- **Episodio 23:** El problema de los datos efímeros y la necesidad de Volúmenes K8s
- **Episodio 24:** PersistentVolumes (PV) y PersistentVolumeClaims (PVC): El contrato de disco
- **Episodio 25:** StorageClasses y Aprovisionamiento Dinámico de Almacenamiento
- **Episodio 26:** Troubleshooting Almacenamiento: PVC en estado Pending y Mismatch de AccessModes
- **Episodio 27:** Checkpoint Módulo 5: Evaluación de Almacenamiento Persistente en K8s
### Módulo 6: Despliegue de Aplicaciones, Configuración y Escalabilidad (Deployments, ConfigMaps, Secrets)

- **Episodio 28:** ConfigMaps y Secrets: Desacoplando código y configuración sensible
- **Episodio 29:** Deployments y ReplicaSets: Alta disponibilidad y autorregeneración
- **Episodio 30:** Estrategias de Actualización: RollingUpdate vs Recreate y Rollbacks sin tiempo de caída
- **Episodio 31:** Píldora: Liveness, Readiness y Startup Probes (Salud de la App)
- **Episodio 32:** Troubleshooting Deployments: OOMKilled, CPU Throttling y Probes Fallidos
- **Episodio 33:** Checkpoint Módulo 6: Reto de Despliegues y Gestión de Configuración
### Módulo 7: Proyecto Integrador, Seguridad y Preparación Examen CKAD/CKA

- **Episodio 34:** Seguridad Básica: ServiceAccounts, RBAC (Roles y RoleBindings)
- **Episodio 35:** PROYECTO INTEGRADOR (Parte 1): Arquitectura de Aplicación Multi-Capas con CI/CD y Persistencia
- **Episodio 36:** PROYECTO INTEGRADOR (Parte 2): Pruebas de Carga, Resiliencia y Auto-recuperación
- **Episodio 37:** Estrategia para el Examen Oficial CKAD/CKA: Gestión del tiempo, alias de kubectl y trampas habituales
- **Episodio 38:** Simulacro Cronometrado Nivel Examen Oficial (Parte 1: Retos de Troubleshooting y Objetos)
- **Episodio 39:** Simulacro Cronometrado Nivel Examen Oficial (Parte 2: Redes, Ingress y RBAC Avanzado)
- **Episodio 40:** Cierre del Curso: Siguientes pasos en el Ecosistema Cloud Native (Helm, ArgoCD, Prometheus, EKS/GKE)
### Módulo 8: Observabilidad, Telemetría y Diagnóstico Avanzado en Producción

- **Episodio 41:** #41: Métricas de Sistema: Metrics Server, cgroups y consumo Kernel-Level
- **Episodio 42:** #42: Píldora: Debugging de Pods en vivo con Ephemeral Containers (kubectl debug)
- **Episodio 43:** #43: Monitoreo Avanzado con Prometheus Operator y Grafana Dashboards
- **Episodio 44:** #44: Centralización de Logs a Escala: Promtail, Loki y agregación de Eventos
- **Episodio 45:** #45: Checkpoint Módulo 8: Diagnóstico de Observabilidad y Alertas en Producción
### Módulo 9: Seguridad Avanzada, Hardening y Aislamiento de Red (Zero Trust)

- **Episodio 46:** #46: Aislamiento de Red con NetworkPolicies: Calico, Cilium y eBPF/iptables
- **Episodio 47:** #47: Pod Security Admission (PSA) y SecurityContext: Restricted vs Baseline
- **Episodio 48:** #48: Píldora: Escaneo de Vulnerabilidades en Imágen y Manifiestos con Trivy
- **Episodio 49:** #49: Detección de Amenazas en Tiempo Real con Falco e Inspección de llamadas al Kernel
- **Episodio 50:** #50: Checkpoint Módulo 9: Reto de Hardening de Cluster y Preguntas CKS
### Módulo 10: Ecosistema GitOps, Helm, Operadores y Managed Kubernetes (AWS EKS / GCP GKE)

- **Episodio 51:** #51: Gestión de Paquetes con Helm v3: Customizing Charts, Templates y Values
- **Episodio 52:** #52: GitOps en Producción con ArgoCD: Despliegues Declarativos y Sync Automático
- **Episodio 53:** #53: Píldora: CRDs (Custom Resource Definitions) y el Patron Operator
- **Episodio 54:** #54: Despliegue Real en Nube Gestionada: AWS EKS / GCP GKE con Terraform
- **Episodio 55:** #55: Checkpoint Módulo 10 y Cierre Senior: Certificación, Empleabilidad y Siguientes Pasos

---
_Generado y sincronizado automáticamente por Fábrica de Contenido._