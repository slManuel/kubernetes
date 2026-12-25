# Observabilidad y respuesta a incidentes

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 095 · Objetivos de servicio

- **471** · Elegir indicadores desde la experiencia del comprador
- **472** · Calcular SLO y presupuesto de error
- **473** · Separar saturación, errores, tráfico y latencia
- **474** · Diagnóstico · La infraestructura está sana pero no se completan pagos
- **475** · Laboratorio · Medir pedidos correctos sobre intentos válidos

**Evidencia** · Medir pedidos correctos sobre intentos válidos.

## 096 · Prometheus

- **476** · Exponer contadores, gauges e histogramas en la API
- **477** · Configurar descubrimiento y recolección de métricas
- **478** · Calcular tasa de errores y percentiles en PromQL
- **479** · Diagnóstico · Un destino aparece DOWN por puerto o ruta incorrecta
- **480** · Laboratorio · Restaurar la recolección y comparar con el generador de carga

**Evidencia** · Restaurar la recolección y comparar con el generador de carga.

## 097 · Estado y consumo

- **481** · Introducir y desplegar kube-state-metrics y distinguirlo de Metrics Server
- **482** · Comparar réplicas deseadas, disponibles y listas
- **483** · Relacionar solicitudes con uso real por nodo
- **484** · Diagnóstico · Una consulta suma dos veces las series de la misma réplica
- **485** · Laboratorio · Contrastar el panel con objetos de la API y muestras originales

**Evidencia** · Contrastar el panel con objetos de la API y muestras originales.

## 098 · Grafana y alertas

- **486** · Construir un panel de campaña con unidades coherentes
- **487** · Preparar Alertmanager y configurar alertas sostenidas y rutas
- **488** · Agrupar incidentes relacionados y definir recuperación
- **489** · Diagnóstico · La alerta se dispara pero no llega al receptor de ensayo
- **490** · Laboratorio · Comprobar notificación inicial y resolución en un buzón local

**Evidencia** · Comprobar notificación inicial y resolución en un buzón local.

## 099 · Registros centralizados

- **491** · Emitir registros estructurados sin datos de pago
- **492** · Preparar Loki y un agente por nodo que recolecte stdout con metadatos
- **493** · Buscar por pedido, namespace y UID en Loki
- **494** · Diagnóstico · Faltan registros de un nodo tras rotación
- **495** · Laboratorio · Reconstruir la secuencia de una solicitud antes del reinicio

**Evidencia** · Reconstruir la secuencia de una solicitud antes del reinicio.

## 100 · Trazas con OpenTelemetry

- **496** · Propagar contexto entre entrada, API y almacenamiento
- **497** · Enviar spans mediante Collector a un visor local
- **498** · Comparar duración propia y tiempo de dependencias
- **499** · Diagnóstico · La traza se corta al entrar en la cola
- **500** · Laboratorio · Seguir un pedido completo e identificar la operación más lenta

**Evidencia** · Seguir un pedido completo e identificar la operación más lenta.

## 101 · Guardia de Manolito Shop

- **501** · Clasificar impacto y definir responsables
- **502** · Alinear eventos, paneles y cambios en una cronología
- **503** · Elegir mitigación reversible y criterio de recuperación
- **504** · Diagnóstico · Separar una caída de DNS de una base de datos lenta
- **505** · Laboratorio · Redactar un informe sin culpabilizar y verificar la acción preventiva

**Evidencia** · Redactar un informe sin culpabilizar y verificar la acción preventiva.
