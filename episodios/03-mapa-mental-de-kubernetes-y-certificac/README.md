# Episodio 3 · Mapa mental de Kubernetes y certificaciones CKAD vs. CKA

**Curso Kubernetes · ManolitoAprende**  
**Módulo 1 · Puerta de Entrada a Kubernetes desde Cero**  
**Progreso del curso · Episodio 3 de 147**

## Objetivos

Al finalizar este episodio podrás:

- Identificar los 15 módulos del curso y sus tres etapas de aprendizaje.
- Distinguir las responsabilidades principales de CKAD y CKA.
- Consultar las condiciones vigentes de ambas certificaciones en la documentación oficial.
- Clasificar correctamente dos situaciones profesionales y obtener `2/2` en la comprobación de Bash.

## Requisitos

- Un navegador con acceso a Internet para consultar la documentación oficial.
- Una terminal Bash para realizar el ejercicio.

Puedes utilizar Bash en Linux, macOS, Git Bash o WSL en Windows.

**Todavía no necesitas instalar Kubernetes, Docker, kubectl ni contratar servicios en la nube.**

## 1. Accede al material del episodio

Abre el [repositorio del curso](https://github.com/slManuel/kubernetes) desde el enlace de la descripción del video y localiza este archivo:

```text
episodios/03-mapa-mental-de-kubernetes-y-certificac/README.md
```

Si prefieres descargar el repositorio y tienes Git instalado, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/03-mapa-mental-de-kubernetes-y-certificac
cat README.md
```

También puedes realizar la práctica copiando directamente el comando desde GitHub.

## 2. Mapa mental completo del curso

El recorrido comprende **15 módulos y exactamente 147 episodios**.

```mermaid
flowchart TD
    K[Kubernetes · 147 episodios]
    K --> F[Prácticas fundamentales · 72 episodios]
    K --> P[Ampliación profesional · 67 episodios]
    K --> C[Certificaciones y cierre · 8 episodios]

    F --> M01[M01 · Entrada · 1–7]
    M01 --> M02[M02 · Contenedores · 8–20]
    M02 --> M03[M03 · Arquitectura · 21–28]
    M03 --> M04[M04 · Aplicaciones · 29–40]
    M04 --> M05[M05 · Redes · 41–51]
    M05 --> M06[M06 · Datos · 52–60]
    M06 --> M07[M07 · Administración · 61–72]

    P --> M08[M08 · Automatización · 73–82]
    M08 --> M09[M09 · Observabilidad · 83–96]
    M09 --> M10[M10 · Seguridad · 97–107]
    M10 --> M11[M11 · Cloud · 108–113]
    M11 --> M12[M12 · FinOps e Istio · 114–123]
    M12 --> M13[M13 · Recuperación · 124–132]
    M13 --> M14[M14 · Proyecto · 133–139]

    C --> M15[M15 · Certificaciones · 140–147]
    M15 --> D[Simulacro CKAD y corrección]
    M15 --> A[Simulacro CKA y corrección]
    D --> E[Evaluación final · 146]
    A --> E
    E --> Z[Cierre definitivo · 147]

    classDef base fill:#cffafe,stroke:#0891b2,color:#164e63
    classDef profesional fill:#fef3c7,stroke:#d97706,color:#78350f
    classDef cierre fill:#f8fafc,stroke:#64748b,color:#0f172a
    class F,M01,M02,M03,M04,M05,M06,M07,D base
    class P,M08,M09,M10,M11,M12,M13,M14,A profesional
    class K,C,M15,E,Z cierre
```

### Etapa 1 · Prácticas fundamentales

**Módulos 1–7 · Episodios 1–72**

| Módulo | Episodios | Contenido y resultado de aprendizaje |
|---|---|---|
| 01 · Puerta de entrada | 1–7 | Comprender el vocabulario y preparar el laboratorio local. **Estás aquí, episodio 3.** |
| 02 · Contenedores, kubectl, Namespaces y Pods | 8–20 | Construir imágenes, ejecutar aplicaciones y recuperar Pods en el espacio correcto. |
| 03 · Arquitectura interna, reconciliación y scheduling | 21–28 | Comprender cómo Kubernetes distribuye las cargas y mantiene el estado deseado. |
| 04 · Workloads, configuración, recursos y despliegues seguros | 29–40 | Configurar aplicaciones, controlar recursos y realizar actualizaciones seguras. |
| 05 · Redes, Services, Gateway API, DNS y HTTPS | 41–51 | Conectar aplicaciones y comprobar el recorrido de las solicitudes. |
| 06 · Almacenamiento persistente, StatefulSets y recuperación | 52–60 | Conservar y recuperar datos cuando se reemplazan los Pods. |
| 07 · Administración con kubeadm, alta disponibilidad y etcd | 61–72 | Instalar, mantener y recuperar clústeres de Kubernetes. |

### Etapa 2 · Ampliación profesional

**Módulos 8–14 · Episodios 73–139**

| Módulo | Episodios | Contenido y resultado de aprendizaje |
|---|---|---|
| 08 · Kustomize, Helm, GitOps, CI/CD y operadores | 73–82 | Automatizar y reproducir la entrega de aplicaciones. |
| 09 · Observabilidad, rendimiento y autoscaling | 83–96 | Diagnosticar problemas mediante métricas, registros y trazas. |
| 10 · Seguridad, Zero Trust, secretos y admisión | 97–107 | Aplicar privilegios mínimos y controlar el acceso a los recursos. |
| 11 · Terraform, AWS EKS y Google GKE | 108–113 | Aprovisionar y destruir infraestructura Kubernetes gestionada. |
| 12 · FinOps, Karpenter, Service Mesh e Istio | 114–123 | Gestionar costes, capacidad, seguridad del tráfico y entregas progresivas. |
| 13 · Disaster Recovery, multiclúster y gobierno de flotas | 124–132 | Recuperar aplicaciones y medir los objetivos de recuperación RTO y RPO. |
| 14 · Proyecto integrador profesional y operación SRE | 133–139 | Construir, proteger, observar y defender una plataforma de pedidos multicapa. |

### Etapa 3 · Preparación oficial y cierre profesional

**Módulo 15 · Episodios 140–147**

| Episodio | Actividad |
|---|---|
| 140 | Inscripción y estrategia oficial para CKAD y CKA. |
| 141 | Preparación de la terminal de examen. |
| 142 | Simulacro completo CKAD. |
| 143 | Corrección del simulacro CKAD y revisión de puntos débiles. |
| 144 | Simulacro completo CKA. |
| 145 | Corrección del simulacro CKA y estrategia de diagnóstico. |
| 146 | Evaluación final de preparación para ambas certificaciones. |
| 147 | Cierre definitivo del curso y orientación profesional. |

### Comprueba el recorrido

| Etapa | Módulos | Episodios | Cantidad |
|---|---|---|---:|
| Prácticas fundamentales | 1–7 | 1–72 | 72 |
| Ampliación profesional | 8–14 | 73–139 | 67 |
| Certificaciones y cierre | 15 | 140–147 | 8 |
| **Total** | **15** | **1–147** | **147** |

**72 + 67 + 8 = 147 episodios.**

El proyecto profesional termina en el episodio 139. El curso continúa hasta el episodio 147.

## 3. CKAD y CKA en un ejemplo cotidiano

Imagina un restaurante que debe seguir atendiendo pedidos durante toda la jornada.

El equipo de cocina prepara las recetas y comprueba la calidad de cada plato. El equipo de mantenimiento garantiza que funcionen los hornos, la electricidad y el suministro de agua.

En Kubernetes, las recetas representan las aplicaciones y el restaurante proporciona la infraestructura necesaria para ejecutarlas.

| Característica | CKAD | CKA |
|---|---|---|
| Nombre completo | Certified Kubernetes Application Developer | Certified Kubernetes Administrator |
| Enfoque | Desarrollo y despliegue de aplicaciones | Administración de clústeres |
| Responsabilidad principal | Configurar, desplegar y comprobar aplicaciones | Instalar, mantener y diagnosticar la plataforma |
| Ejemplo | Actualizar una tienda digital | Recuperar un nodo desconectado |
| Evidencia de éxito | La nueva versión recibe y procesa pedidos | El nodo vuelve a estar operativo y procesa cargas de trabajo |

### Un incidente, dos perspectivas

Son las tres de la madrugada y la tienda ha dejado de recibir pedidos.

- **Escenario de aplicación.** Una actualización introdujo una configuración incorrecta. El diagnóstico comienza revisando la aplicación, su configuración y su despliegue.
- **Escenario de infraestructura.** Varias aplicaciones fallan al mismo tiempo porque un servidor perdió conectividad. El diagnóstico comienza revisando los nodos y la infraestructura del clúster.

Ambos perfiles colaboran. La causa del incidente determina dónde conviene comenzar la investigación.

### ¿Qué módulos conviene reforzar?

| Orientación | Módulos prioritarios |
|---|---|
| CKAD · Aplicaciones | M02, M04, M05 y M06 |
| CKA · Infraestructura | M03, M05, M06 y M07 |
| Diagnóstico y seguridad compartidos | M09 y M10 |
| Preparación específica | M15 |

Esta distribución es una orientación pedagógica del curso. Consulta los contenidos oficiales de cada examen por separado antes de preparar tu certificación.

## 4. Consulta las condiciones oficiales de los exámenes

CKAD y CKA son exámenes prácticos. Tendrás que interpretar instrucciones, trabajar con Kubernetes desde una terminal y comprobar el resultado de tus acciones.

Adopta desde el principio este hábito:

**Leer → Ejecutar → Verificar**

Según la [guía oficial de Linux Foundation](https://docs.linuxfoundation.org/tc-docs/certification/faq-cka-ckad-cks), las condiciones para ambas certificaciones son las siguientes.

| Característica | CKAD | CKA |
|---|---|---|
| Modalidad | Tareas prácticas | Tareas prácticas |
| Duración del examen | 2 horas | 2 horas |
| Puntuación mínima para aprobar | 66 % | 66 % |
| Vigencia de las nuevas certificaciones | 2 años | 2 años |

### Cómo verificar los datos vigentes

1. Abre la [FAQ oficial de Linux Foundation sobre CKA, CKAD y CKS](https://docs.linuxfoundation.org/tc-docs/certification/faq-cka-ckad-cks).
2. Comprueba que el dominio sea `docs.linuxfoundation.org`.
3. Pulsa `Ctrl + F` en Windows o Linux, o `Cmd + F` en macOS.
4. Realiza las siguientes búsquedas de forma individual.

| Texto que debes buscar | Información que debes localizar |
|---|---|
| `How long will the exam take` | Duración de los exámenes, indicada como `2 hours`. |
| `What score is needed` | Puntuación mínima de CKA y CKAD, indicada como `66%` para cada uno. |
| `How long is my certification valid` | Vigencia de las nuevas certificaciones, indicada como `2 years`. |

5. Lee los apartados completos y comprueba si existen condiciones adicionales aplicables a tu caso.
6. Repite la consulta antes de inscribirte o planificar una renovación.

Si las condiciones cambian, utiliza siempre la información vigente publicada por Linux Foundation.

## 5. Práctica de diagnóstico inicial

**Meta observable:** identificar correctamente el perfil principal de dos tareas profesionales y obtener `2/2` en la terminal.

### Caso A

Debes actualizar una aplicación de pedidos a una nueva versión y comprobar que sigue recibiendo y procesando compras correctamente.

¿Qué certificación se relaciona principalmente con esta tarea?

### Caso B

Un nodo del clúster dejó de prestar servicio. Debes investigar el problema, recuperar el servidor y comprobar que vuelve a ejecutar cargas de trabajo.

¿Qué certificación se relaciona principalmente con esta tarea?

Escribe tus respuestas antes de continuar. Utiliza las siglas `CKAD` o `CKA` y conserva el orden de los casos A y B.

### Paso 1. Abre una terminal Bash

Si necesitas iniciar Bash desde tu terminal, ejecuta:

```bash
bash
```

Puedes comprobar que estás utilizando Bash con:

```bash
echo "$BASH_VERSION"
```

**Resultado esperado:** aparece la versión de Bash instalada en tu equipo.

### Paso 2. Ejecuta la comprobación en Bash

Copia el siguiente comando completo en una sola línea y pulsa Enter:

```bash
(read -r a b; [ "$a $b" = "CKAD CKA" ] && echo '2/2' || echo 'Revisa A y B')
```

La terminal quedará esperando tus respuestas. Es el comportamiento esperado.

Escribe las siglas correspondientes al caso A y al caso B, separadas por un espacio, y pulsa Enter.

### Paso 3. Comprueba el resultado correcto

Entrada:

```text
CKAD CKA
```

Salida esperada:

```text
2/2
```

**Interpretación del resultado**

- **Caso A → CKAD.** La tarea consiste en actualizar y comprobar una aplicación.
- **Caso B → CKA.** La tarea consiste en recuperar infraestructura del clúster.

### Paso 4. Comprueba qué ocurre al invertir las respuestas

Vuelve a ejecutar exactamente el mismo comando:

```bash
(read -r a b; [ "$a $b" = "CKAD CKA" ] && echo '2/2' || echo 'Revisa A y B')
```

Introduce las respuestas en orden inverso:

```text
CKA CKAD
```

Salida esperada:

```text
Revisa A y B
```

Revisa el orden y las mayúsculas. Ejecuta nuevamente el comando e introduce `CKAD CKA` para recuperar el resultado `2/2`.

### ¿Cómo funciona el comando?

| Fragmento | Función |
|---|---|
| `(` y `)` | Ejecutan el ejercicio dentro de una subshell temporal. |
| `read -r a b` | Lee las respuestas y las asigna a las variables `a` y `b`. |
| `"$a $b"` | Reúne ambas respuestas respetando su orden. |
| `[ "$a $b" = "CKAD CKA" ]` | Compara las respuestas con la solución esperada. |
| `&& echo '2/2'` | Muestra el resultado satisfactorio cuando la comparación coincide. |
| `\|\| echo 'Revisa A y B'` | Muestra el mensaje de revisión cuando la comparación falla. |

### Resultados de referencia

| Entrada | Salida esperada | Diagnóstico |
|---|---|---|
| `CKAD CKA` | `2/2` | Ambos casos correctamente clasificados. |
| `CKA CKAD` | `Revisa A y B` | Respuestas invertidas. |
| `ckad cka` | `Revisa A y B` | Las mayúsculas no coinciden. |
| `CKAD` | `Revisa A y B` | Falta la segunda respuesta. |

Esta comprobación evalúa tu comprensión inicial de los perfiles. El resultado `2/2` corresponde exclusivamente a este ejercicio conceptual.

## 6. Criterios de éxito

Completa la siguiente lista antes de continuar al episodio siguiente.

- [ ] Identifico los 15 módulos y los 147 episodios del curso.
- [ ] Distingo las prácticas fundamentales de la ampliación profesional.
- [ ] Reconozco que el módulo 15 comprende los episodios 140–147.
- [ ] Puedo explicar la diferencia principal entre CKAD y CKA.
- [ ] Localicé la duración, puntuación mínima y vigencia en la guía oficial.
- [ ] Obtuve `2/2` con las respuestas correctas.
- [ ] Obtuve `Revisa A y B` al invertir las respuestas.
- [ ] Puedo explicar qué evidencia demostraría la recuperación de una aplicación o de un nodo.

## 7. Limpieza del entorno

El comando utiliza una subshell delimitada por paréntesis. Las asignaciones de `a` y `b` quedan dentro de esa subshell y desaparecen cuando termina.

La práctica no crea archivos, contenedores, clústeres ni recursos de nube. No necesitas ejecutar comandos de eliminación.

Si abriste una sesión adicional mediante `bash` en el paso 1, puedes regresar a tu terminal anterior con:

```bash
exit
```

Si descargaste el repositorio, puedes conservarlo para los siguientes episodios.

## 8. Reflexión final

En los próximos laboratorios tendrás que demostrar que el sistema funciona después de cada intervención.

| Acción | Resultado esperado | Evidencia |
|---|---|---|
| Actualizar una tienda | La nueva versión sigue atendiendo clientes. | Una compra de prueba se procesa correctamente. |
| Recuperar un nodo | El servidor vuelve a prestar servicio. | El nodo está operativo y ejecuta cargas de trabajo correctamente. |

Responde estas preguntas para orientar tu aprendizaje:

1. ¿Qué tarea te interesa más, desplegar aplicaciones o recuperar clústeres? ¿Por qué?
2. ¿Qué módulo necesitas reforzar primero?
3. ¿Qué evidencia demostraría que tu aplicación funciona después de actualizarla?

## Recursos oficiales

- [Repositorio del curso Kubernetes · ManolitoAprende](https://github.com/slManuel/kubernetes)
- [Linux Foundation · Preguntas frecuentes de CKA, CKAD y CKS](https://docs.linuxfoundation.org/tc-docs/certification/faq-cka-ckad-cks)
- [CNCF · Certified Kubernetes Application Developer](https://www.cncf.io/training/certification/ckad/)
- [CNCF · Certified Kubernetes Administrator](https://www.cncf.io/training/certification/cka/)

---

**Próximo episodio · 4 · Glosario Visual K8s: De la vida real al código**

Descubriremos quince términos esenciales de Kubernetes mediante analogías cotidianas y su relación con el código.
