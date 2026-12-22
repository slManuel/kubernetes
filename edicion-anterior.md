# Kubernetes · Edición anterior

Repositorio oficial con laboratorios, ejemplos de código, manifiestos y recursos del curso.

Abre el enlace del episodio, lee su README y comprueba los requisitos antes de ejecutar los comandos. Compara tu resultado con la salida esperada y elimina los recursos temporales al terminar.

## Temario y recursos por episodio

### Módulo 1: Puerta de Entrada a Kubernetes desde Cero

- **Episodio 1:** Bienvenida y Hoja de Ruta del Curso — [📂 Recursos del episodio](./episodios/01-bienvenida-a-kubernetes-desde-cero-hoj)
- **Episodio 2:** ¿Qué problema real resuelve Kubernetes? (El dolor antes de la solución) — [📂 Recursos del episodio](./episodios/02-que-problema-real-resuelve-kubernetes)
- **Episodio 3:** Mapa Mental del Curso y Certificación Oficial CKAD/CKA — [📂 Recursos del episodio](./episodios/03-mapa-mental-de-kubernetes-y-certificac)
- **Episodio 4:** Glosario Visual K8s: De la vida real al código — [📂 Recursos del episodio](./episodios/04-glosario-visual-k8s-15-terminos-clave)
- **Episodio 5:** Montaje de Entorno Local Guiado Paso a Paso (Windows, macOS y Linux) — [📂 Recursos del episodio](./episodios/05-montaje-de-entorno-local-kubernetes-pa)
- **Episodio 6:** Ruta de Estudio, Calendario y Trucos Free Tier / Entorno Local Gratuito — [📂 Recursos del episodio](./episodios/06-ruta-de-estudio-kubernetes-5-horas-sem)
- **Episodio 7:** Checkpoint de inicio: comprueba tu laboratorio y recorre la nueva ruta completa — [📂 Recursos del episodio](./episodios/07-verificar-el-laboratorio-de-kubernetes)
### Módulo 2: Contenedores, kubectl, Namespaces y Ciclo de Vida de los Pods

- **Episodio 8:** Construye una imagen de contenedor y ejecútala antes de llegar a Kubernetes — [📂 Recursos del episodio](./episodios/08-imagenes-docker-y-pods)
- **Episodio 9:** Domina kubeconfig y los contextos sin ejecutar comandos en el clúster equivocado — [📂 Recursos del episodio](./episodios/09-kubeconfig-y-contextos)
- **Episodio 10:** Crea Namespaces y separa desarrollo, pruebas y producción — [📂 Recursos del episodio](./episodios/10-namespaces-por-entorno)
- **Episodio 11:** Píldora: ¿Qué es realmente un Pod en Kubernetes? — [📂 Recursos del episodio](./episodios/11-que-es-un-pod)
- **Episodio 12:** Creando tu primer Pod de forma imperativa con kubectl run — [📂 Recursos del episodio](./episodios/12-crear-un-pod-con-kubectl)
- **Episodio 13:** El Manifiesto YAML: Estructura básica de un Pod (apiVersion, kind, metadata, spec) — [📂 Recursos del episodio](./episodios/13-manifiesto-yaml-de-un-pod)
- **Episodio 14:** Organiza recursos con Labels, Selectors y Annotations — [📂 Recursos del episodio](./episodios/14-labels-selectores-y-anotaciones)
- **Episodio 15:** Extrae información con JSONPath, custom-columns y kubectl get — [📂 Recursos del episodio](./episodios/15-consultas-jsonpath-y-columnas)
- **Episodio 16:** Píldora: encuentra todos los Pods de una aplicación con una etiqueta — [📂 Recursos del episodio](./episodios/16-buscar-pods-por-etiqueta)
- **Episodio 17:** Interpreta el ciclo de vida de un Pod y sus políticas de reinicio — [📂 Recursos del episodio](./episodios/17-ciclo-de-vida-y-reinicios-de-pods)
- **Episodio 18:** Laboratorio: prepara una aplicación con Init Containers y Sidecars — [📂 Recursos del episodio](./episodios/18-init-containers-y-sidecars)
- **Episodio 19:** Troubleshooting de Pods: ErrImagePull, ImagePullBackOff y CrashLoopBackOff — [📂 Recursos del episodio](./episodios/19-diagnostico-de-errores-en-pods)
- **Episodio 20:** Checkpoint M2: administra y recupera Pods en el Namespace correcto — [📂 Recursos del episodio](./episodios/20-practica-final-de-pods-y-namespaces)
### Módulo 3: Arquitectura Interna, Reconciliación y Scheduling

- **Episodio 21:** Anatomía del Cluster: Control Plane vs Worker Nodes
- **Episodio 22:** Componentes del Control Plane: kube-apiserver, etcd, kube-scheduler, kube-controller-manager
- **Episodio 23:** Del nodo al contenedor: kubelet, containerd, CRI y kube-proxy
- **Episodio 24:** Comprende etcd, Raft y la reconciliación del estado deseado
- **Episodio 25:** Programa Pods con nodeSelector y Node Affinity
- **Episodio 26:** Reserva nodos con Taints y Tolerations
- **Episodio 27:** Distribuye réplicas con Pod Affinity, Anti-Affinity y Topology Spread Constraints
- **Episodio 28:** Checkpoint M3: inspecciona la arquitectura y rescata Pods en Pending
### Módulo 4: Workloads, Configuración, Recursos y Despliegues Seguros

- **Episodio 29:** Deployments y ReplicaSets: Alta disponibilidad y autorregeneración
- **Episodio 30:** ConfigMaps y Secrets: Desacoplando código y configuración sensible
- **Episodio 31:** Dimensiona aplicaciones con Requests, Limits y clases de QoS
- **Episodio 32:** Controla el consumo de cada equipo con ResourceQuota y LimitRange
- **Episodio 33:** Configura Startup, Readiness y Liveness Probes sin provocar reinicios innecesarios
- **Episodio 34:** Actualiza aplicaciones con RollingUpdate, Recreate y Rollback
- **Episodio 35:** Despliega un agente en cada nodo mediante DaemonSets
- **Episodio 36:** Ejecuta tareas por lotes con Jobs y CronJobs
- **Episodio 37:** Protege la disponibilidad durante mantenimientos con PodDisruptionBudgets
- **Episodio 38:** Troubleshooting Deployments: OOMKilled, CPU Throttling y Probes Fallidos
- **Episodio 39:** Caso real: cómo una expresión regular agotó la CPU de Cloudflare
- **Episodio 40:** Checkpoint M4: despliega, limita y recupera una aplicación sin perder disponibilidad
### Módulo 5: Redes de Kubernetes, Services, Gateway API, DNS y HTTPS

- **Episodio 41:** Píldora: ¿por qué no debes depender de la IP de un Pod?
- **Episodio 42:** Sigue un paquete entre dos Pods: CNI, IPAM, rutas y CoreDNS
- **Episodio 43:** Servicios K8s Parte 1: ClusterIP y comunicación interna entre Pods
- **Episodio 44:** Descubre instancias con Headless Services y enlaza servicios externos con ExternalName
- **Episodio 45:** Servicios K8s Parte 2: NodePort y LoadBalancer para acceso externo
- **Episodio 46:** Configura Ingress con un controlador mantenido y reglas HTTP por host y ruta
- **Episodio 47:** Implementa Gateway API con GatewayClass, Gateway y HTTPRoute
- **Episodio 48:** Protege tu aplicación con TLS y renovación automática mediante cert-manager
- **Episodio 49:** Troubleshooting HTTP: del Gateway o Ingress hasta el contenedor
- **Episodio 50:** Troubleshooting CoreDNS y CNI: Fallos de Resolución de Nombres y Colisión de Subredes
- **Episodio 51:** Checkpoint M5: publica dos microservicios con DNS, HTTPS y enrutamiento verificable
### Módulo 6: Almacenamiento Persistente, StatefulSets y Recuperación de Datos

- **Episodio 52:** El problema de los datos efímeros y la necesidad de Volúmenes K8s
- **Episodio 53:** Selecciona volúmenes emptyDir, hostPath y projected
- **Episodio 54:** Vincula PV y PVC con modos de acceso y políticas de recuperación
- **Episodio 55:** StorageClasses y Aprovisionamiento Dinámico de Almacenamiento
- **Episodio 56:** Despliega MySQL con StatefulSet, identidad estable y volumeClaimTemplates
- **Episodio 57:** Amplía discos y recupera datos con VolumeSnapshots y respaldos consistentes
- **Episodio 58:** Troubleshooting Almacenamiento: PVC en estado Pending y Mismatch de AccessModes
- **Episodio 59:** Troubleshooting CSI: VolumeAttachment, Multi-Attach y recuperación segura
- **Episodio 60:** Checkpoint M6: recupera una base de datos persistente después de recrear sus Pods
### Módulo 7: Administración Profesional de Clústeres con kubeadm, Alta Disponibilidad y etcd

- **Episodio 61:** Prepara servidores Linux para Kubernetes con containerd y cgroups v2
- **Episodio 62:** Instala el primer Control Plane con kubeadm init
- **Episodio 63:** Construye un clúster multinodo con kubeadm join y un CNI funcional
- **Episodio 64:** Mantén nodos sin interrumpir aplicaciones con cordon, drain y uncordon
- **Episodio 65:** Diseña un Control Plane altamente disponible con tres miembros de etcd
- **Episodio 66:** Administra certificados del clúster y recupera accesos caducados
- **Episodio 67:** Respalda y restaura etcd de forma nativa con etcdctl y etcdutl
- **Episodio 68:** Actualiza Kubernetes con kubeadm respetando compatibilidad y orden de versiones
- **Episodio 69:** Troubleshooting de nodos NotReady, DiskPressure y fallos de containerd
- **Episodio 70:** Caso real: saturación de la API de Kubernetes y caída en cascada
- **Episodio 71:** Troubleshooting del Control Plane: quorum de etcd, kubelet y certificados
- **Episodio 72:** Checkpoint M7: instala, mantiene y recupera un clúster kubeadm
### Módulo 8: Kustomize, Helm, GitOps, CI/CD y Desarrollo de Operadores

- **Episodio 73:** Gestiona varios entornos con Kustomize, bases, overlays y patches
- **Episodio 74:** Gestiona aplicaciones con Helm: Charts, Values, Releases y Rollback
- **Episodio 75:** Crea tu propio Helm Chart reutilizable para una API de producción
- **Episodio 76:** Píldora: CRDs (Custom Resource Definitions) y el Patrón Operator
- **Episodio 77:** Extiende la API con una CRD validada y recursos personalizados
- **Episodio 78:** Desarrolla un operador de Kubernetes con Go y Kubebuilder
- **Episodio 79:** Construye una pipeline CI para probar imágenes y validar manifiestos
- **Episodio 80:** Implementa GitOps con Argo CD y sincronización declarativa
- **Episodio 81:** Troubleshooting GitOps: OutOfSync, campos mutables y reconciliaciones infinitas
- **Episodio 82:** Checkpoint M8: entrega una aplicación reproducible mediante GitOps
### Módulo 9: Observabilidad, Rendimiento, Autoscaling y Diagnóstico de Producción

- **Episodio 83:** Métricas de Sistema: Metrics Server, cgroups y consumo Kernel-Level
- **Episodio 84:** Laboratorio HPA: escala una API automáticamente bajo carga HTTP
- **Episodio 85:** Ajusta recursos con Vertical Pod Autoscaler sin competir con HPA
- **Episodio 86:** Escala trabajadores por eventos con KEDA y una cola Redis
- **Episodio 87:** Troubleshooting de autoscaling: métricas desconocidas, escalado inestable y Pods desalojados
- **Episodio 88:** Monitoriza Kubernetes con Prometheus Operator, PromQL y Grafana
- **Episodio 89:** Centraliza logs con Grafana Alloy, Loki y LogQL
- **Episodio 90:** Instrumenta microservicios con OpenTelemetry y tracing distribuido
- **Episodio 91:** Define SLI, SLO y presupuestos de error para una API
- **Episodio 92:** Configura Alertmanager con alertas accionables y rutas de escalamiento
- **Episodio 93:** Píldora: abre una caja de herramientas en un Pod sin shell con kubectl debug
- **Episodio 94:** Forense de Pods con kubectl debug, namespaces de Linux y cgroups
- **Episodio 95:** Troubleshooting Observabilidad: Diagnóstico de Alertas Falsas, Saturación de Loki y Pérdida de Métricas
- **Episodio 96:** Checkpoint M9: diagnostica una degradación utilizando métricas, logs y trazas
### Módulo 10: Seguridad de Kubernetes, Zero Trust, Secretos y Políticas de Admisión

- **Episodio 97:** Controla el acceso con ServiceAccounts, RBAC y privilegio mínimo
- **Episodio 98:** Aislamiento de Red con NetworkPolicies: Calico, Cilium y eBPF/iptables
- **Episodio 99:** Pod Security Admission (PSA) y SecurityContext: Restricted vs Baseline
- **Episodio 100:** Píldora: Escaneo de Vulnerabilidades en Imágenes y Manifiestos con Trivy
- **Episodio 101:** Protege la cadena de suministro con Trivy, SBOM y firmas de imágenes
- **Episodio 102:** Gestiona secretos externos con Vault y External Secrets Operator
- **Episodio 103:** Activa cifrado en reposo de Secrets y planifica la rotación de claves
- **Episodio 104:** Impón políticas de admisión con ValidatingAdmissionPolicy y Kyverno
- **Episodio 105:** Detecta comportamientos anómalos con Falco y auditoría de Kubernetes
- **Episodio 106:** Troubleshooting Seguridad: Denegaciones de RBAC (403 Forbidden) y NetworkPolicies Bloqueantes
- **Episodio 107:** Checkpoint M10: asegura una aplicación y demuestra el aislamiento entre equipos
### Módulo 11: Kubernetes Gestionado con Terraform, AWS EKS y Google GKE

- **Episodio 108:** Diseña infraestructura Kubernetes gestionada con Terraform y presupuestos de nube
- **Episodio 109:** Laboratorio AWS EKS: crea un clúster gestionado con Terraform
- **Episodio 110:** Autoriza aplicaciones de EKS mediante Pod Identity e IRSA
- **Episodio 111:** Laboratorio Google GKE: despliega un clúster con Terraform y Workload Identity Federation
- **Episodio 112:** Troubleshooting Cloud: Argo CD en EKS, IRSA y permisos de cargas en GKE
- **Episodio 113:** Checkpoint M11: entrega y destruye infraestructura gestionada sin recursos huérfanos
### Módulo 12: FinOps, Karpenter, Service Mesh y Entrega Progresiva con Istio

- **Episodio 114:** Píldora: ¿Qué es FinOps en Kubernetes y por qué tu factura Cloud se dispara?
- **Episodio 115:** Asigna costes por aplicación con Kubecost y OpenCost
- **Episodio 116:** Escala nodos de EKS con Karpenter y compáralo con Cluster Autoscaler
- **Episodio 117:** Troubleshooting FinOps: nodos vacíos, Spot interrumpido y consolidación bloqueada
- **Episodio 118:** Instala Istio y comprende su arquitectura con Envoy y Ambient Mesh
- **Episodio 119:** Tráfico Seguro y Cifrado Automático con Istio mTLS (Mutual TLS)
- **Episodio 120:** Despliega versiones Canary y Blue-Green con Istio
- **Episodio 121:** Controla la resiliencia de microservicios con timeouts, retries y circuit breaking
- **Episodio 122:** Troubleshooting Service Mesh: Diagnóstico de Circuit Breaking, Envoy Sidecar Leaks y Latencia
- **Episodio 123:** Checkpoint M12: reduce costes y entrega una versión Canary protegida por mTLS
### Módulo 13: Disaster Recovery, Alta Disponibilidad Multiclúster y Gobierno de Flotas

- **Episodio 124:** Píldora: ¿Qué pasa si tu cluster entero desaparece hoy? (RTO vs RPO en K8s)
- **Episodio 125:** Caso real: la pérdida de datos de GitLab y las copias que no podían restaurarse
- **Episodio 126:** Respalda recursos y volúmenes con Velero y almacenamiento de objetos
- **Episodio 127:** Simulacro de desastre: restaura una aplicación y mide su RTO y RPO reales
- **Episodio 128:** Arquitectura Multi-Cluster: Estrategias Active-Active vs Active-Passive
- **Episodio 129:** Laboratorio multiclúster: conmuta tráfico entre dos clústeres independientes
- **Episodio 130:** Gestiona una flota con Cluster API y Rancher
- **Episodio 131:** Troubleshooting Disaster Recovery: Inconsistencias de PV Snapshots, Restores Parciales y DNS Failover
- **Episodio 132:** Checkpoint M13: demuestra recuperación ante desastres y continuidad multiclúster
### Módulo 14: Proyecto Integrador Profesional de Portfolio y Operación SRE

- **Episodio 133:** Proyecto final 1: diseña y construye una plataforma de pedidos multicapa
- **Episodio 134:** Proyecto final 2: aprovisiona la plataforma y automatiza su entrega con Terraform y Argo CD
- **Episodio 135:** Proyecto final 3: asegura e instrumenta la plataforma de producción
- **Episodio 136:** Proyecto final 4: valida carga, autoscaling, resiliencia y recuperación de datos
- **Episodio 137:** Proyecto final 5: dirige una guardia SRE y resuelve un incidente de producción
- **Episodio 138:** Proyecto final 6: audita arquitectura, costes y preparación para producción
- **Episodio 139:** Checkpoint M14: defiende tu proyecto de portfolio ante una revisión técnica
### Módulo 15: Preparación Oficial CKAD y CKA, Simulacros Independientes y Cierre Profesional

- **Episodio 140:** Prepara tu inscripción y estrategia oficial para CKAD y CKA
- **Episodio 141:** Prepara tu terminal de examen y resuelve tareas con mayor precisión
- **Episodio 142:** Simulacro completo CKAD: desarrollo y despliegue de aplicaciones bajo tiempo real
- **Episodio 143:** Corrige el simulacro CKAD y localiza tus puntos débiles por dominio
- **Episodio 144:** Simulacro completo CKA: administración y troubleshooting bajo tiempo real
- **Episodio 145:** Corrige el simulacro CKA y optimiza tu estrategia de diagnóstico
- **Episodio 146:** Checkpoint M15: evaluación final de preparación CKAD y CKA
- **Episodio 147:** Cierre definitivo: de Kubernetes desde cero a profesional DevOps, SRE y Cloud Native

---
_Generado y sincronizado automáticamente por Fábrica de Contenido._