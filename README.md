# Kubernetes

Repositorio oficial con laboratorios, ejemplos de código, manifiestos y recursos del curso.

## Temario y recursos por episodio

### Módulo 1: Puerta de Entrada — De Cero a Tu Primer Clúster sin Miedo

- **Episodio 1:** Bienvenida y Hoja de Ruta del Curso: Tu Camino de Cero a CKA — [📂 Recursos del episodio](./episodios/01-bienvenida-y-hoja-de-ruta-del-curso-tu)
- **Episodio 2:** ¿Qué problema real resuelve Kubernetes? El dolor antes de la solución — [📂 Recursos del episodio](./episodios/02-que-problema-real-resuelve-kubernetes)
- **Episodio 3:** Mapa Mental del Curso y Anatomía del Examen CKA — [📂 Recursos del episodio](./episodios/03-mapa-mental-del-curso-y-anatomia-del-e)
- **Episodio 4:** Glosario Visual: Los 15 términos imprescindibles de Kubernetes — [📂 Recursos del episodio](./episodios/04-glosario-visual-los-15-terminos-impres)
- **Episodio 5:** Montaje de Entorno Local 100% Gratuito: kubectl y Minikube en Windows, macOS y Linux
- **Episodio 6:** Píldora rápida: ¿Qué es kubectl y cómo se pronuncia? — [📂 Recursos del episodio](./episodios/06-que-es-kubectl-y-como-se-pronuncia-rea)
- **Episodio 7:** Ruta de Estudio y Promesa del Curso: Calendario hasta el Examen CKA — [📂 Recursos del episodio](./episodios/07-ruta-de-estudio-y-promesa-del-curso-ca)
### Módulo 2: Capa A & B — Objetos Básicos y Trabajo Imperativo con Pods

- **Episodio 8:** ¿Qué es un Pod realmente? La unidad mínima de despliegue — [📂 Recursos del episodio](./episodios/08-que-es-un-pod-realmente-la-unidad-mini)
- **Episodio 9:** Tu primer Pod imperativo con kubectl run
- **Episodio 10:** Píldora rápida: kubectl get vs kubectl describe vs kubectl logs
- **Episodio 11:** Inspección profunda de Pods: describe y logs
- **Episodio 12:** Acceso interactivo: exec y port-forward para pruebas locales
- **Episodio 13:** Píldora rápida: Borrado rápido de Pods con --force --grace-period=0
- **Episodio 14:** Laboratorio del Módulo 2: Despliegue y depuración de Pods problemáticos
- **Episodio 15:** Checkpoint Módulo 2: 10 Preguntas Examen CKA + Reto Práctico
### Módulo 3: Capa B — Enfoque Declarativo con YAML y Gestión de Manifiestos

- **Episodio 16:** Imperativo vs Declarativo: La diferencia entre dar órdenes o dejar un plano
- **Episodio 17:** Estructura Sagrada de un YAML en Kubernetes: apiVersion, kind, metadata, spec
- **Episodio 18:** Generación Ultra-Rápida de YAML con --dry-run=client -o yaml
- **Episodio 19:** Píldora rápida: kubectl apply -f vs kubectl create -f
- **Episodio 20:** Aplicando y Modificando Manifiestos con kubectl apply y diff
- **Episodio 21:** Uso de Namespaces: Organizando el clúster en habitaciones aisladas
- **Episodio 22:** Laboratorio del Módulo 3: Creación de estructura de Pods por Namespaces mediante YAML
- **Episodio 23:** Checkpoint Módulo 3: 10 Preguntas Examen CKA + Reto YAML en Vim
### Módulo 4: Capa C — Arquitectura Interna y Componentes del Control Plane

- **Episodio 24:** Viaje al centro de Kubernetes: Anatomía del Control Plane
- **Episodio 25:** kube-apiserver: La única puerta de entrada y el corazón del clúster
- **Episodio 26:** etcd: La base de datos del clúster y la fuente única de la verdad
- **Episodio 27:** Píldora rápida: ¿Por qué etcd requiere un número impar de nodos (Quorum)?
- **Episodio 28:** kube-scheduler: El cerebro que decide dónde vive cada Pod
- **Episodio 29:** kube-controller-manager: El bucle infinito de reconciliación
- **Episodio 30:** Los componentes del Worker Node: Kubelet, Kube-proxy y Container Runtime
- **Episodio 31:** El viaje completo de un 'kubectl apply -f pod.yaml': ¿Qué pasa segundo a segundo?
- **Episodio 32:** Laboratorio del Módulo 4: Inspeccionando los pods del Control Plane en kube-system
- **Episodio 33:** Checkpoint Módulo 4: 10 Preguntas Examen CKA sobre Arquitectura Interna
### Módulo 5: Capa B & D — Gestión de Cargas de Trabajo (Deployments, ReplicaSets y DaemonSets)

- **Episodio 34:** Por qué NUNCA debes crear Pods sueltos en producción
- **Episodio 35:** ReplicaSets: Garantizando el número exacto de réplicas y el uso de Selectores
- **Episodio 36:** Deployments: La abstracción definitiva sobre los ReplicaSets
- **Episodio 37:** Escalado Manual y Automático de Deployments con kubectl scale
- **Episodio 38:** Rolling Updates: Actualizaciones sin un solo segundo de caída (Zero Downtime)
- **Episodio 39:** Píldora rápida: Comandos clave de Rollout para el examen CKA
- **Episodio 40:** Rollbacks en la práctica: Salvando la producción tras un despliegue defectuoso
- **Episodio 41:** DaemonSets: Un Pod en CADA nodo del clúster obligatoriamente
- **Episodio 42:** Jobs y CronJobs: Tareas programadas y ejecuciones de un solo uso
- **Episodio 43:** Laboratorio del Módulo 5: Despliegue de aplicación resiliente con Rolling Update y Backup programado
- **Episodio 44:** Checkpoint Módulo 5: 10 Preguntas Examen CKA sobre Workloads
### Módulo 6: Capa A, B & C — Redes y Servicios en Kubernetes (Networking 101)

- **Episodio 45:** El dilema de la IP efímera: Por qué no puedes confiar en la IP de un Pod
- **Episodio 46:** El Modelo de Red de Kubernetes: Reglas fundamentales que CNI debe cumplir
- **Episodio 47:** Service Tipo ClusterIP: Comunicación interna entre componentes
- **Episodio 48:** Píldora rápida: ClusterIP vs NodePort vs LoadBalancer en 60 segundos
- **Episodio 49:** Service Tipo NodePort: Abriendo puertos estáticos en los nodos del clúster
- **Episodio 50:** Service Tipo LoadBalancer: Integración nativa con Proveedores Cloud (AWS, GCP, Azure)
- **Episodio 51:** DNS Interno del Clúster (CoreDNS): Resolviendo nombres en lugar de IPs
- **Episodio 52:** Endpoints y EndpointSlices: Los objetos invisibles detrás de cada Service
- **Episodio 53:** Laboratorio del Módulo 6: Interconexión de Frontend y Backend mediante CoreDNS y Services
- **Episodio 54:** Checkpoint Módulo 6: 10 Preguntas Examen CKA sobre Networking
### Módulo 7: Capa D — Ingress Controllers y Gestión de Tráfico HTTP/HTTPS (L7)

- **Episodio 55:** Por qué LoadBalancer no es suficiente: El problema del coste en la Nube
- **Episodio 56:** Anatomía de un Ingress: Resource vs Controller
- **Episodio 57:** Enrutamiento basado en Rutas (Path-Based Routing) con Ingress NGINX
- **Episodio 58:** Enrutamiento basado en Dominios (Host-Based Routing)
- **Episodio 59:** Píldora rápida: TLS/HTTPS en Ingress con Secrets de tipo tls
- **Episodio 60:** Laboratorio del Módulo 7: Configuración de Ingress seguro con terminación TLS y dos microservicios
- **Episodio 61:** Checkpoint Módulo 7: 10 Preguntas Examen CKA sobre Ingress
### Módulo 8: Capa C & D — Almacenamiento Persistente (Volumes, PV, PVC y StorageClasses)

- **Episodio 62:** El problema de la amnesia de los Pods: Por qué los contenedores son efímeros
- **Episodio 63:** Volúmenes Básicos: emptyDir y hostPath
- **Episodio 64:** El modelo PV y PVC: Separación de responsabilidades entre Administrador y Desarrollador
- **Episodio 65:** Creando PersistentVolumes y PersistentVolumeClaims manuales
- **Episodio 66:** Píldora rápida: AccessModes en Kubernetes (RWO, ROX, RWX, RWOP)
- **Episodio 67:** Aprovisionamiento Dinámico con StorageClasses: Adiós a crear PVs a mano
- **Episodio 68:** Políticas de Reclamación: Retain, Delete y Recycle
- **Episodio 69:** Montando un PVC en un Pod o Deployment para persistencia real
- **Episodio 70:** StatefulSets: La solución para bases de datos y aplicaciones con estado
- **Episodio 71:** Laboratorio del Módulo 8: Despliegue de un servidor MySQL con persistenia de datos mediante PVC y StorageClass
- **Episodio 72:** Checkpoint Módulo 8: 10 Preguntas Examen CKA sobre Almacenamiento
### Módulo 9: Capa D — Gestión de Configuración (ConfigMaps, Secrets y Variables de Entorno)

- **Episodio 73:** El antipatrón de empaquetar configuración dentro de la imagen de Docker
- **Episodio 74:** ConfigMaps: Inyectando archivos de configuración y variables planas
- **Episodio 75:** Secrets: Protegiendo contraseñas, tokens y claves privadas
- **Episodio 76:** Píldora rápida: Inyectar ConfigMap/Secret como Archivo Montado vs Variable de Entorno
- **Episodio 77:** Montando ConfigMaps y Secrets como Volúmenes de Archivos
- **Episodio 78:** Laboratorio del Módulo 9: Securización y configuración de una app de 2 capas con ConfigMap y Secret
- **Episodio 79:** Checkpoint Módulo 9: 10 Preguntas Examen CKA sobre Configuración
### Módulo 10: Capa C & D — Planificación Avanzada, Tolerations, Taints y Node Affinity

- **Episodio 80:** Limitando la libertad del Scheduler: ¿Por qué queremos elegir el nodo?
- **Episodio 81:** nodeSelector: La forma más sencilla de asignar un Pod a un Nodo
- **Episodio 82:** Node Affinity: Reglas avanzadas (requiredDuringScheduling vs preferredDuringScheduling)
- **Episodio 83:** Pod Affinity y Pod Anti-Affinity: Co-localizando o separando Pods entre sí
- **Episodio 84:** Taints y Tolerations: Repeliendo Pods no deseados de Nodos específicos
- **Episodio 85:** Píldora rápida: Sintaxis exacta para aplicar Taints y Tolerations en CKA
- **Episodio 86:** Resource Requests y Limits: Evitando que un Pod devore la CPU y Memoria del Nodo
- **Episodio 87:** OOMKilled y CPU Throttling: ¿Qué pasa cuando un Pod excede sus límites?
- **Episodio 88:** ResourceQuotas y LimitRanges por Namespace
- **Episodio 89:** Laboratorio del Módulo 10: Aislamiento total de un nodo crítico mediante Taints y NodeAffinity
- **Episodio 90:** Checkpoint Módulo 10: 10 Preguntas Examen CKA sobre Scheduling
### Módulo 11: Capa D & E — Seguridad, RBAC, ServiceAccounts y Certificados TLS

- **Episodio 91:** Seguridad en Kubernetes: Autenticación vs Autorización
- **Episodio 92:** RBAC en detalle: Roles y RoleBindings (Ámbito Namespace)
- **Episodio 93:** ClusterRoles y ClusterRoleBindings (Ámbito Clúster Completo)
- **Episodio 94:** ServiceAccounts: Permitiendo que los Pods hablen con el API Server de forma segura
- **Episodio 95:** Píldora rápida: El comando mágico kubectl auth can-i para auditar permisos
- **Episodio 96:** Caso Real: El incidente de seguridad por ServiceAccounts con permisos de cluster-admin
- **Episodio 97:** Laboratorio del Módulo 11: Creación de un usuario con permisos restringidos de solo lectura en un Namespace
- **Episodio 98:** Checkpoint Módulo 11: 10 Preguntas Examen CKA sobre RBAC y Seguridad
### Módulo 12: Capa D & E — Mantenimiento del Clúster, Backup/Restore de etcd y Upgrades

- **Episodio 99:** Mantenimiento de Nodos: kubectl cordon, uncordon y drain
- **Episodio 100:** Proceso de Actualización del Clúster con kubeadm (Upgrade 1.28 -> 1.29)
- **Episodio 101:** Backup y Restore de etcd: El salvavidas absoluto ante desastres catastróficos
- **Episodio 102:** Píldora rápida: Los flags obligatorios de etcdctl que DEBES memorizar para CKA
- **Episodio 103:** Laboratorio del Módulo 12: Simulación de fallo total de etcd y recuperación en vivo
- **Episodio 104:** Checkpoint Módulo 12: 10 Preguntas Examen CKA sobre Mantenimiento y etcd
### Módulo 13: Capa E — Observabilidad, Logging y Troubleshooting Sistemático (Metodología CKA)

- **Episodio 105:** Metodología de Troubleshooting de 4 Capas: No des palos a ciegas
- **Episodio 106:** Troubleshooting de Aplicación: CrashLoopBackOff, ImagePullBackOff y Error
- **Episodio 107:** Probes de Salud: Liveness, Readiness y Startup Probes
- **Episodio 108:** Troubleshooting del Nodo: Kubelet caído, certificado expirado y disco lleno
- **Episodio 109:** Metrics Server y kubectl top: Monitorización de CPU y RAM en tiempo real
- **Episodio 110:** Píldora rápida: Los 3 lugares secretos donde buscar logs cuando el API Server no responde
- **Episodio 111:** Laboratorio del Módulo 13: El Clúster Roto (Troubleshooting de 3 desastres simultáneos)
- **Episodio 112:** Checkpoint Módulo 13: 10 Preguntas Examen CKA sobre Troubleshooting (30% Peso)
### Módulo 14: Proyecto Integrador Final de Nivel Portfolio y Preparación Intensiva para Examen CKA

- **Episodio 113:** Proyecto Integrador - Parte 1: Diseño de Arquitectura Enterprise y Preparación del Repositorio
- **Episodio 114:** Proyecto Integrador - Parte 2: Aprovisionamiento de Persistencia, Secrets y Namespaces
- **Episodio 115:** Proyecto Integrador - Parte 3: Despliegue de Aplicación Multi-Capa con Horizontal Pod Autoscaler (HPA)
- **Episodio 116:** Proyecto Integrador - Parte 4: Exposición Segura con Ingress TLS y Verificación End-to-End
- **Episodio 117:** Guía Definitiva del Examen CKA: Registro, Entorno de Examen PSI y Trucos de Gestión del Tiempo
- **Episodio 118:** Píldora rápida: Los 5 Alias e incremental-search de bash que te ahorrarán 15 minutos en el CKA
- **Episodio 119:** Simulacro Completo de Examen CKA #1: 17 Escenarios Prácticos Cronometrados (Parte 1)
- **Episodio 120:** Simulacro Completo de Examen CKA #1: 17 Escenarios Prácticos Cronometrados (Parte 2)
- **Episodio 121:** Simulacro Completo de Examen CKA #2: Escenarios de Alta Dificultad y Trampas de Enunciado
- **Episodio 122:** Optimizando Costes en la Nube y Alternativas Free-Tier para Prácticas Continuas
- **Episodio 123:** Píldora rápida: Checklist del día anterior al Examen CKA
- **Episodio 124:** Cierre del Curso, Certificación y Siguientes Pasos (EKS, Helm, GitOps y CKS)

---
_Generado y sincronizado automáticamente por Fábrica de Contenido._