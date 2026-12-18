# Kubernetes

Repositorio oficial con laboratorios, ejemplos de código, manifiestos y recursos del curso.

Abre el enlace del episodio, lee su README y comprueba los requisitos antes de ejecutar los comandos. Compara tu resultado con la salida esperada y elimina los recursos temporales al terminar.

## Temario y recursos por episodio

### Módulo 1: Puerta de Entrada a Kubernetes (Sin Jerga)

- **Episodio 1:** Bienvenida y Hoja de Ruta del Curso — [📂 Recursos del episodio](./episodios/01-bienvenida-a-kubernetes-desde-cero-hoj)
- **Episodio 2:** ¿Qué problema real resuelve Kubernetes? (El dolor antes de la solución) — [📂 Recursos del episodio](./episodios/02-que-problema-real-resuelve-kubernetes)
- **Episodio 3:** Mapa Mental del Curso y Certificación Oficial CKAD/CKA — [📂 Recursos del episodio](./episodios/03-mapa-mental-de-kubernetes-y-certificac)
- **Episodio 4:** Glosario Visual K8s: De la vida real al código — [📂 Recursos del episodio](./episodios/04-glosario-visual-k8s-15-terminos-clave)
- **Episodio 5:** Montaje de Entorno Local Guiado Paso a Paso (Windows, macOS y Linux) — [📂 Recursos del episodio](./episodios/05-montaje-de-entorno-local-kubernetes-pa)
- **Episodio 6:** Ruta de Estudio, Calendario y Trucos Free Tier / Entorno Local Gratuito — [📂 Recursos del episodio](./episodios/06-ruta-de-estudio-kubernetes-5-horas-sem)
### Módulo 2: Fundamentos Básicos y Objetos Primarios (Pods y CLI)

- **Episodio 7:** Píldora: ¿Qué es realmente un Pod en Kubernetes?
- **Episodio 8:** Creando tu primer Pod de forma imperativa con kubectl run
- **Episodio 9:** El Manifiesto YAML: Estructura básica de un Pod (apiVersion, kind, metadata, spec)
- **Episodio 10:** Troubleshooting Nivel 1: CrashLoopBackOff y ErrorImagePull en Pods
- **Episodio 11:** Troubleshooting Nivel 2: Diagnóstico Avanzado de Pods con kubectl debug y Linux Namespaces
- **Episodio 12:** Checkpoint Módulo 2: 10 Preguntas Examen CKAD + Reto Práctico Pods
### Módulo 3: Arquitectura Interna del Cluster (Control Plane & Nodes)

- **Episodio 13:** Anatomía del Cluster: Control Plane vs Worker Nodes
- **Episodio 14:** Componentes del Control Plane: kube-apiserver, etcd, kube-scheduler, kube-controller-manager
- **Episodio 15:** Píldora: ¿Qué hace realmente el Kubelet y el Kube-Proxy en el nodo?
- **Episodio 16:** Caso Real: Caída de etcd o saturación de API Server en producción
- **Episodio 17:** Troubleshooting Arquitectura: Fallos en el Raft Quorum de etcd y desincronización de Kubelet
- **Episodio 18:** Checkpoint Módulo 3: Preguntas de Arquitectura e Inspección de Componentes Internos
### Módulo 4: Redes y Exposición de Servicios (ClusterIP, NodePort, Ingress)

- **Episodio 19:** Píldora: ¿Por qué las IP de los Pods son efímeras y cambian siempre?
- **Episodio 20:** Servicios K8s Parte 1: ClusterIP y comunicación interna entre Pods
- **Episodio 21:** Servicios K8s Parte 2: NodePort y LoadBalancer para acceso externo
- **Episodio 22:** Ingress Controller e Ingress Resources: El enrutador HTTP/HTTPS inteligente
- **Episodio 23:** Troubleshooting Redes Avanzado: Fallos en Endpoints, Labels y Reglas de Ingress
- **Episodio 24:** Troubleshooting CoreDNS y CNI: Fallos de Resolución de Nombres y Colisión de Subredes
- **Episodio 25:** Checkpoint Módulo 4: Reto de Enrutamiento de Red + 10 Preguntas CKAD
### Módulo 5: Almacenamiento y Persistencia de Datos

- **Episodio 26:** El problema de los datos efímeros y la necesidad de Volúmenes K8s
- **Episodio 27:** PersistentVolumes (PV) y PersistentVolumeClaims (PVC): El contrato de disco
- **Episodio 28:** StorageClasses y Aprovisionamiento Dinámico de Almacenamiento
- **Episodio 29:** Troubleshooting Almacenamiento: PVC en estado Pending y Mismatch de AccessModes
- **Episodio 30:** Troubleshooting CSI Controllers: Bloqueos de VolumeAttachment y Corrupción de Disco
- **Episodio 31:** Checkpoint Módulo 5: Evaluación de Almacenamiento Persistente en K8s
### Módulo 6: Despliegue de Aplicaciones, Configuración y Escalabilidad (Deployments, ConfigMaps, Secrets)

- **Episodio 32:** ConfigMaps y Secrets: Desacoplando código y configuración sensible
- **Episodio 33:** Deployments y ReplicaSets: Alta disponibilidad y autorregeneración
- **Episodio 34:** Estrategias de Actualización: RollingUpdate vs Recreate y Rollbacks sin tiempo de caída
- **Episodio 35:** Píldora: Liveness, Readiness y Startup Probes (Salud de la App)
- **Episodio 36:** Troubleshooting Deployments: OOMKilled, CPU Throttling y Probes Fallidos
- **Episodio 37:** Troubleshooting Escalabilidad: Fallos en Horizontal Pod Autoscaler (HPA) y Métricas de Métricas-Server
- **Episodio 38:** Checkpoint Módulo 6: Reto de Despliegues y Gestión de Configuración
### Módulo 7: Observabilidad, Telemetría y Diagnóstico Avanzado en Producción

- **Episodio 39:** Métricas de Sistema: Metrics Server, cgroups y consumo Kernel-Level
- **Episodio 40:** Píldora: Debugging de Pods en vivo con Ephemeral Containers (kubectl debug)
- **Episodio 41:** Monitoreo Avanzado con Prometheus Operator y Grafana Dashboards
- **Episodio 42:** Centralización de Logs a Escala: Promtail, Loki y agregación de Eventos
- **Episodio 43:** Troubleshooting Observabilidad: Diagnóstico de Alertas Falsas, Saturación de Loki y Pérdida de Métricas
- **Episodio 44:** Checkpoint Módulo 7: Diagnóstico de Observabilidad y Alertas en Producción
### Módulo 8: Seguridad Avanzada, Hardening y Aislamiento de Red (Zero Trust)

- **Episodio 45:** Seguridad Básica: ServiceAccounts, RBAC (Roles y RoleBindings)
- **Episodio 46:** Aislamiento de Red con NetworkPolicies: Calico, Cilium y eBPF/iptables
- **Episodio 47:** Pod Security Admission (PSA) y SecurityContext: Restricted vs Baseline
- **Episodio 48:** Píldora: Escaneo de Vulnerabilidades en Imágenes y Manifiestos con Trivy
- **Episodio 49:** Detección de Amenazas en Tiempo Real con Falco e Inspección de llamadas al Kernel
- **Episodio 50:** Troubleshooting Seguridad: Denegaciones de RBAC (403 Forbidden) y NetworkPolicies Bloqueantes
- **Episodio 51:** Checkpoint Módulo 8: Reto de Hardening de Cluster y Preguntas CKS
### Módulo 9: Ecosistema GitOps, Helm, Operadores y Managed Kubernetes (AWS EKS / GCP GKE)

- **Episodio 52:** Gestión de Paquetes con Helm v3: Customizing Charts, Templates y Values
- **Episodio 53:** GitOps en Producción con ArgoCD: Despliegues Declarativos y Sync Automático
- **Episodio 54:** Píldora: CRDs (Custom Resource Definitions) y el Patrón Operator
- **Episodio 55:** Despliegue Real en Nube Gestionada: AWS EKS / GCP GKE con Terraform
- **Episodio 56:** Troubleshooting GitOps y Managed Cloud: Desincronizaciones de ArgoCD (OutOfSync) e IRSA en AWS
- **Episodio 57:** Checkpoint Módulo 9 y Cierre Senior: Certificación, Empleabilidad y Siguientes Pasos
### Módulo 10: Proyecto Integrador, Seguridad y Preparación Examen CKAD/CKA

- **Episodio 58:** PROYECTO INTEGRADOR (Parte 1): Arquitectura de Aplicación Multi-Capas con CI/CD y Persistencia
- **Episodio 59:** PROYECTO INTEGRADOR (Parte 2): Pruebas de Carga, Resiliencia y Auto-recuperación
- **Episodio 60:** Troubleshooting Nivel Producción: Resolución de Incidentes Complejos en el Proyecto Integrador
- **Episodio 61:** Estrategia para el Examen Oficial CKAD/CKA: Gestión del tiempo, alias de kubectl y trampas habituales
- **Episodio 62:** Simulacro Cronometrado Nivel Examen Oficial (Parte 1: Retos de Troubleshooting y Objetos)
- **Episodio 63:** Simulacro Cronometrado Nivel Examen Oficial (Parte 2: Redes, Ingress y RBAC Avanzado)
- **Episodio 64:** Del proyecto integrador a la operación avanzada en Kubernetes
### Módulo 11: FinOps K8s, Autoscaling Eficiente (Karpenter) y Service Mesh con Istio

- **Episodio 65:** Píldora: ¿Qué es FinOps en Kubernetes y por qué tu factura Cloud se dispara?
- **Episodio 66:** Medición y Monitoreo de Costes en Vivo con KubeCost
- **Episodio 67:** Autoscaling de Nodos de Nueva Generación con Karpenter vs Cluster Autoscaler
- **Episodio 68:** Introducción a Service Mesh con Istio: Arquitectura de Control Plane y Sidecar Proxies (Envoy)
- **Episodio 69:** Tráfico Seguro y Cifrado Automático con Istio mTLS (Mutual TLS)
- **Episodio 70:** Estrategias de Despliegue Avanzado: Canary Releases y Traffic Shifting con VirtualServices de Istio
- **Episodio 71:** Troubleshooting Service Mesh: Diagnóstico de Circuit Breaking, Envoy Sidecar Leaks y Latencia
- **Episodio 72:** Checkpoint Módulo 11: Reto de Optimización de Costes y Enrutamiento con Istio
### Módulo 12: Disaster Recovery (Velero), Alta Disponibilidad Multi-Cluster y Arquitectura Enterprise

- **Episodio 73:** Píldora: ¿Qué pasa si tu cluster entero desaparece hoy? (RTO vs RPO en K8s)
- **Episodio 74:** Respaldo y Restauración del Cluster Completo con Velero y Object Storage (AWS S3)
- **Episodio 75:** Simulacro de Catástrofe: Destrucción Total y Disaster Recovery de Producción en 10 Minutos
- **Episodio 76:** Arquitectura Multi-Cluster: Estrategias Active-Active vs Active-Passive
- **Episodio 77:** Federación y Multi-Cluster Management con Cluster API (CAPI) y Rancher
- **Episodio 78:** Troubleshooting Disaster Recovery: Inconsistencias de PV Snapshots, Restores Parciales y DNS Failover
- **Episodio 79:** Checkpoint Módulo 12 y Evaluación Final de Arquitectura Enterprise Senior

---
_Generado y sincronizado automáticamente por Fábrica de Contenido._