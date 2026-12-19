# Práctica 01 — El recorrido del pedido P-008

[Volver al README](README.md) · [Consultar la hoja de ruta](hoja-de-ruta.md)

**Objetivo:** dibujar y explicar cómo un cliente envía un pedido, cómo lo procesa una aplicación y dónde se conserva la información.

**Material:** papel y lápiz o una copia editable de esta hoja.

**Entorno:** práctica conceptual sin instalaciones ni recursos de infraestructura.

## Parte 1. Dibuja la arquitectura

Copia los tres elementos siguientes en tu hoja. Deja espacio suficiente entre ellos para dibujar flechas en ambas direcciones.

```text
+------------------+     +------------------+     +------------------+
|                  |     |                  |     |                  |
|     CLIENTE      |     |    APLICACIÓN    |     |  BASE DE DATOS   |
|    Navegador     |     |    de pedidos    |     |                  |
|                  |     |                  |     |                  |
+------------------+     +------------------+     +------------------+
```

El identificador de tu pedido es **P-008**. Utiliza exactamente el mismo identificador durante toda la actividad.

### Instrucciones

- [ ] Dibuja una flecha del cliente a la aplicación con la etiqueta `Solicitud HTTPS — P-008`.
- [ ] Dibuja una flecha de la aplicación a la base de datos con la etiqueta `Guardar P-008`.
- [ ] Escribe `P-008` dentro de la base de datos para representar el registro guardado.
- [ ] Añade `Almacenamiento persistente` debajo de la base de datos.
- [ ] Después de confirmar la escritura, dibuja una flecha de la aplicación al cliente con la etiqueta `Pedido confirmado — P-008`.

## Parte 2. Explica cada conexión

Completa la tabla utilizando tus propias palabras.

| Pregunta | Tu respuesta |
|---|---|
| ¿Quién inicia la solicitud? | ______________________________ |
| ¿Qué elemento procesa el pedido? | ______________________________ |
| ¿Por dónde viaja la solicitud? | ______________________________ |
| ¿Qué elemento guarda el registro? | ______________________________ |
| ¿Cuándo debe confirmarse el pedido al cliente? | ______________________________ |
| ¿Qué identificador debe recibir el cliente? | ______________________________ |

## Parte 3. Sustituye una copia de la aplicación

Imagina que la aplicación deja de responder después de haber confirmado el pedido.

1. Tacha la aplicación original.
2. Dibuja una aplicación nueva en el mismo lugar.
3. Mantén intactos el cliente, la base de datos y el almacenamiento persistente.
4. Dibuja una solicitud para consultar `P-008`.
5. Representa cómo la nueva aplicación consulta la base de datos.
6. Escribe el identificador que debería regresar al navegador.

| Comprobación conceptual | Antes del reemplazo | Después del reemplazo |
|---|---|---|
| Copia de la aplicación | Original | Nueva |
| Identificador del pedido almacenado | P-008 | __________ |
| Identificador devuelto al cliente al consultar | P-008 | __________ |

¿Qué elemento debía conservarse para que la nueva aplicación pudiera recuperar el pedido?

____________________________________________________________

¿Qué ocurriría si el pedido solamente existiera en la memoria de la aplicación original?

____________________________________________________________

## Parte 4. Relaciona tu dibujo con los módulos

Consulta la [hoja de ruta](hoja-de-ruta.md) y completa la última columna.

| Necesidad | Parte del dibujo | Módulo o módulos |
|---|---|---|
| Ejecutar y mantener la aplicación | Aplicación de pedidos | __________ |
| Comunicar al cliente con la aplicación | Flechas de solicitud y respuesta | __________ |
| Conservar la información | Base de datos y almacenamiento | __________ |

## Parte 5. Comprueba tu resultado

Antes de abrir las respuestas, intenta explicar el recorrido completo sin leer las instrucciones.

<details>
<summary>Mostrar dibujo de referencia y respuestas</summary>

```text
[Cliente] ---- Solicitud HTTPS: P-008 ----> [Aplicación]

[Aplicación] ---- Guardar P-008 ---------> [Base de datos]
                                                 |
                                                 v
                                      [Almacenamiento persistente]

[Cliente] <--- Pedido confirmado: P-008 --- [Aplicación]
```

La aplicación devuelve la confirmación después de recibir la confirmación de escritura de la base de datos.

### Respuestas de la parte 2

1. El cliente inicia la solicitud desde el navegador.
2. La aplicación procesa el pedido.
3. La solicitud viaja por la red mediante HTTPS hasta la entrada de la aplicación.
4. La base de datos guarda el registro en almacenamiento persistente.
5. El cliente recibe la confirmación después de guardar correctamente el pedido.
6. El identificador devuelto es `P-008`.

### Respuestas de la parte 3

El identificador almacenado y el identificador recuperado deben seguir siendo `P-008`.

La nueva aplicación necesita acceso a la base de datos que conserva el registro. Si el pedido existiera únicamente en la memoria de la aplicación original, se perdería al terminar ese proceso.

El almacenamiento persistente y los respaldos independientes cumplen funciones diferentes. En próximos módulos aprenderás a comprobar ambos mediante prácticas reales.

### Respuestas de la parte 4

- Ejecutar y mantener la aplicación — M2, M3 y M4.
- Comunicar al cliente con la aplicación — M5.
- Conservar la información — M6.

</details>

## Evaluación del episodio

Asigna un punto por cada explicación correcta.

| Comprobación | Puntos posibles | Tu puntuación |
|---|---:|---:|
| Explico dónde se procesa P-008 e identifico M2–M4. | 1 | ___ |
| Explico cómo llega la solicitud e identifico M5. | 1 | ___ |
| Explico dónde permanece el pedido e identifico M6. | 1 | ___ |
| **Total** | **3** | **___** |

**Criterio de éxito:** obtienes 3 de 3 puntos y utilizas el mismo identificador `P-008` durante todo el recorrido.

## Reflexión personal

### 1. ¿Qué aplicación te gustaría aprender a desplegar con Kubernetes?

____________________________________________________________

____________________________________________________________

### 2. Si tu aplicación deja de responder, ¿qué revisarías primero y por qué?

Puedes comenzar por la red, la aplicación o los datos. Explica qué evidencia buscarías para decidir si el problema está en esa parte.

____________________________________________________________

____________________________________________________________

### 3. ¿Qué habilidad de los 15 módulos quieres demostrar al finalizar el curso?

____________________________________________________________

____________________________________________________________

## Limpieza y cierre

No se han creado recursos de Kubernetes ni servicios en la nube. Guarda tu dibujo y tus respuestas como primera evidencia de aprendizaje.

Cuando llegues al proyecto profesional del módulo 14, compara este dibujo con la plataforma de pedidos que hayas construido.
