# Kubernetes desde cero #1 | Bienvenida y hoja de ruta de los 15 módulos

**Curso de Kubernetes por ManolitoAprende**

- Módulo 1 — Puerta de Entrada a Kubernetes desde Cero
- Episodio 1 de 147
- Modalidad — Práctica conceptual sin instalaciones
- Repositorio oficial — [slManuel/kubernetes](https://github.com/slManuel/kubernetes)

## 1. Objetivo

Al terminar esta clase podrás dibujar el recorrido de un pedido desde el navegador de un cliente hasta su almacenamiento en una base de datos. También podrás identificar qué módulos del curso te enseñarán a construir y comprobar cada parte.

Aprenderás a responder tres preguntas fundamentales.

1. ¿Dónde se ejecuta nuestra aplicación?
2. ¿Cómo llega hasta ella la solicitud de un cliente?
3. ¿Dónde permanece la información cuando reemplazamos la aplicación?

## 2. Preparación

Para esta primera práctica necesitas únicamente papel y lápiz. También puedes utilizar un editor de texto o una herramienta de dibujo que ya tengas instalada.

No necesitas instalar Docker, Kubernetes, kubectl ni crear una cuenta en la nube. Prepararemos el entorno local en el episodio 5.

### Material del episodio

Desde el enlace de la descripción del video, abre el [repositorio oficial del curso](https://github.com/slManuel/kubernetes) y entra en la carpeta `episodios/01-bienvenida-a-kubernetes-desde-cero-hoj`.

| Archivo | Propósito |
|---|---|
| [README.md](README.md) | Explicación y práctica guiada del episodio. |
| [hoja-de-ruta.md](hoja-de-ruta.md) | Mapa de los 15 módulos y los 147 episodios. |
| [practica.md](practica.md) | Hoja de trabajo para completar y comprobar tu dibujo. |

Puedes consultar todos los archivos directamente desde GitHub.

### Descarga opcional con Git

Si ya tienes Git instalado y quieres conservar una copia local, ejecuta estos comandos desde una carpeta donde todavía no exista un directorio llamado `kubernetes`.

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/01-bienvenida-a-kubernetes-desde-cero-hoj
git ls-files -- .
```

El listado debe incluir los tres archivos de este episodio.

```text
README.md
hoja-de-ruta.md
practica.md
```

Si prefieres trabajar en papel, continúa directamente con la siguiente sección.

## 3. El problema que vamos a resolver

Imagina que desarrollaste una aplicación para recibir pedidos. Todo funciona correctamente hasta que llegan muchos clientes al mismo tiempo y uno de tus servidores deja de responder.

¿Cómo mantienes abierto tu negocio?

Kubernetes permite declarar cómo queremos que se ejecuten nuestras aplicaciones y utiliza mecanismos de control para acercar el estado real al estado deseado.

Piensa en una cocina que necesita tres cocineros durante el almuerzo. Si uno se retira, el encargado busca un reemplazo.

| Situación | Copias deseadas | Copias disponibles |
|---|---:|---:|
| Funcionamiento normal | 3 | 3 |
| Una copia deja de estar disponible | 3 | 2 |
| Se prepara un reemplazo | 3 | 2 |
| El reemplazo queda preparado | 3 | 3 |

Este proceso de observar y corregir diferencias se conoce como **reconciliación**. La recuperación requiere tiempo, recursos disponibles y una configuración adecuada.

Estudiaremos este comportamiento en los módulos 3 y 4.

## 4. Las tres capas de nuestra aplicación

Antes de aprender los comandos, vamos a entender qué queremos construir.

```mermaid
flowchart LR
    C[Cliente / Navegador]
    A[Aplicación de pedidos]
    B[(Base de datos)]
    V[(Almacenamiento persistente)]

    C -->|Solicitud HTTPS| A
    A -->|Guardar pedido| B
    B -->|Escritura| V
    A -->|Pedido confirmado| C
```

| Capa | Función | Módulos |
|---|---|---|
| Ejecutar | Ejecutar la aplicación dentro de contenedores y Pods sobre los nodos del clúster. | M2, M3 y M4 |
| Comunicar | Conducir las solicitudes del cliente hasta una copia preparada de la aplicación. | M5 |
| Guardar | Conservar los pedidos mediante una base de datos con almacenamiento persistente. | M6 |

Un Pod es una unidad de ejecución de Kubernetes que agrupa uno o varios contenedores relacionados. Un nodo es una máquina que aporta recursos para ejecutar los Pods.

El plano de control coordina el clúster. Las solicitudes de los clientes siguen el recorrido de red configurado para la aplicación.

Consulta la [hoja de ruta completa](hoja-de-ruta.md) para conocer las demás capas del curso.

## 5. Ejecución de la práctica — El pedido P-008

Abre [practica.md](practica.md) o prepara una hoja en blanco. Esta actividad se realiza sin comandos de terminal.

### Paso 1. Dibuja los participantes

Dibuja tres elementos, de izquierda a derecha.

```text
[ Cliente / Navegador ]     [ Aplicación ]     [ Base de datos ]
```

### Paso 2. Envía el pedido

Traza una flecha desde el navegador hacia la aplicación y escribe `Solicitud HTTPS — P-008`.

El cliente quiere registrar el pedido número ocho.

### Paso 3. Guarda la información

Traza una flecha desde la aplicación hacia la base de datos y escribe `Guardar P-008`.

Debajo de la base de datos escribe `Almacenamiento persistente`.

### Paso 4. Confirma la operación

Una vez que la base de datos confirma que se guardó el pedido, dibuja una flecha desde la aplicación hacia el navegador con el texto `Pedido confirmado — P-008`.

### Paso 5. Compara tu dibujo

```mermaid
sequenceDiagram
    participant C as Cliente / Navegador
    participant A as Aplicación
    participant B as Base de datos
    C->>A: Solicitud HTTPS — P-008
    A->>B: Guardar P-008
    B-->>A: Escritura confirmada — P-008
    A-->>C: Pedido confirmado — P-008
```

La respuesta de la base de datos representa la confirmación interna de escritura que permite a la aplicación comunicar el resultado al cliente.

### Paso 6. Simula el reemplazo de la aplicación

1. Tacha únicamente el dibujo de la aplicación.
2. Dibuja una nueva copia en su lugar.
3. Conserva la base de datos y su almacenamiento persistente.
4. Imagina que el cliente consulta nuevamente el pedido `P-008`.
5. Traza el recorrido de lectura hasta la base de datos y el regreso de la respuesta.

**Resultado esperado:** la nueva copia de la aplicación puede consultar el mismo pedido `P-008` si mantiene acceso a la base de datos que conserva el registro.

Esta es una simulación en papel. La comprobación con una base de datos real llegará en el módulo 6.

## 6. Verificación

Responde las siguientes preguntas sin consultar el dibujo de referencia.

| Pregunta | Respuesta esperada | Módulo |
|---|---|---|
| ¿Dónde se procesa P-008? | En la aplicación, que se ejecutará dentro de un contenedor en un Pod sobre un nodo. | M2–M4 |
| ¿Cómo llega P-008 desde el cliente? | Mediante una solicitud por la red, utilizando HTTPS hasta la entrada de la aplicación. | M5 |
| ¿Dónde debe permanecer P-008 después de reemplazar la aplicación? | En la base de datos respaldada por almacenamiento persistente. | M6 |

### Criterio de éxito

- [ ] Identifico dónde se ejecuta y procesa la aplicación.
- [ ] Explico el recorrido de la solicitud y de su confirmación.
- [ ] Explico por qué el pedido puede permanecer después de reemplazar la aplicación.

**Meta alcanzada: 3 de 3 comprobaciones**, manteniendo el identificador `P-008` en la solicitud, el registro y la respuesta.

Si alguna respuesta todavía no está clara, vuelve a dibujar únicamente esa conexión y explica su propósito con tus propias palabras.

## 7. Dos hábitos que aplicaremos durante el curso

### Comprobar el entorno antes de modificar recursos

Antes de realizar cambios aprenderemos a comprobar el contexto de Kubernetes, el clúster y el Namespace seleccionados. Así evitaremos ejecutar una práctica en el entorno equivocado.

### Comprobar que los datos se pueden recuperar

El almacenamiento persistente permite conservar información más allá del ciclo de vida de un Pod. También necesitaremos respaldos independientes y pruebas de restauración para afrontar pérdidas de datos.

Una aplicación que responde correctamente hoy todavía puede tener respaldos que nunca se han probado.

## 8. Cómo utilizaremos los laboratorios del curso

Cuando un episodio incluya una práctica técnica, comienza por su README y sigue este orden.

1. **Objetivo.** Identifica qué debes ser capaz de demostrar.
2. **Preparación.** Revisa las herramientas y el entorno necesario.
3. **Ejecución.** Realiza los pasos indicados y comprende cada comando.
4. **Verificación.** Compara el resultado observado con el esperado.
5. **Limpieza.** Retira los recursos del ejercicio y comprueba el estado final.

## 9. Limpieza

Esta práctica no crea contenedores, Pods, clústeres, volúmenes ni recursos en la nube.

No hay comandos de limpieza de infraestructura que ejecutar. Conserva tu dibujo para compararlo con la arquitectura que construiremos más adelante.

Si descargaste el repositorio, puedes mantener la copia local para los próximos episodios. La descarga únicamente ocupa espacio en tu computadora.

## 10. Tu objetivo personal

Antes de continuar, responde estas tres preguntas en tu [hoja de práctica](practica.md).

1. ¿Qué aplicación te gustaría aprender a desplegar con Kubernetes?
2. Si tu aplicación deja de responder, ¿qué parte del recorrido revisarías primero y por qué?
3. ¿Qué habilidad de los 15 módulos te gustaría demostrar al terminar el curso?

## Siguiente episodio

**Episodio 2 — ¿Qué problema real resuelve Kubernetes? (El dolor antes de la solución)**

Descubriremos por qué una aplicación puede funcionar en tu computadora y fallar en un servidor, y cómo surge la necesidad de automatizar su operación.

Síguenos para más contenido como este.
