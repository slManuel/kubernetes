# 420 · Dos alertas en la tienda

[Escalabilidad y alta disponibilidad](../../../../README.md) · Módulo 084 · Piloto avanzado

Una compra en espera no identifica por sí sola el fallo. Compara los eventos con los identificadores y con las réplicas disponibles. La tienda, los nombres de los nodos y las salidas de terminal son una simulación.

## Reconstruir el incidente

| Momento | Observación | Cómo interpretarla |
|---|---|---|
| 00:00–02:10 | La petición pasa por la entrada, el controlador de Ingress y el Service de pedidos. | En el ejemplo el balanceador externo tiene un único destino. El Service lleva el tráfico de su puerto 80 al 8080 de las réplicas listas. |
| 02:10–04:43 | Cada pod abre su propia conexión con la base de datos. | Perder una réplica no corta las conexiones de las otras dos. El kubelet y el runtime operan en el nodo. |
| 04:43–06:37 | El último estado del contenedor muestra OOMKilled. | El kubelet solicita el reinicio al runtime mediante CRI. Cambia el ID del contenedor, pero el UID del pod se mantiene. Un proceso en marcha todavía puede no estar listo. |
| 06:37–09:28 | Después del reinicio persisten archivos temporales en emptyDir. El pod termina como Evicted. | La segunda alerta es de almacenamiento efímero. El ReplicaSet observa que falta una réplica y solicita otro pod. |
| 09:28–11:54 | El reemplazo tiene otro UID y permanece Pending. | El scheduler necesita un solo nodo elegible con margen suficiente para la solicitud completa. |
| 11:54–13:24 | El nuevo contenedor arranca en el nodo 03 y la comprobación de disponibilidad pasa. | Verifica las réplicas listas, el tráfico, la cola y la latencia. Recuperar capacidad no corrige la causa de la fuga. |
| 13:24–15:54 | Se comprueban el nodo 02 y la versión corregida. | Habilitar el nodo para futuras asignaciones no traslada automáticamente el pod que ya funciona en el 03. |

## El ejercicio de los 400 MiB

El nodo 02 está excluido de nuevas asignaciones ordinarias. En el 01 y el 03 quedan 400 MiB por nodo para solicitudes. El pod necesita 500 MiB. ¿Puede ejecutarse? ¿Qué ocurre si otra carga solo solicita 200 MiB?

<details>
<summary>Comprobar el razonamiento</summary>

La solicitud de 500 MiB no cabe en ninguno. El margen no está perdido. Una carga compatible de 200 MiB podría aprovecharlo en el 01. Si se liberan 200 MiB de solicitudes en el 03, ese nodo pasa de 400 a 600 MiB. Tras colocar allí el pod de 500 quedan 100 MiB. La memoria que usa un proceso en este instante y el margen contable para programar pods son medidas distintas.

</details>

## Evidencia

Prepara una línea temporal con el UID del pod, el identificador del contenedor, el estado anterior y la causa de cada alerta. Distingue reposición de una réplica perdida y escalado horizontal. Como extensión del módulo, explica por qué un presupuesto con tres réplicas mínimas y tres listas puede bloquear un drenaje voluntario.

## Comandos del video

Consulta [la referencia con las salidas y su interpretación](../../../../../../COMANDOS.md). Las dos últimas acciones cambian el estado de un nodo. Limítalas a un laboratorio autorizado.

```bash
kubectl get nodes -l role=worker
kubectl describe pod -n tienda shop-2
kubectl describe pod -n tienda shop-4
kubectl cordon nodo-02
kubectl uncordon nodo-02
```
