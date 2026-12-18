# Hoja de Ruta Completa del Curso: Kubernetes desde Cero

Este curso está diseñado para llevarte desde cero absoluto hasta entender cómo orquestar contenedores con criterio profesional, paso a paso y sin miedo.

## El corazón del mapa: El Modelo Declarativo

Todo lo que aprenderás en los cuatro módulos gira en torno a un principio clave de Kubernetes: **su modelo declarativo basado en objetos persistentes en la API**.

En lugar de dar órdenes manuales paso a paso cada vez que algo falla, tú declaras el **estado deseado** que quieres mantener vivo y el sistema trabaja continuamente para sostenerlo.

## Mapa de los 4 Módulos

```mermaid
flowchart LR
    M1["Modulo 1: Puerta de Entrada (Sin Jerga)"] --> M2["Modulo 2: Pods y kubectl"]
    M2 --> M3["Modulo 3: Control Plane y Nodes"]
    M3 --> M4["Modulo 4: Redes e Ingress"]
    M4 --> CERT["Base solida hacia CKAD y CKA"]
```

### 1. Módulo 1: Puerta de Entrada a Kubernetes (Sin Jerga)
- **Objetivo:** Limpiar el terreno y armar tu caja de herramientas antes de levantar el edificio.
- **Qué veremos:**
  - El problema real que existía antes de los orquestadores de contenedores.
  - Glosario visual de la vida diaria al código.
  - Instalación paso a paso de un laboratorio local gratuito en Windows, macOS o Linux.
- **Por qué importa:** Construye tu vocabulario y tu taller local para que el resto del curso sea práctica real y no teoría memorizada.

### 2. Módulo 2: Fundamentos Básicos y Objetos Primarios (`Pods` y `kubectl`)
- **Objetivo:** Interactuar con el clúster y ejecutar tus primeras cargas de trabajo.
- **Qué veremos:**
  - El **Pod**: la unidad mínima en la que Kubernetes empaqueta y ejecuta tus contenedores.
  - **`kubectl`**: la herramienta oficial de línea de comandos para comunicarte con la API del clúster.

### 3. Módulo 3: Arquitectura Interna (`Control Plane` y `Nodes`)
- **Objetivo:** Entender qué ocurre por debajo cuando envías una declaración al clúster.
- **Qué veremos:**
  - Cómo se coordinan el **Control Plane** (el cerebro/director) y los **Nodes** (donde corren las aplicaciones).

### 4. Módulo 4: Redes y Exposición (`Services` e `Ingress`)
- **Objetivo:** Conectar tus aplicaciones entre sí y hacia el exterior de forma confiable.
- **Qué veremos:**
  - Comunicación interna y publicación de tráfico con **Services** e **Ingress**.
  - Proyección del conocimiento adquirido hacia certificaciones oficiales como **CKAD** y **CKA**.
