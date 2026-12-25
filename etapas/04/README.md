# Recursos y cargas de trabajo

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 027 · Anatomía de un pod

**Introducción** · ¿Por qué dos contenedores del mismo pod no pueden escuchar simultáneamente en el puerto 8080 de la misma dirección?

Entenderás qué recursos comparten los contenedores de un pod y cómo se comunican. Ignorar esa convivencia puede provocar conflictos de puertos y diseños difíciles de mantener.

*Temas relacionados con CKAD · CKA*

- **131** · Decidir qué procesos deben compartir destino
- **132** · Examinar IP, puertos y volúmenes compartidos
- **133** · Recrear el pod de la API con dos contenedores en su plantilla
- **134** · Diagnóstico · Dos procesos intentan escuchar en 8080
- **135** · Laboratorio · Probar comunicación por localhost y aislar el conflicto

**Cierre** · Integrarás un contenedor auxiliar con la aplicación sin interrumpir las peticiones de compra.

**Evidencia** · Probar comunicación por localhost y aislar el conflicto.

## 028 · Inicio y auxiliares

**Introducción** · ¿Por qué la tienda nunca arranca si falla la tarea que prepara el catálogo?

Aprenderás a ordenar tareas de inicio y distinguirlas de procesos auxiliares permanentes. Una dependencia mal configurada puede bloquear el arranque de toda la aplicación.

*Temas relacionados con CKAD · CKA*

- **136** · Ordenar init containers y sus dependencias
- **137** · Compartir archivos con emptyDir
- **138** · Comparar sidecar y tarea de inicialización
- **139** · Diagnóstico · Init:CrashLoopBackOff bloquea el proceso principal
- **140** · Laboratorio · Seguir cada etapa hasta que se publique el catálogo

**Cierre** · Identificarás qué tarea impide publicar el catálogo después de una actualización.

**Evidencia** · Seguir cada etapa hasta que se publique el catálogo.

## 029 · Descarga de imágenes

**Introducción** · ¿Por qué la misma versión de la tienda arranca en un nodo antiguo y falla en uno nuevo?

Aprenderás cómo Kubernetes descarga imágenes y utiliza las almacenadas localmente. Una imagen disponible en caché puede ocultar errores de identificación o acceso al registro.

*Temas relacionados con CKAD · CKA*

- **141** · Configurar imagePullPolicy y caché del nodo
- **142** · Usar un Secret de registro preparado en el mismo namespace con imagePullSecrets
- **143** · Leer eventos de descarga y tiempos de reintento
- **144** · Diagnóstico · ErrImagePull e ImagePullBackOff por etiqueta o credenciales
- **145** · Laboratorio · Recuperar una descarga en un nodo sin caché

**Cierre** · Verificarás que los nuevos servidores puedan descargar la aplicación durante un aumento de tráfico.

**Evidencia** · Recuperar una descarga en un nodo sin caché.

## 030 · CPU y memoria del pod

**Introducción** · ¿Por qué la tienda responde lentamente unas veces y otras pierde su contenedor cuando crece la caché?

Distinguirás los recursos solicitados, los límites configurados y el consumo real. Confundir una restricción de CPU con falta de memoria puede llevarte a aplicar una solución incorrecta.

*Temas relacionados con CKAD · CKA*

- **146** · Convertir millicores, MB y MiB
- **147** · Separar requests, limits y consumo medido
- **148** · Distinguir throttling de CPU y agotamiento de RAM
- **149** · Diagnóstico · OOMKilled frente a una salida 137 de otro origen
- **150** · Laboratorio · Limitar la caché y comparar consumo y reinicios

**Cierre** · Ajustarás los recursos de la tienda usando mediciones de consumo, tiempos de respuesta y reinicios.

**Evidencia** · Limitar la caché y comparar consumo y reinicios.

## 031 · Ciclo de vida y reinicios

**Introducción** · ¿Por qué el contenedor de pedidos se reinicia una y otra vez sin que cambie el pod?

Aprenderás a distinguir un reinicio de una sustitución y a recuperar los registros del fallo anterior. Sin esas pistas, podrías perder la causa del problema.

*Temas relacionados con CKAD · CKA*

- **151** · Leer fases, condiciones y estados por contenedor
- **152** · Interpretar restartPolicy y espera progresiva
- **153** · Usar describe, logs --previous y depuración efímera
- **154** · Diagnóstico · CrashLoopBackOff por argumentos de arranque inválidos
- **155** · Laboratorio · Comparar UID y containerID antes y después del reinicio

**Cierre** · Investigarás una versión de la tienda que falla al arrancar.

**Evidencia** · Comparar UID y containerID antes y después del reinicio.

## 032 · Terminación y desalojo

**Introducción** · ¿Por qué desaparecieron los archivos temporales de pedidos cuando Kubernetes desalojó el pod?

Entenderás cómo Kubernetes termina los procesos y cuándo elimina los datos temporales. Sin conocer ese comportamiento, podrías perder información durante una interrupción.

*Temas relacionados con CKAD · CKA*

- **156** · Seguir preStop, SIGTERM y el periodo de gracia
- **157** · Medir registros, capa escribible y almacenamiento efímero
- **158** · Distinguir desalojo del pod y reinicio local
- **159** · Diagnóstico · Evicted por superar el límite de almacenamiento temporal
- **160** · Laboratorio · Reproducir la pérdida de emptyDir al cambiar de pod

**Cierre** · Prepararás la tienda para cerrar pedidos pendientes durante un mantenimiento.

**Evidencia** · Reproducir la pérdida de emptyDir al cambiar de pod.

## 033 · Namespaces y alcance

**Introducción** · ¿Por qué Kubernetes dice que el pod de pedidos no existe si acabas de crearlo?

Aprenderás a identificar en qué entorno estás trabajando y qué recursos pertenecen a él. Una confusión podría llevarte a eliminar componentes de producción.

*Temas relacionados con CKAD · CKA*

- **161** · Separar tienda, pruebas y producción
- **162** · Distinguir recursos locales y globales e interpretar los finalizers que protegen el borrado
- **163** · Distinguir contexto equivocado, NotFound y Forbidden antes de eliminar
- **164** · Diagnóstico · Namespace en Terminating por finalizers o APIs no disponibles
- **165** · Laboratorio · Resolver la dependencia y probar acceso y limpieza sin forzar el borrado

**Cierre** · Limpiarás el entorno de pruebas sin afectar a los clientes.

**Evidencia** · Resolver la dependencia y probar acceso y limpieza sin forzar el borrado.

## 034 · Etiquetas y selección

**Introducción** · ¿Por qué una consulta devuelve pedidos de la versión antigua y de la nueva?

Aprenderás cómo Kubernetes identifica y agrupa recursos mediante etiquetas. Un selector impreciso puede incluir componentes que deberían mantenerse separados.

*Temas relacionados con CKAD · CKA*

- **166** · Elegir etiquetas de aplicación, versión y entorno
- **167** · Comparar selectores por igualdad y conjuntos
- **168** · Separar anotaciones informativas de etiquetas operativas
- **169** · Diagnóstico · Un selector mezcla pedidos de dos versiones
- **170** · Laboratorio · Demostrar que cada consulta devuelve solo su conjunto

**Cierre** · Dirigirás el tráfico de prueba exclusivamente a la nueva versión de la tienda.

**Evidencia** · Demostrar que cada consulta devuelve solo su conjunto.

## 035 · ConfigMaps

**Introducción** · ¿Por qué la tienda sigue mostrando el descuento anterior después de actualizar la configuración?

Entenderás cómo reciben los contenedores su configuración y cuándo necesitan reiniciarse para actualizarla. Sin distinguir estos mecanismos, podrías mantener promociones caducadas.

*Temas relacionados con CKAD · CKA*

- **171** · Crear configuración desde claves y archivos
- **172** · Comparar variables, volúmenes y subPath
- **173** · Prever qué cambios necesitan recrear el pod
- **174** · Diagnóstico · CreateContainerConfigError por clave obligatoria ausente
- **175** · Laboratorio · Cambiar una promoción y comprobar cuándo se actualiza

**Cierre** · Cambiarás el descuento de temporada sin reconstruir la imagen de la aplicación.

**Evidencia** · Cambiar una promoción y comprobar cuándo se actualiza.

## 036 · Secrets

**Introducción** · ¿Cómo cambias la contraseña de la base de datos sin publicarla en los registros de la tienda?

Aprenderás a entregar y renovar credenciales en Kubernetes y a distinguir codificación de cifrado. Un manejo incorrecto puede exponer contraseñas o impedir el arranque.

*Temas relacionados con CKAD · CKS*

- **176** · Distinguir codificación de cifrado
- **177** · Entregar credenciales ficticias por archivo o variable
- **178** · Planificar rotación sin exponer valores en registros
- **179** · Diagnóstico · FailedMount por referencia a un Secret inexistente
- **180** · Laboratorio · Rotar la contraseña de prueba y retirar la anterior

**Cierre** · Renovarás las credenciales de producción y retirarás las anteriores.

**Evidencia** · Rotar la contraseña de prueba y retirar la anterior.

## 037 · Probes de salud

**Introducción** · ¿Por qué un pod aparece en ejecución pero no recibe pedidos de los clientes?

Aprenderás cómo Kubernetes comprueba si una aplicación arrancó, sigue viva y puede recibir tráfico. Una comprobación incorrecta puede provocar reinicios innecesarios o interrumpir las ventas.

*Temas relacionados con CKAD · CKA*

- **181** · Diseñar endpoints de inicio, vida y disponibilidad
- **182** · Elegir timeout, periodo y umbrales
- **183** · Running sin tráfico cuando readiness falla aunque el proceso siga vivo
- **184** · Diagnóstico · Liveness reinicia una aplicación de arranque lento
- **185** · Laboratorio · Contrastar reinicios por startup o liveness con retirada de tráfico por readiness

**Cierre** · Configurarás las comprobaciones de salud de una nueva versión que tarda en arrancar.

**Evidencia** · Contrastar reinicios por startup o liveness con retirada de tráfico por readiness.

## 038 · ReplicaSet

**Introducción** · ¿Quién crea un nuevo pod de pedidos cuando eliminas uno de los tres existentes?

Entenderás cómo Kubernetes compara las réplicas deseadas con las existentes e intenta recuperar las que faltan. Sin esa distinción, podrías confundir cantidad con disponibilidad.

*Temas relacionados con CKAD · CKA*

- **186** · Relacionar replicas, selector y plantilla
- **187** · Observar adopción y referencias de propietario
- **188** · Distinguir réplicas activas, listas y disponibles
- **189** · Diagnóstico · FailedCreate por una plantilla rechazada
- **190** · Laboratorio · Eliminar un pod y verificar la nueva identidad sin duplicar pedidos

**Cierre** · Comprobarás si la tienda recupera su capacidad después de perder una réplica.

**Evidencia** · Eliminar un pod y verificar la nueva identidad sin duplicar pedidos.

## 039 · Deployment

**Introducción** · ¿Cómo actualizas la tienda sin dejar a todos los clientes sin servicio al mismo tiempo?

Aprenderás a controlar el reemplazo gradual de réplicas y a revertir una actualización fallida. Una estrategia inadecuada puede dejar la tienda sin capacidad suficiente.

*Temas relacionados con CKAD · CKA*

- **191** · Pasar de un ReplicaSet directo a un Deployment
- **192** · Comparar Recreate y RollingUpdate
- **193** · Calcular maxUnavailable y maxSurge con tres réplicas
- **194** · Diagnóstico · ProgressDeadlineExceeded por una versión que nunca está lista
- **195** · Laboratorio · Revertir la revisión y probar pedidos con el Service de ensayo preconfigurado

**Cierre** · Recuperarás la versión anterior cuando una actualización impida completar compras.

**Evidencia** · Revertir la revisión y probar pedidos con el Service de ensayo preconfigurado.

## 040 · Jobs idempotentes

**Introducción** · ¿Qué ocurre si Kubernetes repite una tarea que ya había generado el recibo de un pedido?

Aprenderás a configurar reintentos y a diseñar tareas que puedan repetirse sin duplicar resultados. Sin esa protección, un fallo temporal podría generar recibos duplicados.

*Temas relacionados con CKAD · CKA*

- **196** · Introducir cola, consumidor e idempotencia para generar un recibo por Job
- **197** · Configurar completions y parallelism
- **198** · Controlar reintentos y fecha límite
- **199** · Diagnóstico · BackoffLimitExceeded al procesar un pedido inválido
- **200** · Laboratorio · Reanudar un lote sin duplicar recibos

**Cierre** · Reanudarás el procesamiento de los pedidos pendientes después de una interrupción.

**Evidencia** · Reanudar un lote sin duplicar recibos.

## 041 · CronJobs

**Introducción** · ¿Por qué se omitió la conciliación de pedidos de anoche si estaba programada?

Kubernetes puede ejecutar tareas periódicas según un calendario. Si ignoras la zona horaria o el solapamiento, podrías duplicar operaciones o dejar pedidos sin conciliar.

*Temas relacionados con CKAD · CKA*

- **201** · Interpretar calendario y zona horaria
- **202** · Elegir Allow, Forbid o Replace
- **203** · Configurar inicio tardío e historial
- **204** · Diagnóstico · La conciliación se omite por solapamiento
- **205** · Laboratorio · Recrear una ejecución puntual y comparar el cierre contable

**Cierre** · Recuperarás una ejecución perdida y comprobarás que el cierre contable sea correcto.

**Evidencia** · Recrear una ejecución puntual y comparar el cierre contable.

## 042 · DaemonSet

**Introducción** · ¿Por qué faltan los registros de la tienda cuando un pedido llega a un nodo nuevo?

Un DaemonSet permite mantener un agente en cada nodo que cumpla las condiciones definidas. Una restricción incorrecta puede dejar servidores sin supervisión.

*Temas relacionados con CKAD · CKA*

- **206** · Asignar un agente de registros a cada nodo elegible
- **207** · Restringir el agente mediante etiquetas de nodo
- **208** · Actualizar agentes por lotes
- **209** · Diagnóstico · Faltan agentes por restricciones de ubicación
- **210** · Laboratorio · Contar agentes esperados y comprobar registros por nodo

**Cierre** · Comprobarás que cada nodo nuevo envíe sus registros al sistema central.

**Evidencia** · Contar agentes esperados y comprobar registros por nodo.

## 043 · Cuotas y valores predeterminados

**Introducción** · ¿Por qué Kubernetes rechaza una réplica adicional si todavía hay memoria disponible en los servidores?

Las cuotas limitan los recursos que puede solicitar cada namespace. Si desconoces esos límites, una actualización podría quedar bloqueada aunque el clúster tenga capacidad disponible.

*Temas relacionados con CKAD · CKA*

- **211** · Aplicar LimitRange a nuevos contenedores
- **212** · Establecer ResourceQuota por namespace
- **213** · Sumar solicitudes y objetos antes de publicar
- **214** · Diagnóstico · Exceeded quota impide crear la réplica adicional
- **215** · Laboratorio · Reservar margen para una actualización sin interrumpir la tienda

**Cierre** · Calcularás cuánto margen necesita la tienda para actualizarse sin interrumpir las compras.

**Evidencia** · Reservar margen para una actualización sin interrumpir la tienda.
