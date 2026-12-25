# Recursos y cargas de trabajo

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 027 · Anatomía de un pod

- **131** · Decidir qué procesos deben compartir destino
- **132** · Examinar IP, puertos y volúmenes compartidos
- **133** · Recrear el pod de la API con dos contenedores en su plantilla
- **134** · Diagnóstico · Dos procesos intentan escuchar en 8080
- **135** · Laboratorio · Probar comunicación por localhost y aislar el conflicto

**Evidencia** · Probar comunicación por localhost y aislar el conflicto.

## 028 · Inicio y auxiliares

- **136** · Ordenar init containers y sus dependencias
- **137** · Compartir archivos con emptyDir
- **138** · Comparar sidecar y tarea de inicialización
- **139** · Diagnóstico · Init:CrashLoopBackOff bloquea el proceso principal
- **140** · Laboratorio · Seguir cada etapa hasta que se publique el catálogo

**Evidencia** · Seguir cada etapa hasta que se publique el catálogo.

## 029 · Descarga de imágenes

- **141** · Configurar imagePullPolicy y caché del nodo
- **142** · Usar un Secret de registro preparado en el mismo namespace con imagePullSecrets
- **143** · Leer eventos de descarga y tiempos de reintento
- **144** · Diagnóstico · ErrImagePull e ImagePullBackOff por etiqueta o credenciales
- **145** · Laboratorio · Recuperar una descarga en un nodo sin caché

**Evidencia** · Recuperar una descarga en un nodo sin caché.

## 030 · CPU y memoria del pod

- **146** · Convertir millicores, MB y MiB
- **147** · Separar requests, limits y consumo medido
- **148** · Distinguir throttling de CPU y agotamiento de RAM
- **149** · Diagnóstico · OOMKilled frente a una salida 137 de otro origen
- **150** · Laboratorio · Limitar la caché y comparar consumo y reinicios

**Evidencia** · Limitar la caché y comparar consumo y reinicios.

## 031 · Ciclo de vida y reinicios

- **151** · Leer fases, condiciones y estados por contenedor
- **152** · Interpretar restartPolicy y espera progresiva
- **153** · Usar describe, logs --previous y depuración efímera
- **154** · Diagnóstico · CrashLoopBackOff por argumentos de arranque inválidos
- **155** · Laboratorio · Comparar UID y containerID antes y después del reinicio

**Evidencia** · Comparar UID y containerID antes y después del reinicio.

## 032 · Terminación y desalojo

- **156** · Seguir preStop, SIGTERM y el periodo de gracia
- **157** · Medir registros, capa escribible y almacenamiento efímero
- **158** · Distinguir desalojo del pod y reinicio local
- **159** · Diagnóstico · Evicted por superar el límite de almacenamiento temporal
- **160** · Laboratorio · Reproducir la pérdida de emptyDir al cambiar de pod

**Evidencia** · Reproducir la pérdida de emptyDir al cambiar de pod.

## 033 · Namespaces y alcance

- **161** · Separar tienda, pruebas y producción
- **162** · Distinguir recursos locales y globales e interpretar los finalizers que protegen el borrado
- **163** · Distinguir contexto equivocado, NotFound y Forbidden antes de eliminar
- **164** · Diagnóstico · Namespace en Terminating por finalizers o APIs no disponibles
- **165** · Laboratorio · Resolver la dependencia y probar acceso y limpieza sin forzar el borrado

**Evidencia** · Resolver la dependencia y probar acceso y limpieza sin forzar el borrado.

## 034 · Etiquetas y selección

- **166** · Elegir etiquetas de aplicación, versión y entorno
- **167** · Comparar selectores por igualdad y conjuntos
- **168** · Separar anotaciones informativas de etiquetas operativas
- **169** · Diagnóstico · Un selector mezcla pedidos de dos versiones
- **170** · Laboratorio · Demostrar que cada consulta devuelve solo su conjunto

**Evidencia** · Demostrar que cada consulta devuelve solo su conjunto.

## 035 · ConfigMaps

- **171** · Crear configuración desde claves y archivos
- **172** · Comparar variables, volúmenes y subPath
- **173** · Prever qué cambios necesitan recrear el pod
- **174** · Diagnóstico · CreateContainerConfigError por clave obligatoria ausente
- **175** · Laboratorio · Cambiar una promoción y comprobar cuándo se actualiza

**Evidencia** · Cambiar una promoción y comprobar cuándo se actualiza.

## 036 · Secrets

- **176** · Distinguir codificación de cifrado
- **177** · Entregar credenciales ficticias por archivo o variable
- **178** · Planificar rotación sin exponer valores en registros
- **179** · Diagnóstico · FailedMount por referencia a un Secret inexistente
- **180** · Laboratorio · Rotar la contraseña de prueba y retirar la anterior

**Evidencia** · Rotar la contraseña de prueba y retirar la anterior.

## 037 · Probes de salud

- **181** · Diseñar endpoints de inicio, vida y disponibilidad
- **182** · Elegir timeout, periodo y umbrales
- **183** · Running sin tráfico cuando readiness falla aunque el proceso siga vivo
- **184** · Diagnóstico · Liveness reinicia una aplicación de arranque lento
- **185** · Laboratorio · Contrastar reinicios por startup o liveness con retirada de tráfico por readiness

**Evidencia** · Contrastar reinicios por startup o liveness con retirada de tráfico por readiness.

## 038 · ReplicaSet

- **186** · Relacionar replicas, selector y plantilla
- **187** · Observar adopción y referencias de propietario
- **188** · Distinguir réplicas activas, listas y disponibles
- **189** · Diagnóstico · FailedCreate por una plantilla rechazada
- **190** · Laboratorio · Eliminar un pod y verificar la nueva identidad sin duplicar pedidos

**Evidencia** · Eliminar un pod y verificar la nueva identidad sin duplicar pedidos.

## 039 · Deployment

- **191** · Pasar de un ReplicaSet directo a un Deployment
- **192** · Comparar Recreate y RollingUpdate
- **193** · Calcular maxUnavailable y maxSurge con tres réplicas
- **194** · Diagnóstico · ProgressDeadlineExceeded por una versión que nunca está lista
- **195** · Laboratorio · Revertir la revisión y probar pedidos con el Service de ensayo preconfigurado

**Evidencia** · Revertir la revisión y probar pedidos con el Service de ensayo preconfigurado.

## 040 · Jobs idempotentes

- **196** · Introducir cola, consumidor e idempotencia para generar un recibo por Job
- **197** · Configurar completions y parallelism
- **198** · Controlar reintentos y fecha límite
- **199** · Diagnóstico · BackoffLimitExceeded al procesar un pedido inválido
- **200** · Laboratorio · Reanudar un lote sin duplicar recibos

**Evidencia** · Reanudar un lote sin duplicar recibos.

## 041 · CronJobs

- **201** · Interpretar calendario y zona horaria
- **202** · Elegir Allow, Forbid o Replace
- **203** · Configurar inicio tardío e historial
- **204** · Diagnóstico · La conciliación se omite por solapamiento
- **205** · Laboratorio · Recrear una ejecución puntual y comparar el cierre contable

**Evidencia** · Recrear una ejecución puntual y comparar el cierre contable.

## 042 · DaemonSet

- **206** · Asignar un agente de registros a cada nodo elegible
- **207** · Restringir el agente mediante etiquetas de nodo
- **208** · Actualizar agentes por lotes
- **209** · Diagnóstico · Faltan agentes por restricciones de ubicación
- **210** · Laboratorio · Contar agentes esperados y comprobar registros por nodo

**Evidencia** · Contar agentes esperados y comprobar registros por nodo.

## 043 · Cuotas y valores predeterminados

- **211** · Aplicar LimitRange a nuevos contenedores
- **212** · Establecer ResourceQuota por namespace
- **213** · Sumar solicitudes y objetos antes de publicar
- **214** · Diagnóstico · Exceeded quota impide crear la réplica adicional
- **215** · Laboratorio · Reservar margen para una actualización sin interrumpir la tienda

**Evidencia** · Reservar margen para una actualización sin interrumpir la tienda.
