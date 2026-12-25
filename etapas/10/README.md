# Observabilidad y respuesta a incidentes

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 095 · Objetivos de servicio

**Introducción** · ¿Cómo puede estar todo el clúster en verde mientras los clientes siguen sin poder pagar?

Aprenderás a medir la disponibilidad desde la experiencia del comprador. Si solo vigilas servidores y pods, podrías pasar por alto fallos que impiden completar pedidos.

*Temas relacionados con CKA · CKAD*

- **471** · Elegir indicadores desde la experiencia del comprador
- **472** · Calcular SLO y presupuesto de error
- **473** · Separar saturación, errores, tráfico y latencia
- **474** · Diagnóstico · La infraestructura está sana pero no se completan pagos
- **475** · Laboratorio · Medir pedidos correctos sobre intentos válidos

**Cierre** · Calcularás cuántas compras pueden fallar durante la promoción sin incumplir el objetivo de servicio.

**Evidencia** · Medir pedidos correctos sobre intentos válidos.

## 096 · Prometheus

**Introducción** · ¿Cómo sabes si desaparecieron los errores de compra o simplemente dejaste de recibir mediciones?

Aprenderás a recopilar y consultar métricas de las aplicaciones en Kubernetes. Una ruta de recolección incorrecta puede dejarte sin información durante una avería.

*Temas relacionados con CKA · CKAD*

- **476** · Exponer contadores, gauges e histogramas en la API
- **477** · Configurar descubrimiento y recolección de métricas
- **478** · Calcular tasa de errores y percentiles en PromQL
- **479** · Diagnóstico · Un destino aparece DOWN por puerto o ruta incorrecta
- **480** · Laboratorio · Restaurar la recolección y comparar con el generador de carga

**Cierre** · Compararás los errores registrados por Prometheus con los pedidos enviados durante una prueba de carga.

**Evidencia** · Restaurar la recolección y comparar con el generador de carga.

## 097 · Estado y consumo

**Introducción** · ¿Por qué el panel muestra seis réplicas de la tienda cuando Kubernetes solo tiene tres?

Aprenderás a contrastar el estado de los recursos con su consumo real y las mediciones originales. Contar datos duplicados puede llevarte a calcular mal la capacidad disponible.

*Temas relacionados con CKA · CKAD*

- **481** · Introducir y desplegar kube-state-metrics y distinguirlo de Metrics Server
- **482** · Comparar réplicas deseadas, disponibles y listas
- **483** · Relacionar solicitudes con uso real por nodo
- **484** · Diagnóstico · Una consulta suma dos veces las series de la misma réplica
- **485** · Laboratorio · Contrastar el panel con objetos de la API y muestras originales

**Cierre** · Verificarás cuántas réplicas pueden atender pedidos antes de autorizar otra promoción.

**Evidencia** · Contrastar el panel con objetos de la API y muestras originales.

## 098 · Grafana y alertas

**Introducción** · ¿Por qué nadie recibió el aviso de que los pagos llevaban cinco minutos fallando?

Aprenderás a configurar alertas y comprobar cómo llegan al equipo responsable. Una regla correcta puede resultar inútil si la notificación se dirige al destinatario equivocado.

*Temas relacionados con CKA · CKAD*

- **486** · Construir un panel de campaña con unidades coherentes
- **487** · Preparar Alertmanager y configurar alertas sostenidas y rutas
- **488** · Agrupar incidentes relacionados y definir recuperación
- **489** · Diagnóstico · La alerta se dispara pero no llega al receptor de ensayo
- **490** · Laboratorio · Comprobar notificación inicial y resolución en un buzón local

**Cierre** · Ensayarás el aviso de una caída del servicio de pagos y la confirmación de su recuperación.

**Evidencia** · Comprobar notificación inicial y resolución en un buzón local.

## 099 · Registros centralizados

**Introducción** · ¿Cómo averiguas qué ocurrió con el pedido de Ana si el pod que lo atendió ya desapareció?

Aprenderás a conservar y buscar registros de varios nodos sin exponer datos de pago. Si dependes únicamente del contenedor original, podrías perder las pistas del incidente.

*Temas relacionados con CKA · CKAD*

- **491** · Emitir registros estructurados sin datos de pago
- **492** · Preparar Loki y un agente por nodo que recolecte stdout con metadatos
- **493** · Buscar por pedido, namespace y UID en Loki
- **494** · Diagnóstico · Faltan registros de un nodo tras rotación
- **495** · Laboratorio · Reconstruir la secuencia de una solicitud antes del reinicio

**Cierre** · Reconstruirás los últimos pasos de una compra anterior al reinicio de la aplicación.

**Evidencia** · Reconstruir la secuencia de una solicitud antes del reinicio.

## 100 · Trazas con OpenTelemetry

**Introducción** · ¿Dónde se consumieron los ocho segundos que Ana esperó para recibir la confirmación de su pedido?

Aprenderás a seguir una solicitud entre servicios y medir cada operación. Sin conectar sus etapas, podrías atribuir a la aplicación una demora causada por otra dependencia.

*Temas relacionados con CKA · CKAD*

- **496** · Propagar contexto entre entrada, API y almacenamiento
- **497** · Enviar spans mediante Collector a un visor local
- **498** · Comparar duración propia y tiempo de dependencias
- **499** · Diagnóstico · La traza se corta al entrar en la cola
- **500** · Laboratorio · Seguir un pedido completo e identificar la operación más lenta

**Cierre** · Localizarás la operación más lenta del proceso de compra antes de decidir qué optimizar.

**Evidencia** · Seguir un pedido completo e identificar la operación más lenta.

## 101 · Guardia de Manolito Shop

**Introducción** · ¿Cómo averiguas si los pedidos fallan porque la tienda no encuentra la base de datos o porque esta responde demasiado tarde?

Aprenderás a relacionar los cambios del clúster con los síntomas que experimentan los clientes. Sin esa relación, podrías intervenir en el componente equivocado y prolongar la caída.

*Temas relacionados con CKA · CKAD*

- **501** · Clasificar impacto y definir responsables
- **502** · Alinear eventos, paneles y cambios en una cronología
- **503** · Elegir mitigación reversible y criterio de recuperación
- **504** · Diagnóstico · Separar una caída de DNS de una base de datos lenta
- **505** · Laboratorio · Redactar un informe sin culpabilizar y verificar la acción preventiva

**Cierre** · Durante la próxima promoción, elegirás una medida reversible y comprobarás si los clientes vuelven a comprar.

**Evidencia** · Redactar un informe sin culpabilizar y verificar la acción preventiva.
