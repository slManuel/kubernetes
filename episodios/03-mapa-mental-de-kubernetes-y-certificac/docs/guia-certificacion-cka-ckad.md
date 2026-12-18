# Guía del Plan de Vuelo: Certificaciones CKA y CKAD

Estudiar Kubernetes viendo videos aislados es como intentar obtener una licencia de piloto memorizando nombres de nubes sin leer el manual de vuelo ni conocer la evaluación en simulador.

Esta guía conecta el **mapa del curso (Rama Cian)** con la **evaluación oficial (Rama Ámbar)**.

## 1. Códigos oficiales objetivo

Ambas certificaciones son emitidas por la **Linux Foundation** en conjunto con la **Cloud Native Computing Foundation (CNCF)** y validan habilidades prácticas reales sobre clústeres vivos:

- **CKA — Certified Kubernetes Administrator**
  - Enfoque principal: administración del clúster, arquitectura interna (`Control Plane` y `Worker Nodes`), diagnóstico, redes y recuperación ante fallos.
  - Conexión directa con el curso: **Módulo 1 + Módulo 2 + Módulo 3 + Módulo 4**.

- **CKAD — Certified Kubernetes Application Developer**
  - Enfoque principal: diseño, despliegue, configuración y depuración de aplicaciones y Pods usando la CLI (`kubectl`) y manifiestos YAML, además de exposición de servicios.
  - Conexión directa con el curso: **Módulo 1 + Módulo 2 + Módulo 4** (apoyado en la comprensión del Módulo 3).

## 2. Reglas del examen en simulador (Terminal PSI)

| Parámetro | Valor oficial trabajado en el episodio |
| :--- | :--- |
| **Modalidad** | Práctica en vivo mediante **Terminal PSI** |
| **Cantidad de ejercicios** | **15 a 20 tareas** |
| **Tiempo total** | **2 horas** (aprox. 6 a 8 minutos por tarea) |
| **Puntaje mínimo de aprobado** | **66%** |
| **Coste de examen** | **$395 USD** (referencia en objetivo) / **$445 USD** (tarifa mostrada en el tablero visual) |
| **Validez** | **3 años** (según tablero del episodio; verificar políticas actuales al agendar) |

## 3. Cómo usar los 4 módulos como ruta de vuelo

1. **Módulo 1 — Puerta de Entrada (Sin Jerga):** Aterriza los conceptos, entiende el glosario visual y prepara tu laboratorio local gratuito antes de tocar YAML complejo.
2. **Módulo 2 — Fundamentos Básicos, Pods y CLI:** Domina la creación de Pods reales, la estructura mínima de un YAML y el diagnóstico rápido desde la terminal.
3. **Módulo 3 — Arquitectura Interna del Clúster:** Abre el capó para entender quién programa cada Pod, dónde se almacena el estado del clúster y cómo actuar si falla.
4. **Módulo 4 — Redes y Exposición de Servicios:** Conecta tus cargas de trabajo con usuarios reales mediante `ClusterIP`, `NodePort`, `LoadBalancer` e `Ingress`.
