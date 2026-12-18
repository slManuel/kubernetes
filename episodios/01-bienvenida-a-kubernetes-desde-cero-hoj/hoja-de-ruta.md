# Kubernetes desde cero · 12 módulos y 79 episodios

El proyecto del curso es una tienda en línea. Imagina que una de sus réplicas deja de funcionar mientras alguien confirma una compra. ¿Qué puede recuperar Kubernetes por sí solo y qué debes preparar tú?

En el [índice del curso](../../README.md) encontrarás cada episodio. Usa este mapa para identificar qué aprenderás y qué evidencia guardar al terminar cada módulo.

## Primera etapa · Ejecutar y conectar

| Módulo | Qué harás | Cómo comprobarlo |
|---|---|---|
| 1 · Entorno | Preparar un clúster local y reconocer el vocabulario. | Identifica el contexto activo y comprueba la conexión con el clúster. |
| 2 · Pods y CLI | Crear un Pod y observar su ciclo de vida. | Explica su estado con los eventos y registros. |
| 3 · Arquitectura | Seguir una solicitud desde la API hasta el nodo. | Identifica qué componente decide dónde ejecutar el Pod y cuál lo inicia. |
| 4 · Redes | Conectar la tienda mediante un Service. | Comprueba que el cliente sigue usando el mismo nombre aunque cambien los Pods. |

## Segunda etapa · Operar con seguridad

| Módulo | Qué harás | Cómo comprobarlo |
|---|---|---|
| 5 · Almacenamiento | Separar la vida de los datos de la vida de un Pod. | Recupera un dato de prueba tras reemplazar el Pod. |
| 6 · Despliegues | Configurar réplicas, actualizaciones y sondas. | Despliega una versión y practica la vuelta a la anterior. |
| 7 · Observabilidad | Relacionar eventos, registros y métricas. | Documenta la causa de un fallo y la señal que confirmó su solución. |
| 8 · Seguridad | Limitar permisos y comunicaciones. | Prueba una acción autorizada y otra que deba rechazarse. |

## Tercera etapa · Automatizar y recuperar

| Módulo | Qué harás | Cómo comprobarlo |
|---|---|---|
| 9 · GitOps y Helm | Describir despliegues reproducibles. | Compara la configuración declarada con el estado real. |
| 10 · Proyecto integrador | Reunir los servicios de la tienda y resolver tareas prácticas. | Repite el despliegue y explica cómo diagnosticarlo sin consultar la solución. |
| 11 · FinOps e Istio | Medir consumo y controlar tráfico. | Compara el comportamiento antes y después de un cambio. |
| 12 · Recuperación | Diseñar y ensayar una restauración en un entorno aislado. | Mide el tiempo de recuperación y verifica la integridad de los datos. |

## Comprueba tu primera hipótesis

Dibuja tres réplicas de la tienda administradas por un Deployment. Tacha una. Si el clúster tiene capacidad y las dependencias están disponibles, el controlador intentará recuperar el número deseado. Eso no restaura por sí solo una base de datos perdida. Guarda el dibujo para revisarlo en los módulos 5 y 12.

[Volver a la práctica de bienvenida](./README.md) · [Conceptos de Kubernetes](https://kubernetes.io/es/docs/concepts/)
