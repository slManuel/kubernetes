# Almacenamiento y recuperación

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 057 · Vida útil de los datos

- **281** · Clasificar caché, recibos y pedidos
- **282** · Comparar emptyDir en memoria y disco
- **283** · Identificar los riesgos de acoplar datos al host
- **284** · Diagnóstico · El reemplazo del pod pierde archivos necesarios
- **285** · Laboratorio · Construir una tabla de supervivencia por tipo de volumen

**Evidencia** · Construir una tabla de supervivencia por tipo de volumen.

## 058 · PV y PVC

- **286** · Separar volumen disponible y solicitud de espacio
- **287** · Elegir modos de acceso y tipo de volumen
- **288** · Seguir la vinculación estática
- **289** · Diagnóstico · PVC Pending por capacidad o modo incompatible
- **290** · Laboratorio · Vincular un volumen y leer el mismo pedido desde un pod nuevo

**Evidencia** · Vincular un volumen y leer el mismo pedido desde un pod nuevo.

## 059 · StorageClass

- **291** · Preparar un laboratorio CSI con aprovisionamiento, expansión y snapshots
- **292** · Elegir una clase predeterminada y política de recuperación
- **293** · Interpretar WaitForFirstConsumer y topología
- **294** · Diagnóstico · Una clase inexistente bloquea el aprovisionamiento
- **295** · Laboratorio · Crear consumidor y demostrar dónde se aprovisionó el volumen

**Evidencia** · Crear consumidor y demostrar dónde se aprovisionó el volumen.

## 060 · Controladores CSI

- **296** · Comprobar el controlador CSI, el plugin de nodo y sus componentes auxiliares
- **297** · Seguir creación, conexión y montaje
- **298** · Leer VolumeAttachment y eventos del kubelet
- **299** · Diagnóstico · Diferenciar FailedAttachVolume de FailedMount
- **300** · Laboratorio · Recuperar un montaje y verificar escritura con el usuario de la API

**Evidencia** · Recuperar un montaje y verificar escritura con el usuario de la API.

## 061 · StatefulSet

- **301** · Crear un Service headless para nombres estables
- **302** · Relacionar ordinal y volumeClaimTemplates
- **303** · Observar arranque ordenado y sustitución
- **304** · Diagnóstico · Una réplica no preparada detiene la actualización
- **305** · Laboratorio · Restaurar la revisión funcional y verificar identidad y datos

**Evidencia** · Restaurar la revisión funcional y verificar identidad y datos.

## 062 · Capacidad y rendimiento del disco

- **306** · Medir latencia de escritura y espacio disponible
- **307** · Comprobar si la clase permite expansión
- **308** · Ampliar el PVC y observar el sistema de archivos
- **309** · Diagnóstico · FileSystemResizePending persiste tras ampliar el volumen
- **310** · Laboratorio · Comprobar tamaño efectivo y conservar los datos originales

**Evidencia** · Comprobar tamaño efectivo y conservar los datos originales.

## 063 · Instantáneas de volumen

- **311** · Verificar CRDs, controlador de snapshots y compatibilidad del driver CSI
- **312** · Separar consistencia de disco y de aplicación
- **313** · Crear VolumeSnapshot durante una pausa de escrituras
- **314** · Diagnóstico · La instantánea nunca alcanza readyToUse
- **315** · Laboratorio · Restaurar a otro PVC y comparar el contenido

**Evidencia** · Restaurar a otro PVC y comparar el contenido.

## 064 · Recuperación de pedidos

- **316** · Decidir entre una base externa y una administrada en el clúster
- **317** · Definir pérdida tolerable de datos y tiempo de recuperación
- **318** · Crear copia lógica y registrar el último pedido
- **319** · Diagnóstico · La copia restaura tablas pero omite transacciones recientes
- **320** · Laboratorio · Recuperar en un entorno aislado y medir RPO y RTO reales

**Evidencia** · Recuperar en un entorno aislado y medir RPO y RTO reales.
