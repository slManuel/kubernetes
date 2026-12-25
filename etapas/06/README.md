# Almacenamiento y recuperación

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 057 · Vida útil de los datos

**Introducción** · ¿Por qué desaparecieron los recibos guardados en la tienda cuando Kubernetes reemplazó un pod?

Aprenderás qué datos deben sobrevivir al reemplazo de una aplicación y dónde conservarlos. Elegir almacenamiento temporal para información indispensable puede causar pérdidas definitivas.

*Temas relacionados con CKA · CKAD*

- **281** · Clasificar caché, recibos y pedidos
- **282** · Comparar emptyDir en memoria y disco
- **283** · Identificar los riesgos de acoplar datos al host
- **284** · Diagnóstico · El reemplazo del pod pierde archivos necesarios
- **285** · Laboratorio · Construir una tabla de supervivencia por tipo de volumen

**Cierre** · Decidirás dónde guardar la caché, los recibos y los pedidos de Manolito Shop.

**Evidencia** · Construir una tabla de supervivencia por tipo de volumen.

## 058 · PV y PVC

**Introducción** · ¿Por qué la base de datos sigue esperando espacio si el clúster tiene un volumen disponible?

Aprenderás cómo Kubernetes vincula una solicitud de almacenamiento con un volumen compatible. Una diferencia de capacidad o modo de acceso puede impedir que arranque la aplicación.

*Temas relacionados con CKA · CKAD*

- **286** · Separar volumen disponible y solicitud de espacio
- **287** · Elegir modos de acceso y tipo de volumen
- **288** · Seguir la vinculación estática
- **289** · Diagnóstico · PVC Pending por capacidad o modo incompatible
- **290** · Laboratorio · Vincular un volumen y leer el mismo pedido desde un pod nuevo

**Cierre** · Recuperarás el mismo pedido desde un pod nuevo utilizando el volumen anterior.

**Evidencia** · Vincular un volumen y leer el mismo pedido desde un pod nuevo.

## 059 · StorageClass

**Introducción** · ¿Cómo consigues que Kubernetes cree automáticamente un disco cuando despliegas otra base de datos?

Aprenderás a definir qué almacenamiento se crea, dónde se ubica y qué ocurre al liberarlo. Una clase incorrecta puede dejar la solicitud pendiente o causar pérdidas inesperadas.

*Temas relacionados con CKA · CKAD*

- **291** · Preparar un laboratorio CSI con aprovisionamiento, expansión y snapshots
- **292** · Elegir una clase predeterminada y política de recuperación
- **293** · Interpretar WaitForFirstConsumer y topología
- **294** · Diagnóstico · Una clase inexistente bloquea el aprovisionamiento
- **295** · Laboratorio · Crear consumidor y demostrar dónde se aprovisionó el volumen

**Cierre** · Prepararás almacenamiento automático para nuevas instalaciones de la tienda.

**Evidencia** · Crear consumidor y demostrar dónde se aprovisionó el volumen.

## 060 · Controladores CSI

**Introducción** · ¿Por qué el pod no puede utilizar su disco si Kubernetes ya le asignó un volumen?

Aprenderás a distinguir la creación, conexión y montaje del almacenamiento. Si confundes estas etapas, podrías investigar permisos cuando el problema está en la conexión del disco.

*Temas relacionados con CKA · CKAD*

- **296** · Comprobar el controlador CSI, el plugin de nodo y sus componentes auxiliares
- **297** · Seguir creación, conexión y montaje
- **298** · Leer VolumeAttachment y eventos del kubelet
- **299** · Diagnóstico · Diferenciar FailedAttachVolume de FailedMount
- **300** · Laboratorio · Recuperar un montaje y verificar escritura con el usuario de la API

**Cierre** · Diagnosticarás un fallo de montaje y comprobarás que la aplicación vuelve a escribir pedidos.

**Evidencia** · Recuperar un montaje y verificar escritura con el usuario de la API.

## 061 · StatefulSet

**Introducción** · ¿Cómo recupera una réplica de la base de datos su nombre y sus datos cuando Kubernetes la reemplaza?

Un StatefulSet mantiene una identidad estable para cada réplica y permite asociarle almacenamiento propio. Una actualización puede bloquearse si una réplica no está preparada.

*Temas relacionados con CKA · CKAD*

- **301** · Crear un Service headless para nombres estables
- **302** · Relacionar ordinal y volumeClaimTemplates
- **303** · Observar arranque ordenado y sustitución
- **304** · Diagnóstico · Una réplica no preparada detiene la actualización
- **305** · Laboratorio · Restaurar la revisión funcional y verificar identidad y datos

**Cierre** · Recuperarás una versión funcional de la base de datos y comprobarás que conserva sus pedidos.

**Evidencia** · Restaurar la revisión funcional y verificar identidad y datos.

## 062 · Capacidad y rendimiento del disco

**Introducción** · ¿Por qué la tienda tarda en guardar pedidos si todavía queda espacio en el disco?

Medir la latencia y la capacidad permite distinguir un disco lento de uno lleno. Ampliar el volumen sin verificar el sistema de archivos puede dejar espacio inutilizable.

*Temas relacionados con CKA · CKAD*

- **306** · Medir latencia de escritura y espacio disponible
- **307** · Comprobar si la clase permite expansión
- **308** · Ampliar el PVC y observar el sistema de archivos
- **309** · Diagnóstico · FileSystemResizePending persiste tras ampliar el volumen
- **310** · Laboratorio · Comprobar tamaño efectivo y conservar los datos originales

**Cierre** · Ampliarás el almacenamiento de la tienda antes de una promoción y verificarás su capacidad efectiva.

**Evidencia** · Comprobar tamaño efectivo y conservar los datos originales.

## 063 · Instantáneas de volumen

**Introducción** · ¿Cómo puedes recuperar los datos originales si una actualización modifica archivos importantes?

Las instantáneas permiten recuperar un volumen en un estado anterior. Si la aplicación estaba escribiendo, los datos restaurados podrían quedar inconsistentes.

*Temas relacionados con CKA · CKAD*

- **311** · Verificar CRDs, controlador de snapshots y compatibilidad del driver CSI
- **312** · Separar consistencia de disco y de aplicación
- **313** · Crear VolumeSnapshot durante una pausa de escrituras
- **314** · Diagnóstico · La instantánea nunca alcanza readyToUse
- **315** · Laboratorio · Restaurar a otro PVC y comparar el contenido

**Cierre** · Restaurarás una instantánea en otro volumen y compararás su contenido antes de utilizarlo.

**Evidencia** · Restaurar a otro PVC y comparar el contenido.

## 064 · Recuperación de pedidos

**Introducción** · ¿Cuántos pedidos perderías si la base de datos dejara de funcionar ahora mismo?

Medir cuánto tardas en recuperar los datos y qué transacciones pierdes permite evaluar tus respaldos. Una copia aparentemente correcta podría omitir compras recientes.

*Temas relacionados con CKA · CKAD*

- **316** · Decidir entre una base externa y una administrada en el clúster
- **317** · Definir pérdida tolerable de datos y tiempo de recuperación
- **318** · Crear copia lógica y registrar el último pedido
- **319** · Diagnóstico · La copia restaura tablas pero omite transacciones recientes
- **320** · Laboratorio · Recuperar en un entorno aislado y medir RPO y RTO reales

**Cierre** · Simularás una avería y comprobarás cuál fue el último pedido recuperado.

**Evidencia** · Recuperar en un entorno aislado y medir RPO y RTO reales.
