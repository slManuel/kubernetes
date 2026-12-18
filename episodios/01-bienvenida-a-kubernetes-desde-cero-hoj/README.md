# Kubernetes desde cero #1 | Bienvenida y hoja de ruta del curso completo

**ManolitoAprende · Módulo 1 · Episodio 1 de 79**

¡Bienvenido al curso de Kubernetes desde cero! Durante 12 módulos construiremos una tienda en línea y aprenderemos a mantenerla funcionando, incluso cuando alguna de sus partes falle.

Nuestra primera pregunta será muy sencilla: ¿qué debería ocurrir si una de las máquinas que ejecuta nuestra aplicación se apaga?

> Este episodio incluye una práctica en papel. No necesitas instalar Kubernetes ni ejecutar comandos.

## Objetivos

Al finalizar este episodio podrás:

- Explicar con tus propias palabras para qué sirve Kubernetes.
- Distinguir el estado deseado del estado actual de una aplicación.
- Identificar las piezas principales de nuestra tienda en línea.
- Explicar qué debería suceder cuando desaparece una copia de la aplicación.
- Reconocer la diferencia entre tener varias copias de una aplicación y disponer de un respaldo de sus datos.
- Conocer la hoja de ruta completa del curso.

## 1. Preparación

### Requisitos

- Una hoja de papel o una libreta digital.
- Un lápiz o una herramienta de dibujo.
- Ningún conocimiento previo de Kubernetes.

Para este episodio no necesitas una terminal, Docker, `kubectl`, un clúster ni una cuenta en la nube.

### ¿Qué es Kubernetes?

Imagina un restaurante con varios cocineros. Cuando una estación deja de funcionar, el encargado intenta redistribuir el trabajo entre las estaciones disponibles.

Kubernetes desempeña una función parecida con nuestras aplicaciones. Le indicamos qué condiciones queremos mantener y trabaja para alcanzar ese resultado.

Por ejemplo, podemos indicar que queremos mantener dos copias de nuestra tienda funcionando.

| Concepto | Significado | Ejemplo |
|---|---|---|
| Estado deseado | Lo que queremos mantener | 2 copias funcionando |
| Estado actual | Lo que existe en este momento | 1 copia funcionando |
| Diferencia | Lo que falta para alcanzar la meta | 1 copia |
| Recuperación | El intento de alcanzar nuevamente la meta | Crear una copia de reemplazo y esperar a que esté lista |

La recuperación requiere una configuración adecuada y recursos disponibles. Puede tardar y también puede fallar. Por eso aprenderemos a comprobar el resultado.

## 2. Hoja de ruta del curso

Recorreremos **12 módulos y 79 episodios**, organizados en cuatro capas de aprendizaje.

### Capa 1 · Fundamentos

| Módulo | Tema | ¿Qué aprenderemos? |
|---|---|---|
| 01 | Introducción | El problema que resuelve Kubernetes, vocabulario, certificaciones, entorno local y rutina de estudio. |
| 02 | Primera aplicación | Contenedores, Pods, uso de `kubectl` y diagnóstico de problemas de arranque. |
| 03 | Arquitectura | Clústeres, plano de control, nodos de trabajo y distribución de aplicaciones. |

### Capa 2 · Aplicación

| Módulo | Tema | ¿Qué aprenderemos? |
|---|---|---|
| 04 | Redes | Direcciones estables mediante Service, acceso externo, Ingress y recorrido de las solicitudes. |
| 05 | Datos | Almacenamiento persistente y conservación de información al sustituir Pods. |
| 06 | Despliegues | Deployment, actualizaciones progresivas, configuración, información sensible, salud y escalabilidad. |

### Capa 3 · Operación

| Módulo | Tema | ¿Qué aprenderemos? |
|---|---|---|
| 07 | Observabilidad | Métricas, registros y eventos para investigar problemas. |
| 08 | Seguridad | Permisos, control de acceso y comunicación entre componentes. |
| 09 | Automatización | Helm, GitOps, operadores y Kubernetes gestionado en AWS EKS y Google Cloud GKE. |

### Capa 4 · Integración y continuidad

| Módulo | Tema | ¿Qué aprenderemos? |
|---|---|---|
| 10 | Proyecto integrador | Aplicación de varias capas, pruebas de demanda, diagnóstico y retos de preparación para CKAD y CKA. |
| 11 | Optimización | Costes con FinOps, capacidad de nodos con Karpenter y distribución de tráfico con Istio. |
| 12 | Recuperación | Respaldos y restauraciones con Velero, arquitecturas multiclúster y evaluación final en el episodio 79. |

### ¿Dónde estamos ahora?

El primer módulo seguirá este recorrido:

- [x] Bienvenida y hoja de ruta.
- [ ] El problema real que queremos resolver.
- [ ] Mapa de Kubernetes y certificaciones.
- [ ] Glosario inicial.
- [ ] Preparación del entorno local.
- [ ] Ruta de estudio.

## 3. El proyecto que construiremos

Durante el curso utilizaremos una tienda en línea con tres componentes principales.

| Componente | Responsabilidad |
|---|---|
| Página web | Mostrar productos y permitir que los clientes realicen compras. |
| Procesamiento de pedidos | Recibir y gestionar las compras. |
| Datos | Conservar los pedidos y permitir su consulta posterior. |

Cada módulo incorporará nuevas capacidades a esta misma aplicación.

Nuestro método de aprendizaje tendrá cuatro pasos:

1. **Entender** el problema mediante un ejemplo cotidiano.
2. **Ubicar** la solución dentro del diagrama de la tienda.
3. **Construir** la solución paso a paso.
4. **Comprobar** el resultado y buscar evidencias cuando algo falle.

## 4. Ejecución de la práctica

### Paso 1. Dibuja la arquitectura inicial

Toma tu hoja y dibuja los siguientes elementos:

1. Un cliente que quiere realizar una compra.
2. Una entrada que recibe las solicitudes del cliente.
3. Una primera copia de la tienda en la máquina A.
4. Una segunda copia de la tienda en la máquina B.
5. Un almacenamiento de pedidos independiente de ambas copias.

Une los elementos con flechas y escribe **Meta: 2 copias** en la parte superior.

Puedes utilizar este esquema como referencia:

```text
                    META: 2 COPIAS

                       Cliente
                          |
                          v
                       Entrada
                          |
              +-----------+-----------+
              |                       |
              v                       v
        +-----------+           +-----------+
        | Máquina A |           | Máquina B |
        | Tienda 1  |           | Tienda 2  |
        +-----------+           +-----------+
              |                       |
              +-----------+-----------+
                          |
                          v
                 +-----------------+
                 | Almacenamiento  |
                 | de pedidos      |
                 +-----------------+

              Copias listas: 2 de 2
```

Este dibujo representa la idea general. Más adelante aprenderemos qué recursos de Kubernetes necesitamos para implementar cada parte.

### Paso 2. Simula una compra

1. Dibuja una solicitud que sale del cliente y llega a la entrada.
2. Dirige la solicitud hacia la primera copia de la tienda.
3. Sigue el recorrido hasta el almacenamiento.
4. Escribe `Pedido 104` dentro del almacenamiento.
5. Marca el pedido como confirmado.

Antes de continuar, comprueba que el pedido está dibujado fuera de las dos máquinas que ejecutan la tienda.

### Paso 3. Simula un fallo

Tacha la segunda copia de la tienda y su conexión con la entrada.

Mantén sin cambios la primera copia, el almacenamiento y la meta de dos copias.

```text
                    META: 2 COPIAS

                       Cliente
                          |
                          v
                       Entrada
                          |
              +-----------+           X
              |                       X
              v                       X
        +-----------+           +-----------+
        | Máquina A |           | Máquina B |
        | Tienda 1  |           |  FALLÓ    |
        +-----------+           +-----------+
              |
              +-----------+
                          |
                          v
                 +-----------------+
                 | Almacenamiento  |
                 | Pedido 104      |
                 +-----------------+

              Copias listas: 1 de 2
```

### Paso 4. Predice qué debería ocurrir

Antes de consultar la solución, responde en tu libreta:

1. ¿A qué copia deberían llegar las nuevas solicitudes de los clientes?
2. ¿Qué debería ocurrir con el pedido 104 que ya habíamos guardado?
3. ¿Cuántas copias queremos mantener?
4. ¿Cuántas copias están disponibles después del fallo?
5. ¿Qué debería intentar hacer Kubernetes para recuperar la cantidad deseada?
6. ¿Cómo comprobarías que la recuperación terminó correctamente?

Detente aquí y explica tus respuestas en voz alta.

## 5. Resultado esperado y verificación

Comprueba cada resultado por separado utilizando tu dibujo.

### Comprobación 1. Los clientes pueden seguir utilizando la tienda

La entrada debe dejar de enviar nuevas solicitudes al destino que ya no está disponible y dirigirlas a la copia que sigue funcionando.

```text
Cliente → Entrada → Tienda 1
```

**Resultado esperado:** existe un recorrido disponible desde el cliente hasta la copia sana, suponiendo que la entrada detecta correctamente los destinos disponibles y que la copia restante tiene capacidad suficiente.

Esto no garantiza que todas las solicitudes que estaban en curso durante el fallo terminen correctamente.

### Comprobación 2. El pedido permanece guardado

El pedido 104 debe permanecer en el almacenamiento independiente y poder consultarse desde la copia disponible.

```text
Tienda 1 → Almacenamiento → Pedido 104
```

**Resultado esperado:** la desaparición de una copia de la aplicación no elimina el pedido que ya se había guardado correctamente en el almacenamiento persistente.

### Comprobación 3. Se intenta recuperar la segunda copia

Kubernetes compara la cantidad deseada con la situación actual. Si hemos configurado la recuperación y existen recursos suficientes, intentará crear una copia de reemplazo.

Dibuja la nueva copia en una máquina con capacidad disponible y representa su preparación mediante esta secuencia:

```text
Pendiente → Iniciando → Lista
```

| Momento | Copias deseadas | Copias listas |
|---|---:|---:|
| Funcionamiento inicial | 2 | 2 |
| Después del fallo | 2 | 1 |
| Reemplazo pendiente | 2 | 1 |
| Reemplazo iniciando | 2 | 1 |
| Reemplazo listo | 2 | 2 |

**Resultado esperado:** la tienda vuelve a tener dos copias listas para atender solicitudes, siempre que el reemplazo consiga iniciarse y superar sus comprobaciones de disponibilidad.

Una copia que todavía está arrancando no debe contarse como preparada para atender clientes.

### Lista de verificación

Marca cada casilla cuando puedas demostrarla en tu dibujo.

- [ ] Dibujé un cliente y una entrada de solicitudes.
- [ ] Dibujé dos copias de la tienda en máquinas diferentes.
- [ ] Escribí la meta de dos copias.
- [ ] Guardé el pedido 104 fuera de las copias de la aplicación.
- [ ] Simulé el fallo de una copia.
- [ ] Identifiqué que queda una copia disponible de las dos deseadas.
- [ ] Mostré el recorrido de una nueva solicitud hacia la copia sana.
- [ ] Comprobé que el pedido 104 permanece guardado.
- [ ] Dibujé el proceso de reemplazo hasta recuperar dos copias listas.
- [ ] Puedo explicar por qué la recuperación podría demorarse o fallar.

## 6. Una diferencia importante: réplicas y respaldos

Una réplica es otra copia de una aplicación. Un respaldo permite recuperar información guardada anteriormente.

Imagina que ambas copias de nuestra tienda utilizan el mismo almacenamiento y alguien elimina accidentalmente el pedido 104. Tener dos copias de la aplicación no recuperará automáticamente ese pedido.

| Situación | Capacidad que necesitamos |
|---|---|
| Una copia de la tienda deja de funcionar | Otra copia disponible y un mecanismo de recuperación. |
| Se reemplaza una copia de la tienda | Almacenamiento persistente independiente de su ciclo de vida. |
| Se eliminan datos accidentalmente | Un respaldo adecuado y un procedimiento de restauración comprobado. |

**Réplicas ≠ respaldo.** Estudiaremos la recuperación de información en el módulo 12.

## 7. Limpieza

Esta práctica no crea recursos informáticos ni genera costes. No hay comandos de limpieza que ejecutar.

Conserva tu dibujo y tus respuestas. Podrás compararlos con la arquitectura que construiremos durante los siguientes módulos.

## 8. Cómo utilizar los próximos laboratorios

Encontrarás los materiales del curso en el [repositorio oficial de Kubernetes de ManolitoAprende](https://github.com/slManuel/kubernetes).

Cuando comiencen los laboratorios técnicos, abre el README del episodio correspondiente y sigue este orden:

1. **Preparación:** revisa los requisitos y configura el entorno.
2. **Ejecución:** realiza los pasos y ejecuta los comandos indicados.
3. **Resultado esperado:** compara las salidas obtenidas con las evidencias descritas.
4. **Limpieza:** elimina los recursos temporales que hayas creado.

Si algo falla, investiga qué ocurrió antes de modificar la configuración al azar.

## 9. Preguntas para cerrar el episodio

- ¿Qué aplicación te gustaría aprender a desplegar con Kubernetes?
- Si una de tus dos copias desaparece, ¿qué esperarías que hiciera Kubernetes y cómo lo comprobarías?
- ¿Qué módulo te interesa más y qué problema concreto quieres resolver con él?

## Próximo episodio

En el episodio 2 descubriremos por qué una aplicación que funciona correctamente en tu computadora puede presentar problemas cuando la publicas en otra máquina.

Primero entenderemos el problema y después estudiaremos la solución.

¡Nos vemos en la siguiente clase!
