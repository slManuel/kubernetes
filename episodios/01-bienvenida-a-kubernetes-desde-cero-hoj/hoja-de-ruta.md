# Hoja de ruta de Kubernetes desde cero

**15 módulos · 147 episodios · ManolitoAprende**

[Volver al README del episodio](README.md)

El curso comienza con una aplicación de pedidos y una pregunta sencilla. ¿Cómo mantenerla disponible cuando aumenta la demanda o falla un servidor?

Construiremos la respuesta por capas, desde el laboratorio local hasta la operación de una plataforma completa.

## Mapa general

```mermaid
flowchart TD
    M1[M1 · Fundamentos]
    M2[M2 · Contenedores y Pods]
    M3[M3 · Arquitectura]
    M4[M4 · Despliegues]
    M5[M5 · Redes]
    M6[M6 · Datos]
    M7[M7 · Administración]
    M8[M8 · Automatización]
    M9[M9 · Observabilidad]
    M10[M10 · Seguridad]
    M11[M11 · Cloud]
    M12[M12 · Costes y entrega]
    M13[M13 · Recuperación]
    M14[M14 · Proyecto profesional]
    M15[M15 · Certificaciones y cierre]

    M1 -.-> M2 -.-> M3 -.-> M4
    M4 -.-> M5 -.-> M6
    M6 -.-> M7 -.-> M8 -.-> M9 -.-> M10
    M10 -.-> M11 -.-> M12 -.-> M13
    M13 -.-> M14 -.-> M15
```

Las flechas discontinuas representan el orden de aprendizaje. El recorrido técnico de una solicitud aparece más adelante.

## Tramo 1. Comprender y ejecutar aplicaciones

| Módulo | Episodios | Qué aprenderás | Qué podrás comprobar |
|---|---|---|---|
| M1. Puerta de entrada a Kubernetes | 1–7 | Problema que resuelve Kubernetes, vocabulario y preparación del entorno local en Windows, macOS o Linux. | El laboratorio está preparado para practicar. |
| M2. Contenedores, kubectl, Namespaces y Pods | 8–20 | Imágenes, contenedores, contextos, organización de recursos y ciclo de vida de los Pods. | Puedes crear, consultar y recuperar Pods en el entorno correcto. |
| M3. Arquitectura, reconciliación y scheduling | 21–28 | Plano de control, nodos, componentes internos y decisiones de asignación. | Puedes explicar dónde se ejecuta un Pod y diagnosticar por qué queda pendiente. |
| M4. Workloads, configuración y despliegues seguros | 29–40 | Deployments, réplicas, configuración, recursos, sondas de salud y actualizaciones. | Puedes desplegar una aplicación, verificar su disponibilidad y recuperar una versión anterior. |

## Tramo 2. Comunicar aplicaciones y conservar datos

| Módulo | Episodios | Qué aprenderás | Qué podrás comprobar |
|---|---|---|---|
| M5. Redes, Services, Gateway API, DNS y HTTPS | 41–51 | Comunicación entre Pods, acceso estable, resolución de nombres y entrada de tráfico. | Una solicitud llega al servicio adecuado y obtiene la respuesta esperada. |
| M6. Almacenamiento persistente y StatefulSets | 52–60 | Volúmenes, almacenamiento dinámico, bases de datos y recuperación. | Los registros permanecen accesibles después de recrear los Pods de una base de datos correctamente configurada. |

## Tramo 3. Administrar, automatizar y proteger

| Módulo | Episodios | Qué aprenderás | Qué podrás comprobar |
|---|---|---|---|
| M7. Administración profesional con kubeadm | 61–72 | Instalación, mantenimiento, alta disponibilidad, certificados y respaldos de etcd. | Puedes mantener y recuperar un clúster de laboratorio. |
| M8. Kustomize, Helm, GitOps, CI/CD y operadores | 73–82 | Configuración reutilizable, automatización de pruebas y sincronización con Git. | La versión desplegada coincide con la configuración aprobada. |
| M9. Observabilidad, rendimiento y autoscaling | 83–96 | Métricas, registros, trazas, alertas y escalado automático. | Puedes investigar una degradación utilizando señales observables. |
| M10. Seguridad y Zero Trust | 97–107 | Permisos mínimos, aislamiento de red, secretos y políticas de admisión. | Una operación autorizada funciona y un acceso indebido queda bloqueado. |

## Tramo 4. Operar en la nube y preparar la recuperación

| Módulo | Episodios | Qué aprenderás | Qué podrás comprobar |
|---|---|---|---|
| M11. Kubernetes gestionado con Terraform | 108–113 | Infraestructura declarativa, Amazon EKS, Google GKE y control de recursos. | Puedes crear y retirar infraestructura de laboratorio y revisar el inventario final. |
| M12. FinOps, Karpenter e Istio | 114–123 | Costes, capacidad de nodos, comunicación segura y entrega progresiva. | Puedes evaluar una versión Canary y relacionar el consumo con los costes. |
| M13. Recuperación ante desastres y multiclúster | 124–132 | Respaldos, restauraciones, continuidad y administración de varios clústeres. | Puedes medir el tiempo de recuperación y comprobar qué datos recuperaste. |

## Tramo 5. Integrar y demostrar lo aprendido

| Módulo | Episodios | Qué aprenderás | Qué podrás comprobar |
|---|---|---|---|
| M14. Proyecto integrador profesional y operación SRE | 133–139 | Arquitectura de una plataforma de pedidos, entrega automatizada, seguridad, carga y gestión de incidentes. | Puedes defender tu proyecto mediante pruebas y evidencias técnicas. |
| M15. Preparación CKAD y CKA | 140–147 | Estrategias de examen, simulacros independientes y revisión de errores. | Puedes evaluar tu preparación para cada ruta e identificar qué debes repasar. |

El **episodio 147** corresponde al cierre definitivo del curso.

## Cómo encajan las piezas en la aplicación de pedidos

Este diagrama representa la arquitectura que aprenderemos a construir progresivamente. Hoy solamente necesitas reconocer el cliente, la aplicación y la base de datos.

```mermaid
flowchart LR
    N[Cliente / Navegador]
    DNS[DNS]
    G[Gateway]
    S[Service de pedidos]
    P1[Pod de pedidos 1]
    P2[Pod de pedidos 2]
    P3[Pod de pedidos 3]
    B[(Base de datos)]
    V[(Volumen persistente)]
    D[Deployment]
    R[ReplicaSet]
    K[Plano de control]

    N -->|Consulta de nombre| DNS
    DNS -->|Dirección de acceso| N
    N -->|HTTPS| G
    G -->|Ruta HTTPRoute| S
    S -->|HTTP| P1
    S -->|HTTP| P2
    S -->|HTTP| P3
    P1 -->|SQL| B
    P2 -->|SQL| B
    P3 -->|SQL| B
    B -->|Lectura y escritura| V

    K -.->|Reconciliación| D
    D -.->|Administra| R
    R -.->|Administra| P1
    R -.->|Administra| P2
    R -.->|Administra| P3
```

Las líneas continuas representan consultas y comunicaciones de la aplicación. Las discontinuas representan relaciones de administración.

Cada solicitud se dirige a un destino adecuado. Las tres conexiones desde el Service muestran destinos posibles.

### ¿Dónde estudiar cada parte?

| Pregunta | Módulos de referencia |
|---|---|
| ¿Cómo empaqueto mi aplicación? | M2 |
| ¿Quién decide en qué nodo se ejecuta? | M3 |
| ¿Cómo mantengo varias copias disponibles? | M3 y M4 |
| ¿Cómo llega una solicitud del navegador? | M5 |
| ¿Cómo conservo los pedidos? | M6 |
| ¿Cómo mantengo el clúster? | M7 |
| ¿Cómo automatizo una actualización? | M8 |
| ¿Cómo descubro por qué tarda una solicitud? | M9 |
| ¿Cómo restrinjo el acceso? | M10 |
| ¿Cómo llevo la aplicación a la nube? | M11 |
| ¿Cómo controlo capacidad, costes y nuevas versiones? | M12 |
| ¿Cómo recupero el servicio después de un desastre? | M13 |
| ¿Cómo demuestro todas estas habilidades juntas? | M14 |
| ¿Cómo evalúo mi preparación para CKAD o CKA? | M15 |

## Tu primer módulo

| Episodio | Tema | Progreso |
|---|---|---|
| 1 | Bienvenida y hoja de ruta del curso | [ ] |
| 2 | ¿Qué problema real resuelve Kubernetes? | [ ] |
| 3 | Mapa mental del curso y certificaciones CKAD/CKA | [ ] |
| 4 | Glosario visual de Kubernetes | [ ] |
| 5 | Montaje del entorno local en Windows, macOS y Linux | [ ] |
| 6 | Ruta de estudio, calendario y entorno local gratuito | [ ] |
| 7 | Checkpoint de inicio y comprobación del laboratorio | [ ] |

## Referencias oficiales

Para consultar información técnica y requisitos que pueden cambiar, utiliza las fuentes oficiales correspondientes.

- [Documentación de Kubernetes en español](https://kubernetes.io/es/docs/)
- [Conceptos de Kubernetes](https://kubernetes.io/docs/concepts/)
- [Certificación CKAD — Linux Foundation](https://training.linuxfoundation.org/certification/certified-kubernetes-application-developer-ckad/)
- [Certificación CKA — Linux Foundation](https://training.linuxfoundation.org/certification/certified-kubernetes-administrator-cka/)

La preparación del curso y los simulacros sirven para evaluar tus conocimientos. La aprobación de una certificación depende de tu desempeño en el examen correspondiente.
