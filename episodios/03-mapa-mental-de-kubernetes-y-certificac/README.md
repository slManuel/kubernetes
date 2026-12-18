# Episodio 03: Mapa Mental de Kubernetes y Certificación Oficial CKA / CKAD

Repositorio del curso **Kubernetes** (`slManuel/kubernetes`) — **Módulo 1: Puerta de Entrada a Kubernetes (Sin Jerga)**.

## Objetivos del episodio

- Evitar estudiar Kubernetes con tutoriales sueltos y comandos sin contexto mediante un **mapa mental completo**.
- Comprender la estructura progresiva de los **4 módulos del curso** (rama cian): desde la puerta de entrada sin jerga hasta redes y exposición de servicios.
- Conocer las reglas y datos clave de las certificaciones oficiales **CKA** y **CKAD** de la Linux Foundation y la Cloud Native Computing Foundation (CNCF) (rama ámbar).
- Comparar tu ruta de estudio con un **plan de vuelo**: el mapa del curso como ruta aérea y la certificación como la lista de maniobras evaluadas en cabina.

## Requisitos

- `git` para clonar el repositorio.
- Terminal compatible con `bash` (Linux, macOS o WSL2 en Windows) para ejecutar el script de verificación del episodio.
- Opcional: cualquier visor compatible con Mermaid (GitHub, VS Code con extensión Markdown Preview Mermaid Support o [mermaid.live](https://mermaid.live)) para renderizar el diagrama.

> **Nota:** En este episodio todavía no necesitas tener Docker ni Kubernetes instalado; el montaje paso a paso del laboratorio local gratuito se prepara al cierre del Módulo 1.

## Mapa Mental del Curso y Certificación (Cian / Ámbar)

```mermaid
flowchart LR
  Centro(("Plan de Vuelo Kubernetes"))

  subgraph Curso["Rama Cian: Ruta del Curso"]
    direction TB
    M1["Módulo 1: Puerta de Entrada (Sin Jerga)"]
    M2["Módulo 2: Fundamentos Básicos, Pods y CLI"]
    M3["Módulo 3: Arquitectura Interna del Clúster"]
    M4["Módulo 4: Redes y Exposición de Servicios"]
    M1 --> M2 --> M3 --> M4
  end

  subgraph Cert["Rama Ámbar: Certificación Oficial LF y CNCF"]
    direction TB
    C1["Códigos: CKA y CKAD"]
    C2["Formato: Práctico en Terminal PSI"]
    C3["Alcance: 15-20 Tareas"]
    C4["Duración: 2 Horas"]
    C5["Nota de aprobado: 66%"]
    C6["Coste: $395 USD a $445 USD y Validez 3 años"]
  end

  Centro --> M1
  Centro --> C1

  classDef cian fill:#083344,stroke:#22d3ee,stroke-width:2px,color:#ecfeff
  classDef ambar fill:#451a03,stroke:#f59e0b,stroke-width:2px,color:#fef3c7
  classDef hub fill:#0f172a,stroke:#e2e8f0,stroke-width:2px,color:#f8fafc

  class Centro hub
  class M1,M2,M3,M4 cian
  class C1,C2,C3,C4,C5,C6 ambar
```

## Resumen de Módulos vs. Certificación Oficial

### Rama Cian — Los 4 Módulos del Curso

| Módulo | Nombre | Qué resuelve |
| :--- | :--- | :--- |
| **Módulo 1** | Puerta de Entrada a Kubernetes (Sin Jerga) | Problema real, mapa mental, glosario visual y montaje gratuito del laboratorio local. |
| **Módulo 2** | Fundamentos Básicos, Pods y CLI | Lanzar tus primeros Pods reales, entender YAML básico y diagnosticar fallos desde la terminal. |
| **Módulo 3** | Arquitectura Interna del Clúster | Control Plane y Worker Nodes: quién programa los Pods, dónde se guarda su estado y cómo rescatar el clúster. |
| **Módulo 4** | Redes y Exposición de Servicios | Cómo llegan los usuarios a tus aplicaciones mediante `ClusterIP`, `NodePort`, `LoadBalancer` e `Ingress`. |

### Rama Ámbar — Ficha Técnica Oficial (CKA / CKAD)

| Dato oficial | Detalle |
| :--- | :--- |
| **Entidad emisora** | Linux Foundation (LF) y Cloud Native Computing Foundation (CNCF) |
| **Códigos oficiales** | `CKA` (Certified Kubernetes Administrator) y `CKAD` (Certified Kubernetes Application Developer) |
| **Formato del examen** | 100% práctico en entorno **Terminal PSI** |
| **Número de preguntas / tareas** | **15 a 20 tareas** prácticas |
| **Duración** | **2 horas** (120 minutos) |
| **Nota de aprobado** | **66%** |
| **Coste de referencia** | **$395 USD** (base del curso) / **$445 USD** (tarifa actualizada en el tablero visual) |
| **Vigencia** | **3 años** (según tablero del episodio; confirmar condiciones vigentes en Linux Foundation al inscribirte) |

## Archivos del episodio

- `README.md`: Guía principal del episodio, mapa mental y pasos de verificación.
- `docs/mapa-mental.mmd`: Código fuente del diagrama Mermaid en tema cian y ámbar.
- `docs/guia-certificacion-cka-ckad.md`: Plan de vuelo detallado comparando CKA vs. CKAD y su conexión con los 4 módulos.
- `scripts/verificar-ruta.sh`: Script en Bash que valida los archivos del episodio, imprime el tablero cian/ámbar en terminal e inspecciona herramientas base (`git`, `docker`, `kubectl`).

## Pasos para usar este episodio

1. Clona el repositorio y entra en la carpeta del episodio:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/03-mapa-mental-de-kubernetes-y-certificac
```

2. Revisa la guía detallada de certificación:

```bash
cat docs/guia-certificacion-cka-ckad.md
```

3. Da permisos de ejecución al script de verificación y ejecútalo:

```bash
chmod +x scripts/verificar-ruta.sh
./scripts/verificar-ruta.sh
```

## Verificación esperada

Al ejecutar `./scripts/verificar-ruta.sh`, deberías ver una salida similar a la siguiente:

```text
============================================================
  EPISODIO 03: MAPA MENTAL DE KUBERNETES Y CKA / CKAD
============================================================
[OK] Archivo encontrado: README.md
[OK] Archivo encontrado: docs/mapa-mental.mmd
[OK] Archivo encontrado: docs/guia-certificacion-cka-ckad.md

--- RAMA CIAN: 4 MODULOS PROGRESIVOS ---
  1. Modulo 1: Puerta de Entrada a Kubernetes (Sin Jerga)
  2. Modulo 2: Fundamentos Basicos, Pods y CLI
  3. Modulo 3: Arquitectura Interna del Cluster
  4. Modulo 4: Redes y Exposicion de Servicios

--- RAMA AMBAR: CERTIFICACION OFICIAL ---
  * Codigos: CKA / CKAD (Linux Foundation + CNCF)
  * Formato: Practico en Terminal PSI (15-20 Tareas)
  * Duracion: 2 Horas | Aprobado: 66%
  * Coste: $395 USD - $445 USD | Validez: 3 anos

--- ESTADO DE HERRAMIENTAS PARA PROXIMOS EPISODIOS ---
  * git     : ...
  * docker  : ...
  * kubectl : ...

Verificacion del Episodio 03 completada.
```
