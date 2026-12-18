# Kubernetes desde cero #1 | Bienvenida y hoja de ruta completa del curso

**ManolitoAprende · Módulo 1 · Episodio 1 de 147**

¡Bienvenido a Kubernetes desde cero! En este primer episodio conocerás el recorrido completo del curso y realizarás tu primera práctica en la terminal.

- **Repositorio oficial del curso:** [github.com/slManuel/kubernetes](https://github.com/slManuel/kubernetes)
- **Carpeta del episodio:** `episodios/01-bienvenida-a-kubernetes-desde-cero-hoj`
- **Material necesario:** este README y una terminal.

Puedes seguir la práctica directamente desde el enlace de GitHub incluido en la descripción del video. No necesitas descargar el repositorio para completar este ejercicio.

## 1. Objetivo

Al finalizar este episodio podrás:

- Explicar con tus propias palabras para qué sirve Kubernetes.
- Reconocer la diferencia entre el estado deseado y el estado observado.
- Identificar los 15 módulos y localizar las habilidades que desarrollarás durante los 147 episodios.
- Ejecutar un comando sencillo y comprobar su resultado.
- Identificar los módulos correspondientes a redes, recuperación ante desastres y proyecto profesional.

## 2. Requisitos

Solo necesitas una computadora con una terminal disponible.

| Sistema operativo | Terminal recomendada | Cómo abrirla |
|---|---|---|
| Windows | PowerShell | Abre Inicio, busca PowerShell y pulsa Enter. |
| macOS | Terminal | Pulsa Command + Espacio, escribe Terminal y pulsa Enter. |
| Linux | Terminal | Busca Terminal en el menú de aplicaciones. |

Para esta práctica todavía no necesitas instalar Kubernetes, Docker, kubectl ni Git. Tampoco necesitas una cuenta de servicios en la nube o permisos de administrador.

## 3. ¿Qué es Kubernetes?

Kubernetes es una plataforma de orquestación de contenedores. Ayuda a coordinar dónde se ejecutan las aplicaciones y a mantener el funcionamiento que hemos definido.

También encontrarás la abreviatura **K8s**. El número 8 representa las ocho letras que existen entre la primera letra y la última de Kubernetes.

```text
K + ubernete + s
K +    8     + s
       K8s
```

### El ejemplo del restaurante

Imagina que administras un restaurante y necesitas tres cocineros trabajando para atender los pedidos.

Si uno abandona su puesto, el encargado detecta que falta una persona y busca un reemplazo.

En Kubernetes podemos expresar una necesidad similar indicando que queremos mantener tres réplicas de una aplicación.

| Momento | Estado deseado | Estado observado | Acción |
|---|---:|---:|---|
| Funcionamiento normal | 3 | 3 | Mantener y observar. |
| Una réplica desaparece | 3 | 2 | Solicitar una réplica de reemplazo. |
| Recuperación completada | 3 | 3 | Continuar observando. |

El proceso de comparar el estado deseado con el observado y actuar para reducir la diferencia se conoce como **reconciliación**.

```text
          Estado deseado
            3 réplicas
                |
                v
         +-------------+
         | Controlador |
         +-------------+
                |
                v
          Estado observado
            2 réplicas
                |
                v
       Solicitar reemplazo
                |
                v
            3 réplicas
```

La recuperación depende de que existan recursos disponibles y de que la aplicación pueda arrancar correctamente. Durante el curso aprenderás a comprobar ambas condiciones.

## 4. Cómo aprenderemos

Seguiremos un método que podrás repetir en cada laboratorio.

1. **Comprender el problema.** Identificar qué necesitamos resolver.
2. **Construir la solución.** Ejecutar comandos o preparar configuraciones.
3. **Verificar el resultado.** Comparar lo obtenido con lo esperado.
4. **Diagnosticar los fallos.** Investigar las causas cuando algo no funciona.

El ejemplo que conectará las distintas capas será una plataforma de pedidos. Un cliente consultará el menú, realizará un pedido y recibirá una confirmación.

```text
Cliente
   |
   v
Entrada de red
   |
   v
Aplicación de pedidos
   |
   v
Base de datos
   |
   v
Confirmación del pedido A-104
```

A medida que avances, aprenderás a desplegar esta aplicación, conectarla, proteger sus datos, observar su funcionamiento y recuperarla ante incidentes.

## 5. Hoja de ruta completa

El curso está organizado en **15 módulos y 147 episodios**, distribuidos en cinco etapas.

### Etapa 1 · Fundamentos — Módulos 1 a 3

| Módulo | Episodios | Tema | Qué aprenderás |
|---|---|---|---|
| 1 | 1–7 | Puerta de entrada a Kubernetes | Comprender el vocabulario, preparar el laboratorio local y comprobar que funciona. |
| 2 | 8–20 | Contenedores, kubectl, Namespaces y Pods | Construir imágenes, ejecutar contenedores, administrar Pods y separar entornos. |
| 3 | 21–28 | Arquitectura, reconciliación y scheduling | Entender el plano de control, los nodos, etcd y la asignación de Pods a las máquinas. |

**Estás aquí:** módulo 1, episodio 1.

### Etapa 2 · Aplicaciones — Módulos 4 a 6

| Módulo | Episodios | Tema | Qué aprenderás |
|---|---|---|---|
| 4 | 29–40 | Workloads y despliegues seguros | Administrar Deployments, réplicas, configuración, CPU, memoria, comprobaciones de salud y actualizaciones. |
| 5 | 41–51 | Redes, Services, Gateway API, DNS y HTTPS | Comunicar aplicaciones y publicar servicios para que los clientes puedan acceder a ellos. |
| 6 | 52–60 | Almacenamiento persistente y StatefulSets | Conservar datos, gestionar volúmenes y recuperar información mediante respaldos. |

### Etapa 3 · Operación — Módulos 7 a 10

| Módulo | Episodios | Tema | Qué aprenderás |
|---|---|---|---|
| 7 | 61–72 | Administración profesional de clústeres | Instalar y mantener clústeres con kubeadm, administrar nodos y proteger el estado de etcd. |
| 8 | 73–82 | Kustomize, Helm, GitOps, CI/CD y operadores | Reutilizar configuraciones, automatizar entregas con Argo CD y desarrollar operadores. |
| 9 | 83–96 | Observabilidad, rendimiento y autoscaling | Investigar problemas mediante métricas, registros y trazas, además de ajustar la capacidad de las aplicaciones. |
| 10 | 97–107 | Seguridad y Zero Trust | Aplicar permisos mínimos, RBAC, políticas de red, protección de secretos y controles de admisión. |

### Etapa 4 · Cloud y continuidad — Módulos 11 a 13

| Módulo | Episodios | Tema | Qué aprenderás |
|---|---|---|---|
| 11 | 108–113 | Kubernetes gestionado con Terraform | Crear, comprobar y destruir infraestructura de laboratorio en AWS EKS y Google GKE. |
| 12 | 114–123 | FinOps, Karpenter e Istio | Analizar el consumo, adaptar la capacidad de los nodos, proteger comunicaciones y realizar entregas canary. |
| 13 | 124–132 | Recuperación ante desastres y multiclúster | Restaurar aplicaciones, medir tiempos de recuperación y conmutar tráfico entre clústeres independientes. |

### Etapa 5 · Consolidación — Módulos 14 y 15

| Módulo | Episodios | Tema | Qué aprenderás |
|---|---|---|---|
| 14 | 133–139 | Proyecto profesional de portfolio y operación SRE | Construir la plataforma de pedidos, automatizar su entrega, realizar pruebas de carga, resolver incidentes y defender su arquitectura. |
| 15 | 140–147 | Preparación CKAD y CKA y cierre profesional | Realizar simulacros independientes, revisar errores, evaluar tu preparación y completar el curso. |

### Puntos de control

Cada punto de control te permitirá comprobar las habilidades adquiridas antes de avanzar.

| Módulo | Episodio | Comprobación principal |
|---|---:|---|
| M1 | 7 | Laboratorio local preparado. |
| M2 | 20 | Administración y recuperación de Pods. |
| M3 | 28 | Diagnóstico de Pods pendientes de asignación. |
| M4 | 40 | Despliegue y recuperación de aplicaciones. |
| M5 | 51 | Publicación de microservicios con DNS y HTTPS. |
| M6 | 60 | Recuperación de una base de datos persistente. |
| M7 | 72 | Instalación, mantenimiento y recuperación con kubeadm. |
| M8 | 82 | Entrega reproducible mediante GitOps. |
| M9 | 96 | Diagnóstico mediante métricas, registros y trazas. |
| M10 | 107 | Seguridad y aislamiento entre equipos. |
| M11 | 113 | Creación y destrucción de infraestructura gestionada. |
| M12 | 123 | Optimización de costes y entrega canary protegida. |
| M13 | 132 | Recuperación ante desastres y continuidad multiclúster. |
| M14 | 139 | Defensa técnica del proyecto profesional. |
| M15 | 146 | Evaluación final de preparación CKAD y CKA. |

### La recta final del curso

El último módulo incluye dos recorridos de preparación independientes.

- **CKAD:** desarrollo, configuración y despliegue de aplicaciones sobre Kubernetes.
- **CKA:** administración, operación y diagnóstico de clústeres Kubernetes.

| Episodio | Contenido |
|---:|---|
| 140 | Estrategia de preparación e inscripción. |
| 141 | Preparación de la terminal de examen. |
| 142 | Simulacro completo CKAD. |
| 143 | Corrección del simulacro CKAD. |
| 144 | Simulacro completo CKA. |
| 145 | Corrección del simulacro CKA. |
| 146 | Evaluación final de preparación. |
| 147 | Cierre definitivo del curso y proyección profesional. |

Consulta siempre las condiciones vigentes de las certificaciones en sus páginas oficiales:

- [Certified Kubernetes Application Developer (CKAD) — CNCF](https://www.cncf.io/training/certification/ckad/)
- [Certified Kubernetes Administrator (CKA) — CNCF](https://www.cncf.io/training/certification/cka/)

## 6. Primera práctica · Ejecuta tu primer comando

### Paso 1. Abre la terminal

Abre PowerShell en Windows o Terminal en macOS o Linux.

Puedes ejecutar el ejercicio desde cualquier carpeta de tu computadora.

### Paso 2. Escribe el comando

Copia exactamente la siguiente línea y pulsa Enter.

```sh
echo "Mi ruta Kubernetes: 15 modulos, 147 episodios"
```

El mismo comando funciona en PowerShell, Bash y Zsh.

### Paso 3. Comprueba el resultado

La terminal debe mostrar exactamente este mensaje:

```text
Mi ruta Kubernetes: 15 modulos, 147 episodios
```

Observa que el mensaje aparece sin las comillas y sin la palabra `echo`.

Para que coincida con el ejemplo del video, se ha escrito `modulos` sin tilde dentro del comando.

### ¿Qué acaba de ocurrir?

| Elemento | Significado |
|---|---|
| `echo` | Instrucción que muestra un texto en la terminal. |
| Espacio después de `echo` | Separa la instrucción del texto que queremos mostrar. |
| Comillas dobles | Delimitan el mensaje que entregamos al comando. |
| Enter | Ejecuta la instrucción. |
| Texto mostrado | Resultado producido por el comando. |

La diferencia entre entrada y salida queda así:

**Entrada que escribes:**

```sh
echo "Mi ruta Kubernetes: 15 modulos, 147 episodios"
```

**Salida que recibes:**

```text
Mi ruta Kubernetes: 15 modulos, 147 episodios
```

`echo` reproduce el texto que recibe. Si escribes una cantidad equivocada, también la mostrará. El comando no consulta el temario ni comprueba automáticamente que los números sean correctos.

Para verificar que conoces el recorrido, utiliza el mapa de este README en el siguiente reto.

## 7. Reto de orientación

Imagina que eres responsable de la plataforma de pedidos del restaurante.

Busca en la hoja de ruta el módulo que corresponde a cada situación y anota sus números en el mismo orden.

| Situación | Tu respuesta |
|---|---|
| 1. Necesitas publicar la aplicación para que los clientes puedan acceder desde su navegador mediante HTTPS. | Módulo ___ |
| 2. El clúster ha sufrido un desastre y necesitas restaurar la aplicación y sus datos. | Módulo ___ |
| 3. Quieres presentar la plataforma de pedidos como proyecto profesional y defender sus decisiones técnicas. | Módulo ___ |

Intenta resolver las tres situaciones antes de desplegar la solución.

<details>
<summary>Mostrar solución del reto</summary>

| Situación | Respuesta | Explicación |
|---|---|---|
| Publicar la aplicación | **Módulo 5** | Aprenderás redes, Services, DNS, Gateway API y HTTPS. |
| Recuperar la aplicación después de un desastre | **Módulo 13** | Practicarás respaldos, restauraciones y continuidad multiclúster. |
| Presentar el proyecto profesional | **Módulo 14** | Construirás la plataforma de pedidos y defenderás su arquitectura. |

La secuencia correcta es:

```text
5, 13, 14
```

</details>

## 8. Comprobación final

Considera completada la práctica cuando puedas marcar las siguientes casillas.

- [ ] Abrí la terminal de mi computadora.
- [ ] Ejecuté el comando `echo` indicado.
- [ ] Obtuve exactamente `Mi ruta Kubernetes: 15 modulos, 147 episodios`.
- [ ] Distingo la instrucción que escribí de la respuesta que recibí.
- [ ] Identifiqué correctamente los módulos 5, 13 y 14, en ese orden.
- [ ] Puedo explicar qué sucede cuando queremos tres réplicas y solamente quedan dos.

**Criterio de éxito de la práctica:** obtener el mensaje esperado en la terminal y resolver correctamente las tres situaciones del reto de orientación.

Como comprobación conceptual adicional, intenta completar esta frase con tus propias palabras:

> Kubernetes sirve para __________. Cuando el estado deseado es de tres réplicas y solo quedan dos, sus controladores __________.

<details>
<summary>Consultar un ejemplo de respuesta</summary>

Kubernetes sirve para coordinar aplicaciones ejecutadas en contenedores. Cuando el estado deseado es de tres réplicas y solo quedan dos, sus controladores detectan la diferencia y solicitan la creación de una réplica de reemplazo.

</details>

## 9. Si algo no funciona

| Problema | Qué revisar |
|---|---|
| La terminal indica que el comando no existe. | Comprueba que escribiste `echo` correctamente y que estás utilizando PowerShell, Bash o Zsh. |
| El mensaje aparece con comillas. | En Windows, comprueba que utilizas PowerShell. El símbolo del sistema clásico, CMD, puede conservar las comillas. |
| La terminal espera que sigas escribiendo. | Es posible que falte una comilla de cierre. Pulsa Ctrl + C y vuelve a introducir el comando completo. |
| El mensaje tiene números o palabras diferentes. | Compara el texto introducido con el comando original. `echo` reproduce lo que escribiste. |
| Las comillas tienen una apariencia curva. | Sustitúyelas por comillas dobles rectas como las del bloque de código. |

## 10. Limpieza del entorno

Puedes cerrar la terminal al terminar.

Durante esta práctica:

- No se han creado archivos de laboratorio.
- No se han instalado programas.
- No se han creado contenedores.
- No se han creado recursos de Kubernetes.
- No se ha aprovisionado infraestructura en la nube.

No necesitas ejecutar ningún comando de eliminación.

## 11. Para reflexionar

- ¿Qué te gustaría ser capaz de construir con Kubernetes?
- ¿Qué parte de la hoja de ruta te resulta más intimidante y por qué?
- Si tu aplicación dejara de recibir pedidos, ¿qué componente revisarías primero y por qué?

Puedes compartir tus respuestas en los comentarios del video.

## 12. Recursos oficiales

- [Repositorio del curso de ManolitoAprende](https://github.com/slManuel/kubernetes)
- [Documentación oficial de Kubernetes en español](https://kubernetes.io/es/docs/)
- [Introducción a Kubernetes](https://kubernetes.io/es/docs/concepts/overview/)
- [Certificaciones oficiales de CNCF](https://www.cncf.io/training/certification/)

---

**Siguiente episodio · #2 — ¿Qué problema real resuelve Kubernetes? (El dolor antes de la solución)**

Descubriremos por qué una aplicación puede funcionar en tu computadora y fallar al ponerla en servicio, y qué problemas aparecen cuando dependemos de reinicios manuales para mantenerla disponible.

**ManolitoAprende · Kubernetes desde cero**
