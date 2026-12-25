# Escalabilidad y alta disponibilidad

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 077 · Capacidad por nodo

**Introducción** · ¿Cómo aprovecharías dos espacios de 400 MiB si la próxima réplica necesita 500 MiB en un mismo nodo?

Kubernetes reserva recursos por nodo. Los 400 MiB de cada máquina siguen disponibles para cargas más pequeñas, pero el planificador no puede sumarlos para alojar un solo pod.

*Temas relacionados con CKA · CKAD*

- **381** · Restar reservas del sistema a la capacidad física
- **382** · Comparar uso instantáneo y solicitudes ya asignadas
- **383** · Dos nodos con 400 MiB disponibles y un pod con request de 500 MiB
- **384** · Diagnóstico · FailedScheduling por memoria fragmentada entre nodos
- **385** · Laboratorio · Alojar 200 MiB en un nodo y liberar 200 en el otro para admitir el pod de 500

**Cierre** · Compararás dos opciones para la promoción, redistribuir cargas pequeñas o agregar un nodo con capacidad suficiente.

**Evidencia** · Alojar 200 MiB en un nodo y liberar 200 en el otro para admitir el pod de 500.

## 078 · Prioridad y presión

**Introducción** · ¿Por qué un pod de pedidos con prioridad alta sigue esperando mientras otros continúan funcionando?

La prioridad influye en la asignación de pods, pero no garantiza que encuentren espacio. Confundirla con las reglas de desalojo dificulta explicar qué ocurre cuando falta memoria.

*Temas relacionados con CKA · CKAD*

- **386** · Clasificar Guaranteed, Burstable y BestEffort
- **387** · Distinguir prioridad de planificación y clase QoS
- **388** · Seguir preemption y desalojo por presión del nodo
- **389** · Diagnóstico · Un pod prioritario sigue sin caber tras evaluar víctimas
- **390** · Laboratorio · Comparar eventos del scheduler y kubelet sin afectar otras cargas

**Cierre** · Distinguirás por qué una réplica quedó pendiente y otra fue desalojada durante la promoción.

**Evidencia** · Comparar eventos del scheduler y kubelet sin afectar otras cargas.

## 079 · Afinidad y taints

**Introducción** · ¿Por qué la tienda no utiliza el nodo reservado para ella aunque tiene recursos suficientes?

Las tolerancias permiten acceder a ciertos nodos y la afinidad orienta la selección. Si las reglas se contradicen, Kubernetes puede quedarse sin destinos válidos.

*Temas relacionados con CKA · CKAD*

- **391** · Elegir nodos con nodeSelector y afinidad
- **392** · Distinguir requisitos estrictos de preferencias
- **393** · Separar taints, tolerations y atracción efectiva
- **394** · Diagnóstico · Ningún nodo cumple a la vez afinidad y tolerancias
- **395** · Laboratorio · Corregir la regla y verificar el reparto obtenido

**Cierre** · Configurarás las réplicas de pedidos para que utilicen los servidores reservados.

**Evidencia** · Corregir la regla y verificar el reparto obtenido.

## 080 · Distribución y continuidad

**Introducción** · ¿Cómo puede una sola máquina averiada dejar fuera de servicio dos réplicas de la tienda?

Kubernetes puede alojar varias réplicas en una misma máquina. Si desconoces cómo distribuirlas entre nodos y zonas, un único fallo podría interrumpir todas las ventas.

*Temas relacionados con CKA · CKAD*

- **396** · Modelar zonas y dominios de fallo
- **397** · Comparar antiafinidad y topologySpreadConstraints
- **398** · Calcular maxSkew y elegir cuándo permitir desequilibrio
- **399** · Diagnóstico · Dos réplicas listas se pierden al caer una máquina
- **400** · Laboratorio · Repartir pods y repetir la caída con capacidad de reserva

**Cierre** · Simularás la caída de un servidor y comprobarás que la tienda sigue aceptando pedidos.

**Evidencia** · Repartir pods y repetir la caída con capacidad de reserva.

## 081 · Metrics Server

**Introducción** · ¿Por qué kubectl top no muestra el consumo de los pods aunque la tienda funciona?

Aprenderás cómo Kubernetes obtiene las mediciones de CPU y memoria. Sin datos recientes y fiables, el escalado automático basado en esos recursos puede fallar.

*Temas relacionados con CKA · CKAD*

- **401** · Seguir métricas desde kubelet hasta metrics.k8s.io
- **402** · Instalar el proveedor y consultar kubectl top
- **403** · Verificar APIService y certificados del nodo
- **404** · Diagnóstico · Metrics API not available por fallo de agregación
- **405** · Laboratorio · Comparar muestras de nodo y pod con su marca de tiempo

**Cierre** · Comprobarás las mediciones antes de activar el escalado automático de pedidos.

**Evidencia** · Comparar muestras de nodo y pod con su marca de tiempo.

## 082 · HPA de pedidos

**Introducción** · ¿Cómo puede la tienda aumentar sus réplicas cuando llegan cientos de compradores y reducirlas después?

Aprenderás cómo Kubernetes calcula cuántas réplicas necesita según el consumo observado. Una configuración incorrecta puede provocar respuestas tardías o cambios constantes de capacidad.

*Temas relacionados con CKA · CKAD*

- **406** · Distinguir escalado horizontal de reposición de réplicas
- **407** · Calcular utilización respecto a requests y réplicas deseadas
- **408** · Ajustar ventanas de estabilización y límites de velocidad
- **409** · Diagnóstico · El HPA muestra Unknown o alterna entre dos tamaños
- **410** · Laboratorio · Lanzar la promoción y medir tiempos de expansión y reducción

**Cierre** · Medirás cuánto tarda la tienda en adaptarse al tráfico de una promoción.

**Evidencia** · Lanzar la promoción y medir tiempos de expansión y reducción.

## 083 · Escalado vertical y de nodos

**Introducción** · ¿Qué haces si necesitas otra réplica pero ningún nodo tiene memoria suficiente para alojarla?

Aprenderás a elegir entre ampliar recursos, crear réplicas o incorporar servidores. Una decisión equivocada puede aumentar los costes sin resolver la falta de capacidad.

*Temas relacionados con CKA · CKAD*

- **411** · Analizar recomendaciones VPA y eventos de escalado de nodos simulados para kind
- **412** · Identificar actualizaciones que requieren reemplazo
- **413** · Seguir la decisión de añadir o retirar un nodo
- **414** · Diagnóstico · El autoscaler no encuentra un grupo compatible
- **415** · Laboratorio · Comparar coste y capacidad de redimensionar, replicar o añadir nodos

**Cierre** · Compararás alternativas para atender el crecimiento de la tienda con un presupuesto limitado.

**Evidencia** · Comparar coste y capacidad de redimensionar, replicar o añadir nodos.

## 084 · Mantenimiento durante la promoción

**Introducción** · ¿Cómo puedes retirar un servidor para mantenimiento mientras cientos de clientes están comprando?

Aprenderás a limitar las interrupciones voluntarias durante el mantenimiento de Kubernetes. Sin suficiente margen de disponibilidad, podrías interrumpir las compras o bloquear el desalojo de pods.

*Temas relacionados con CKA · CKAD*

- **416** · Distinguir interrupciones voluntarias e involuntarias
- **417** · Proteger disponibilidad con PodDisruptionBudget
- **418** · Comparar cordon, drain y uncordon siguiendo qué pods se desalojan
- **419** · Diagnóstico · Drain queda bloqueado por un presupuesto sin margen
- **420** · [Dos alertas en la tienda](modulos/084/episodios/420/README.md)

**Cierre** · Planificarás la actualización de un nodo durante una promoción activa.

**Evidencia** · Documentar los dos incidentes, comprobar el UID y las rutas activas y drenar un nodo con capacidad de reserva sin perder pedidos.
