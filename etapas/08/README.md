# Escalabilidad y alta disponibilidad

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 077 · Capacidad por nodo

- **381** · Restar reservas del sistema a la capacidad física
- **382** · Comparar uso instantáneo y solicitudes ya asignadas
- **383** · Dos nodos con 400 MiB disponibles y un pod con request de 500 MiB
- **384** · Diagnóstico · FailedScheduling por memoria fragmentada entre nodos
- **385** · Laboratorio · Alojar 200 MiB en un nodo y liberar 200 en el otro para admitir el pod de 500

**Evidencia** · Alojar 200 MiB en un nodo y liberar 200 en el otro para admitir el pod de 500.

## 078 · Prioridad y presión

- **386** · Clasificar Guaranteed, Burstable y BestEffort
- **387** · Distinguir prioridad de planificación y clase QoS
- **388** · Seguir preemption y desalojo por presión del nodo
- **389** · Diagnóstico · Un pod prioritario sigue sin caber tras evaluar víctimas
- **390** · Laboratorio · Comparar eventos del scheduler y kubelet sin afectar otras cargas

**Evidencia** · Comparar eventos del scheduler y kubelet sin afectar otras cargas.

## 079 · Afinidad y taints

- **391** · Elegir nodos con nodeSelector y afinidad
- **392** · Distinguir requisitos estrictos de preferencias
- **393** · Separar taints, tolerations y atracción efectiva
- **394** · Diagnóstico · Ningún nodo cumple a la vez afinidad y tolerancias
- **395** · Laboratorio · Corregir la regla y verificar el reparto obtenido

**Evidencia** · Corregir la regla y verificar el reparto obtenido.

## 080 · Distribución y continuidad

- **396** · Modelar zonas y dominios de fallo
- **397** · Comparar antiafinidad y topologySpreadConstraints
- **398** · Calcular maxSkew y elegir cuándo permitir desequilibrio
- **399** · Diagnóstico · Dos réplicas listas se pierden al caer una máquina
- **400** · Laboratorio · Repartir pods y repetir la caída con capacidad de reserva

**Evidencia** · Repartir pods y repetir la caída con capacidad de reserva.

## 081 · Metrics Server

- **401** · Seguir métricas desde kubelet hasta metrics.k8s.io
- **402** · Instalar el proveedor y consultar kubectl top
- **403** · Verificar APIService y certificados del nodo
- **404** · Diagnóstico · Metrics API not available por fallo de agregación
- **405** · Laboratorio · Comparar muestras de nodo y pod con su marca de tiempo

**Evidencia** · Comparar muestras de nodo y pod con su marca de tiempo.

## 082 · HPA de pedidos

- **406** · Distinguir escalado horizontal de reposición de réplicas
- **407** · Calcular utilización respecto a requests y réplicas deseadas
- **408** · Ajustar ventanas de estabilización y límites de velocidad
- **409** · Diagnóstico · El HPA muestra Unknown o alterna entre dos tamaños
- **410** · Laboratorio · Lanzar la promoción y medir tiempos de expansión y reducción

**Evidencia** · Lanzar la promoción y medir tiempos de expansión y reducción.

## 083 · Escalado vertical y de nodos

- **411** · Analizar recomendaciones VPA y eventos de escalado de nodos simulados para kind
- **412** · Identificar actualizaciones que requieren reemplazo
- **413** · Seguir la decisión de añadir o retirar un nodo
- **414** · Diagnóstico · El autoscaler no encuentra un grupo compatible
- **415** · Laboratorio · Comparar coste y capacidad de redimensionar, replicar o añadir nodos

**Evidencia** · Comparar coste y capacidad de redimensionar, replicar o añadir nodos.

## 084 · Mantenimiento durante la promoción

- **416** · Distinguir interrupciones voluntarias e involuntarias
- **417** · Proteger disponibilidad con PodDisruptionBudget
- **418** · Comparar cordon, drain y uncordon siguiendo qué pods se desalojan
- **419** · Diagnóstico · Drain queda bloqueado por un presupuesto sin margen
- **420** · [Dos alertas en la tienda](modulos/084/episodios/420/README.md)

**Evidencia** · Documentar los dos incidentes, comprobar el UID y las rutas activas y drenar un nodo con capacidad de reserva sin perder pedidos.
