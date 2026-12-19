# Episodio 3 · Mapa mental de Kubernetes: 147 episodios y certificaciones CKAD vs. CKA

**Curso:** Kubernetes desde cero · ManolitoAprende  
**Módulo 1:** Puerta de Entrada a Kubernetes desde Cero  
**Ubicación actual:** episodio 3 de 147

¿Qué investigarías si tu tienda dejara de recibir pedidos a las tres de la mañana? ¿La aplicación que acabas de actualizar o el servidor que la ejecuta?

En este episodio aprenderás a distinguir ambas responsabilidades, localizar las competencias que necesitas dentro del curso y comprobar si tu terminal reconoce `kubectl`.

## Objetivos

Al terminar podrás:

- Identificar los 15 módulos y los tres tramos del curso.
- Diferenciar las responsabilidades asociadas a CKAD y CKA.
- Consultar las condiciones oficiales de ambas certificaciones.
- Clasificar tres incidentes y justificar qué evidencia buscarías.
- Comprobar la disponibilidad de `kubectl` sin conectarte a un clúster.

**Meta observable:** clasificar correctamente los tres incidentes, registrar el resultado de la comprobación local y explicar qué queda pendiente de verificar.

## Requisitos

- Un navegador con acceso a Internet para consultar la documentación oficial.
- Una terminal de Windows, macOS o Linux.
- Git únicamente si quieres clonar el repositorio.
- `kubectl` es opcional en este episodio. Si todavía no lo tienes, podrás completar el diagnóstico y repetir la comprobación en el episodio 5.

No necesitas Docker, una cuenta de nube ni un clúster de Kubernetes.

## 1. Accede al material del episodio

Abre el [repositorio de GitHub enlazado en la descripción](https://github.com/slManuel/kubernetes) y busca este archivo:

```text
episodios/03-mapa-mental-de-kubernetes-y-certificac/README.md
```

Si prefieres trabajar con una copia local, ejecuta desde el directorio donde quieras guardar el curso:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/03-mapa-mental-de-kubernetes-y-certificac
```

Si ya tienes el repositorio clonado, abre una terminal en su raíz y ejecuta:

```bash
cd episodios/03-mapa-mental-de-kubernetes-y-certificac
```

**Resultado esperado:** estás en la carpeta del episodio 3 y puedes abrir `README.md` con tu editor.

También puedes realizar toda la práctica leyendo este documento directamente desde GitHub.

## 2. Mapa mental del curso completo

El curso contiene **15 módulos y 147 episodios**, organizados en tres tramos pedagógicos.

```mermaid
flowchart TD
    CURSO["Kubernetes · 147 episodios"]
    CURSO --> BASE["Fundamentos · 72 episodios"]
    BASE --> M01["M01 · Entrada · 1–7 · Estás en el 3"]
    M01 --> M02["M02 · Contenedores y Pods · 8–20"]
    M02 --> M03["M03 · Arquitectura · 21–28"]
    M03 --> M04["M04 · Despliegues · 29–40"]
    M04 --> M05["M05 · Redes · 41–51"]
    M05 --> M06["M06 · Datos · 52–60"]
    M06 --> M07["M07 · Administración · 61–72"]
    M07 --> PROF["Ampliación profesional · 67 episodios"]
    PROF --> M08["M08 · Automatización · 73–82"]
    M08 --> M09["M09 · Observabilidad · 83–96"]
    M09 --> M10["M10 · Seguridad · 97–107"]
    M10 --> M11["M11 · Cloud · 108–113"]
    M11 --> M12["M12 · Costes y tráfico · 114–123"]
    M12 --> M13["M13 · Recuperación · 124–132"]
    M13 --> M14["M14 · Proyecto profesional · 133–139"]
    M14 --> FINAL["Preparación y cierre · 8 episodios"]
    FINAL --> M15["M15 · Certificaciones · 140–147"]
    M15 --> CKAD["CKAD · Aplicaciones"]
    M15 --> CKA["CKA · Administración"]
    CKAD --> EVAL["146 · Evaluación final"]
    CKA --> EVAL
    EVAL --> FIN["147 · Cierre definitivo"]
    style M01 fill:#164e63,color:#ffffff,stroke:#22d3ee,stroke-width:3px
    style CKAD fill:#065f46,color:#ffffff,stroke:#34d399
    style CKA fill:#1e40af,color:#ffffff,stroke:#60a5fa
    style FIN fill:#9a3412,color:#ffffff,stroke:#fb923c
```

### Tramo 1 · Fundamentos técnicos

**Módulos 1 a 7 · Episodios 1–72 · Total de 72 episodios**

| Módulo | Episodios | Cantidad | Competencia que practicarás |
|---|---|---:|---|
| M01 · Puerta de Entrada a Kubernetes desde Cero | 1–7 | 7 | Comprender Kubernetes, preparar el laboratorio y organizar el estudio. |
| M02 · Contenedores, kubectl, Namespaces y Ciclo de Vida de los Pods | 8–20 | 13 | Empaquetar aplicaciones, ejecutar Pods y diagnosticar fallos de arranque. |
| M03 · Arquitectura Interna, Reconciliación y Scheduling | 21–28 | 8 | Entender cómo Kubernetes distribuye el trabajo y mantiene el estado deseado. |
| M04 · Workloads, Configuración, Recursos y Despliegues Seguros | 29–40 | 12 | Actualizar aplicaciones, comprobar su salud y recuperar versiones funcionales. |
| M05 · Redes de Kubernetes, Services, Gateway API, DNS y HTTPS | 41–51 | 11 | Seguir una solicitud desde el cliente hasta la aplicación. |
| M06 · Almacenamiento Persistente, StatefulSets y Recuperación de Datos | 52–60 | 9 | Conservar y recuperar datos después de recrear componentes. |
| M07 · Administración Profesional de Clústeres con kubeadm, Alta Disponibilidad y etcd | 61–72 | 12 | Instalar, mantener y recuperar la infraestructura de Kubernetes. |

### Tramo 2 · Ampliación profesional

**Módulos 8 a 14 · Episodios 73–139 · Total de 67 episodios**

| Módulo | Episodios | Cantidad | Competencia que practicarás |
|---|---|---:|---|
| M08 · Kustomize, Helm, GitOps, CI/CD y Desarrollo de Operadores | 73–82 | 10 | Automatizar configuraciones, entregas y tareas operativas. |
| M09 · Observabilidad, Rendimiento, Autoscaling y Diagnóstico de Producción | 83–96 | 14 | Investigar incidentes mediante métricas, registros y trazas. |
| M10 · Seguridad de Kubernetes, Zero Trust, Secretos y Políticas de Admisión | 97–107 | 11 | Aplicar privilegio mínimo, aislamiento y controles de seguridad. |
| M11 · Kubernetes Gestionado con Terraform, AWS EKS y Google GKE | 108–113 | 6 | Crear, configurar y eliminar infraestructura gestionada. |
| M12 · FinOps, Karpenter, Service Mesh y Entrega Progresiva con Istio | 114–123 | 10 | Controlar costes, capacidad y distribución del tráfico. |
| M13 · Disaster Recovery, Alta Disponibilidad Multiclúster y Gobierno de Flotas | 124–132 | 9 | Restaurar aplicaciones y mantener la continuidad del servicio. |
| M14 · Proyecto Integrador Profesional de Portfolio y Operación SRE | 133–139 | 7 | Construir, operar y defender una plataforma de pedidos multicapa. |

### Tramo 3 · Certificaciones y cierre

**Módulo 15 · Episodios 140–147 · Total de 8 episodios**

El módulo 15 corresponde a Preparación Oficial CKAD y CKA, Simulacros Independientes y Cierre Profesional.

| Episodio | Actividad |
|---:|---|
| 140 | Inscripción y estrategia oficial para CKAD y CKA. |
| 141 | Preparación de la terminal de examen. |
| 142 | Simulacro completo CKAD. |
| 143 | Corrección del simulacro CKAD. |
| 144 | Simulacro completo CKA. |
| 145 | Corrección del simulacro CKA. |
| 146 | Evaluación final de preparación. |
| 147 | Cierre definitivo del curso. |

### Comprueba el mapa

Puedes verificar las cantidades restando el primer episodio de cada tramo al último y sumando uno, porque ambos extremos están incluidos.

```text
Fundamentos                72 -   1 + 1 = 72
Ampliación profesional     139 -  73 + 1 = 67
Certificaciones y cierre   147 - 140 + 1 =  8

Total                       72 + 67 + 8 = 147 episodios
```

Los contenidos profesionales, como Terraform, FinOps o recuperación multiclúster, amplían tu experiencia. Para determinar qué competencias se evalúan en cada certificación, consulta siempre sus objetivos oficiales vigentes.

## 3. CKAD vs. CKA

Imagina que administramos una tienda. Un equipo prepara los pedidos y otro mantiene los servidores, la electricidad y los accesos necesarios para trabajar. Ambos contribuyen a que el cliente reciba su compra.

| Aspecto | CKAD | CKA |
|---|---|---|
| Nombre completo | Certified Kubernetes Application Developer | Certified Kubernetes Administrator |
| Enfoque principal | Desarrollo y despliegue de aplicaciones | Administración de clústeres |
| Responsabilidad habitual | Conseguir que la aplicación se ejecute correctamente | Mantener operativa la plataforma |
| Ejemplo | Corregir la configuración de `pedidos:v2` | Recuperar un servidor que dejó de responder |
| Evidencia inicial | Configuración, registros y estado de la aplicación | Estado de los nodos, conectividad y componentes del clúster |
| Módulos especialmente relacionados | M02, M04 y M05 | M03, M05 y M07 |

### Ejemplo compartido · Pedido 1042

El cliente intenta consultar sus pedidos mediante `GET /pedidos`.

```mermaid
flowchart LR
    C["Cliente"] -->|HTTPS| G["Gateway"]
    G -->|HTTP| S["Service"]
    S --> P["Pod de pedidos"]
    P --> D["Base de datos"]
    D --> V["Volumen persistente"]
    N["Servidor de Kubernetes"] -.->|Ejecuta| P
```

Este recorrido simplificado permite formular tres hipótesis:

- Si `pedidos:v2` tiene una configuración incorrecta, investigarás principalmente la aplicación.
- Si el servidor pierde comunicación y varias aplicaciones dejan de funcionar, investigarás principalmente la infraestructura.
- Si el cliente recibe `HTTP 503`, necesitarás comprobar la ruta de comunicación y la disponibilidad de la aplicación antes de atribuir una causa.

Las redes y el diagnóstico son competencias compartidas. Puedes comenzar por los fundamentos y decidir después qué certificación se adapta mejor a tu trabajo.

## 4. Consulta las condiciones oficiales del examen

CKAD y CKA son exámenes prácticos. Debes resolver tareas utilizando una terminal de Linux en un entorno de evaluación en línea con supervisión remota mediante cámara, audio y pantalla compartida.

| Característica | CKAD | CKA |
|---|---|---|
| Modalidad | Práctica | Práctica |
| Duración del examen | 2 horas (120 minutos) | 2 horas (120 minutos) |
| Puntuación mínima de aprobación | 66 % | 66 % |
| Vigencia de una certificación nueva | 2 años | 2 años |

La duración del examen indica el tiempo disponible para resolver las tareas. La vigencia indica durante cuánto tiempo permanece válida la certificación obtenida.

Fuente oficial: [Preguntas frecuentes de Linux Foundation para CKA, CKAD y CKS](https://docs.linuxfoundation.org/tc-docs/certification/faq-cka-ckad-cks).

### Verificación paso a paso

1. Abre la [guía oficial de preguntas frecuentes](https://docs.linuxfoundation.org/tc-docs/certification/faq-cka-ckad-cks).
2. Comprueba que el dominio sea `docs.linuxfoundation.org`.
3. Abre el buscador del navegador con `Ctrl + F` en Windows o Linux, o `Cmd + F` en macOS.
4. Busca las siguientes expresiones en inglés, una por una.

| Texto que debes buscar | Qué debes comprobar |
|---|---|
| `2 hours` | Tiempo disponible para completar CKA y CKAD. |
| `66%` | Puntuación mínima indicada individualmente para CKA y CKAD. |
| `2 years` | Vigencia aplicable a las certificaciones nuevas. |

5. Lee el contexto de cada coincidencia. La página también contiene información sobre CKS y condiciones históricas de certificaciones anteriores.
6. Consulta las [instrucciones y recomendaciones oficiales para candidatos](https://docs.linuxfoundation.org/tc-docs/certification/tips-cka-and-ckad).
7. Antes de inscribirte, revisa los recursos permitidos, las instrucciones del entorno de examen y los objetivos de tu certificación.

**Resultado esperado:** puedes localizar y distinguir los tres datos sin depender de una captura del video.

Si la documentación cambia, utiliza las condiciones oficiales vigentes.

### Objetivos oficiales de cada certificación

- [CKAD · Certified Kubernetes Application Developer](https://www.cncf.io/training/certification/ckad/)
- [CKA · Certified Kubernetes Administrator](https://www.cncf.io/training/certification/cka/)
- [Currículos oficiales publicados por CNCF](https://github.com/cncf/curriculum)

Compara estos objetivos con el mapa del curso para organizar tu preparación.

## 5. Ejercicio de diagnóstico

Son las 03:00 y el pedido 1042 no puede completarse. Tu objetivo es decidir por dónde comenzar la investigación.

Para cada caso, selecciona una opción:

- **Aplicación**
- **Infraestructura**
- **Ambas**

Anota también qué evidencia solicitarías antes de tomar medidas. Los siguientes incidentes son ejemplos didácticos propios.

### Caso 1 · Una versión defectuosa

Acabas de sustituir `pedidos:v1` por `pedidos:v2`.

- La aplicación de pedidos deja de arrancar.
- Las demás aplicaciones continúan funcionando.
- Los servidores permanecen disponibles.

¿Dónde empezarías a investigar? ¿Qué compararías entre las dos versiones?

### Caso 2 · Un servidor sin respuesta

Varias aplicaciones dejan de funcionar simultáneamente.

- Todas se ejecutaban en el mismo servidor.
- El servidor ha perdido comunicación.
- Las aplicaciones alojadas en otros servidores siguen disponibles.

¿Qué componente investigarías primero? ¿Qué evidencia confirmaría tu hipótesis?

### Caso 3 · El cliente recibe un error

El cliente intenta consultar sus pedidos y obtiene esta respuesta ilustrativa:

```http
HTTP/1.1 503 Service Unavailable
```

Todavía desconoces el estado de la aplicación y de la infraestructura.

¿Puedes concluir que se cayó el servidor? ¿Qué dos partes del recorrido comprobarías?

### Registra tus respuestas

Copia esta tabla en tus notas y complétala antes de consultar la solución.

| Caso | Clasificación | Evidencia que buscaría | Módulo que consultaría |
|---|---|---|---|
| 1. Nueva versión | | | |
| 2. Servidor sin respuesta | | | |
| 3. HTTP 503 | | | |

<details>
<summary><strong>Mostrar solución razonada de los tres casos</strong></summary>

### Caso 1 · Aplicación

La primera investigación corresponde a la aplicación porque el fallo aparece después de actualizar únicamente el sistema de pedidos.

Buscaría diferencias de configuración entre `pedidos:v1` y `pedidos:v2`, además de los registros de arranque de la nueva versión.

Un registro ilustrativo podría mostrar:

```text
ERROR: missing configuration
```

Ese mensaje orientaría la investigación hacia una configuración ausente.

**Competencia relacionada:** CKAD.  
**Módulos recomendados:** M02 y M04.

### Caso 2 · Infraestructura

Las aplicaciones afectadas comparten un servidor que perdió comunicación. Esa coincidencia justifica comenzar por el estado del nodo.

Comprobaría su disponibilidad, conectividad y estado dentro del clúster. Un estado como `NotReady` sería una evidencia relevante que requeriría investigar la causa.

**Competencia relacionada:** CKA.  
**Módulos recomendados:** M03 y M07.

### Caso 3 · Ambas

El código HTTP 503 indica que el servicio no está disponible para atender la solicitud. Por sí solo, ese código no identifica el componente responsable.

Investigaría dos recorridos:

1. La configuración de entrada y la comunicación entre el Gateway, el Service y sus destinos.
2. La disponibilidad de la aplicación de pedidos, su estado y sus registros.

Una aplicación sin instancias disponibles o un problema de enrutamiento podrían explicar el síntoma. Se necesita evidencia para distinguirlos.

**Competencias relacionadas:** CKAD y CKA.  
**Módulos recomendados:** M05 y M09.

### Resultado esperado

| Caso | Clasificación correcta |
|---|---|
| 1 | Aplicación |
| 2 | Infraestructura |
| 3 | Ambas |

**Criterio de éxito:** tres clasificaciones correctas y al menos una evidencia pertinente por caso. En el tercero debes considerar tanto la ruta de comunicación como la disponibilidad de la aplicación.

</details>

## 6. Comprobación del cliente local

Esta es la única comprobación técnica de Kubernetes que necesitas ejecutar en este episodio.

### Paso 1 · Abre tu terminal

Puedes utilizar PowerShell, una terminal de macOS o una terminal de Linux.

### Paso 2 · Ejecuta el comando

```bash
kubectl version --client
```

| Parte del comando | Significado |
|---|---|
| `kubectl` | Programa de línea de comandos de Kubernetes. |
| `version` | Operación que consulta información de versión. |
| `--client` | Limita la consulta al cliente local. |

### Paso 3 · Interpreta el resultado

#### Resultado A · Cliente disponible

Ejemplo ilustrativo de salida:

```text
Client Version: v1.34.0
```

El número de versión puede ser diferente. También pueden aparecer líneas adicionales.

Si el comando termina correctamente y aparece una línea que comienza por `Client Version`, tu terminal encontró el ejecutable y pudo consultar su versión.

Anota en tus resultados:

```text
Estado de kubectl: disponible
Versión observada: copia aquí tu versión real
```

#### Resultado B · Comando no encontrado

Ejemplo en Bash:

```text
bash: kubectl: command not found
```

En PowerShell o en otras terminales, el texto del error puede variar.

Las dos primeras posibilidades que debes considerar son:

- `kubectl` todavía no está instalado.
- El directorio que contiene el ejecutable no está incluido en la variable `PATH` de tu terminal.

Registra el resultado sin asumir cuál de las dos posibilidades es la causa.

```text
Estado de kubectl: pendiente de instalación o revisión de PATH
Próxima comprobación: episodio 5
```

Si aparece otro error, conserva el mensaje exacto para revisarlo durante el montaje del entorno.

Puedes continuar el curso aunque todavía no tengas disponible el cliente.

### Paso 4 · Comprueba que entiendes el alcance

| Comprobación | ¿La realiza `kubectl version --client`? |
|---|---|
| Localizar y ejecutar `kubectl` desde la terminal | Sí, si el comando funciona |
| Consultar la versión del cliente local | Sí |
| Confirmar que existe un clúster operativo | No |
| Comprobar la conexión con el servidor de la API | No |
| Validar credenciales de acceso | No |
| Verificar permisos sobre recursos del clúster | No |
| Crear o modificar recursos de Kubernetes | No |

**Pregunta de control:** si aparece `Client Version`, ¿puedes afirmar que ya tienes acceso a un clúster?

<details>
<summary>Mostrar respuesta</summary>

No. Únicamente has demostrado que puedes ejecutar el cliente local y consultar su versión. La conectividad, las credenciales, los permisos y el estado del clúster siguen pendientes de comprobación.

</details>

Referencia técnica: [Documentación oficial de kubectl version](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_version/).

## 7. Registro final de la práctica

Copia y completa esta ficha en tus notas personales.

```text
EPISODIO 03 — DIAGNÓSTICO INICIAL

Mapa del curso
Total de módulos:
Total de episodios:
Episodios de fundamentos:
Episodios de ampliación profesional:
Episodios de certificaciones y cierre:

Certificaciones
CKAD se orienta a:
CKA se orienta a:
Duración de cada examen:
Puntuación mínima de cada examen:
Vigencia de una certificación nueva:
Fuente oficial consultada:

Diagnóstico
Caso 1:
Evidencia:
Caso 2:
Evidencia:
Caso 3:
Evidencia:
Clasificaciones correctas: __ / 3

Terminal
Estado de kubectl:
Versión o mensaje observado:
Qué demuestra el comando:
Qué queda pendiente de comprobar:

Ruta personal
Certificación que más se acerca a mi objetivo:
Primer módulo que practicaría para investigar una caída:
Motivo:
```

### Lista de comprobación

- [ ] Puedo explicar cómo se distribuyen los 147 episodios entre los 15 módulos.
- [ ] He comprobado que 72 + 67 + 8 = 147.
- [ ] Sé distinguir las responsabilidades de CKAD y CKA.
- [ ] He localizado `2 hours`, `66%` y `2 years` en la documentación oficial.
- [ ] He clasificado correctamente los tres incidentes.
- [ ] He justificado qué evidencia buscaría en cada caso.
- [ ] He registrado si `kubectl` está disponible o pendiente de instalación o revisión.
- [ ] Entiendo por qué consultar la versión local no demuestra acceso a un clúster.

**Práctica completada:** puedes marcar el episodio como terminado cuando cumplas estos criterios, incluso si la instalación de `kubectl` sigue pendiente para el episodio 5.

## 8. Limpieza del entorno

La comprobación de este episodio únicamente consulta información local.

| Recurso | Cantidad creada por la práctica |
|---|---:|
| Clústeres | 0 |
| Namespaces | 0 |
| Pods | 0 |
| Servicios | 0 |
| Recursos de nube | 0 |

No necesitas ejecutar comandos de eliminación. Si clonaste el repositorio, puedes conservar la copia local para los siguientes episodios.

## 9. Preguntas para reflexionar

1. ¿Qué tarea de tu trabajo actual o futuro te acercaría más a CKAD o a CKA?
2. ¿Qué módulo practicarías primero para investigar una caída de tu aplicación y por qué?
3. ¿Qué demuestra realmente `kubectl version --client` y qué queda pendiente de comprobar?

## Próximo episodio

**Episodio 4 · Glosario Visual K8s: De la vida real al código.**

Conectaremos el recorrido de este mapa con quince términos esenciales de Kubernetes mediante ejemplos de la vida cotidiana.
