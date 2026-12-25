# Administración y mantenimiento

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 085 · Preparación de hosts

**Introducción** · ¿Por qué Kubernetes rechaza un servidor recién instalado que aparentemente funciona bien?

Aprenderás a preparar servidores con configuraciones compatibles y reproducibles. Las diferencias de versiones, red o gestión de recursos pueden impedir que Kubernetes funcione correctamente.

*Temas relacionados con CKA*

- **421** · Preparar máquinas independientes de kind y elegir versiones compatibles
- **422** · Preparar nombres, hora, puertos y direcciones estables
- **423** · Alinear cgroups, swap y configuración de containerd
- **424** · Diagnóstico · Las comprobaciones previas de kubeadm detectan conflictos
- **425** · Laboratorio · Documentar una plantilla reproducible de máquina limpia

**Cierre** · Prepararás máquinas nuevas para ampliar el clúster de la tienda.

**Evidencia** · Documentar una plantilla reproducible de máquina limpia.

## 086 · Inicialización con kubeadm

**Introducción** · ¿Qué sucede cuando intentas crear un clúster y el servidor de la API nunca responde?

Aprenderás cómo arranca el plano de control y cómo comprobar sus componentes. Sin identificar dónde se detuvo el arranque, podrías repetir la instalación sin resolver el problema.

*Temas relacionados con CKA*

- **426** · Definir endpoint de control y rangos de red
- **427** · Ejecutar init y proteger la configuración administrativa
- **428** · Identificar pods estáticos y sus manifiestos locales
- **429** · Diagnóstico · El plano de control no supera wait-control-plane
- **430** · Laboratorio · Comprobar readyz y registros del runtime antes de continuar

**Cierre** · Investigarás una instalación fallida antes de incorporar los servidores de la tienda.

**Evidencia** · Comprobar readyz y registros del runtime antes de continuar.

## 087 · Incorporación de nodos

**Introducción** · ¿Por qué un servidor nuevo no consigue unirse al clúster aunque tiene conexión de red?

Aprenderás cómo Kubernetes verifica la identidad de los nodos y establece su comunicación. Un certificado incorrecto o una credencial vencida puede impedir su incorporación.

*Temas relacionados con CKA*

- **431** · Instalar el CNI compatible con los rangos elegidos
- **432** · Seguir descubrimiento, confianza inicial y solicitud de certificado
- **433** · Unir un nodo y verificar sus componentes
- **434** · Diagnóstico · kubeadm join falla por token vencido o CA incorrecta
- **435** · Laboratorio · Renovar el mecanismo de unión y programar una carga de prueba

**Cierre** · Incorporarás un servidor adicional y comprobarás que puede ejecutar la aplicación de pedidos.

**Evidencia** · Renovar el mecanismo de unión y programar una carga de prueba.

## 088 · Alta disponibilidad del plano de control

**Introducción** · ¿Podrías seguir administrando la tienda si se apaga uno de los servidores del plano de control?

Aprenderás a distribuir los componentes de control y conservar la mayoría necesaria para guardar cambios. Una arquitectura incorrecta puede dejar al clúster sin capacidad de administración.

*Temas relacionados con CKA*

- **436** · Comparar etcd apilado y externo
- **437** · Preparar un endpoint estable entre servidores de API
- **438** · Agregar miembros manteniendo mayoría disponible
- **439** · Diagnóstico · El balanceador sigue enviando solicitudes a una API no preparada
- **440** · Laboratorio · Retirar un servidor de ensayo y probar lecturas y escrituras

**Cierre** · Simularás la caída de un servidor y verificarás que todavía puedes modificar despliegues.

**Evidencia** · Retirar un servidor de ensayo y probar lecturas y escrituras.

## 089 · Operación de etcd

**Introducción** · ¿Por qué Kubernetes deja de aceptar cambios aunque los pods de la tienda siguen funcionando?

Aprenderás a vigilar y mantener etcd, donde Kubernetes guarda el estado del clúster. Si agota su espacio disponible, puede bloquear nuevas escrituras.

*Temas relacionados con CKA*

- **441** · Medir salud, líder, tamaño y latencia de persistencia
- **442** · Verificar una copia de seguridad antes del mantenimiento
- **443** · Distinguir compactación del historial y desfragmentación
- **444** · Diagnóstico · Alarma NOSPACE bloquea escrituras
- **445** · Laboratorio · Recuperar capacidad en el laboratorio y comprobar una escritura

**Cierre** · Recuperarás capacidad en etcd y comprobarás que puedes actualizar la tienda.

**Evidencia** · Recuperar capacidad en el laboratorio y comprobar una escritura.

## 090 · Restauración del clúster

**Introducción** · ¿Por qué después de restaurar el clúster aparecen los despliegues pero faltan los pedidos de los clientes?

Aprenderás a recuperar por separado el estado de Kubernetes y los datos de la aplicación. Confundir ambas copias puede dejar la tienda funcionando con información incompleta.

*Temas relacionados con CKA*

- **446** · Separar la copia de etcd de los volúmenes de aplicación
- **447** · Inventariar certificados, claves y configuración de arranque
- **448** · Restaurar el estado en un entorno independiente
- **449** · Diagnóstico · Los controladores observan revisiones obsoletas tras restaurar
- **450** · Laboratorio · Verificar reconciliación y contrastar pedidos con la copia de datos

**Cierre** · Ensayarás una recuperación ante desastres y verificarás que los pedidos coinciden con los respaldos.

**Evidencia** · Verificar reconciliación y contrastar pedidos con la copia de datos.

## 091 · Certificados y tiempo

**Introducción** · ¿Por qué Kubernetes rechaza un certificado que renovaste ayer?

Aprenderás a comprobar identidades, fechas de vigencia y relojes del clúster. Un desfase horario puede impedir la comunicación entre componentes incluso con certificados nuevos.

*Temas relacionados con CKA*

- **451** · Inventariar certificados del plano de control
- **452** · Distinguir renovación manual y rotación de kubelet
- **453** · Revisar solicitudes CSR e identidad antes de aprobar
- **454** · Diagnóstico · x509 falla por caducidad o desfase de reloj
- **455** · Laboratorio · Confirmar vigencia desde el cliente y cada componente afectado

**Cierre** · Investigarás por qué un nodo pierde acceso al servidor de la API después de una renovación.

**Evidencia** · Confirmar vigencia desde el cliente y cada componente afectado.

## 092 · Actualizaciones por etapas

**Introducción** · ¿Qué pasaría si la próxima versión de Kubernetes dejara de aceptar los manifiestos de la tienda?

Aprenderás a detectar incompatibilidades y actualizar el clúster por etapas. Sin comprobar los cambios de versión, podrías impedir el despliegue de la aplicación.

*Temas relacionados con CKA*

- **456** · Consultar compatibilidad de versiones y API retiradas
- **457** · Preparar copia, ensayo y criterios de parada
- **458** · Actualizar plano de control y después trabajadores por lotes
- **459** · Diagnóstico · Un manifiesto usa una API eliminada en el destino
- **460** · Laboratorio · Migrar el recurso y repetir las pruebas de compra

**Cierre** · Migrarás un manifiesto obsoleto y verificarás que Ana todavía puede completar su compra.

**Evidencia** · Migrar el recurso y repetir las pruebas de compra.

## 093 · Reparación del trabajador

**Introducción** · ¿Por qué un nodo sigue sin estar disponible después de liberar espacio en disco?

Aprenderás a distinguir problemas del sistema operativo, del kubelet y del motor de contenedores. Reincorporar un nodo sin comprobar su funcionamiento puede provocar nuevas interrupciones.

*Temas relacionados con CKA*

- **461** · Separar fallos de sistema, kubelet y runtime
- **462** · Interpretar DiskPressure, MemoryPressure y PIDPressure
- **463** · Planificar limpieza y sustitución de un nodo
- **464** · Diagnóstico · El nodo sigue NotReady después de liberar disco
- **465** · Laboratorio · Reincorporar el trabajador solo tras validar red y ejecución

**Cierre** · Decidirás si conviene reparar o reemplazar un servidor antes de devolverle pedidos.

**Evidencia** · Reincorporar el trabajador solo tras validar red y ejecución.

## 094 · Operación de los controladores

**Introducción** · ¿Por qué Kubernetes debería crear tres pods nuevos pero todavía no aparece ninguno?

Aprenderás a localizar el controlador responsable y comprobar si procesa los cambios pendientes. Sin identificar dónde se interrumpe el proceso, podrías investigar equivocadamente al scheduler.

*Temas relacionados con CKA*

- **466** · Localizar el líder activo con Lease
- **467** · Medir retrasos en colas de reconciliación
- **468** · Comparar latencia del scheduler y del controlador
- **469** · Diagnóstico · Hay réplicas deseadas pero no se crean objetos Pod
- **470** · Laboratorio · Seguir la recuperación del líder y confirmar convergencia

**Cierre** · Comprobarás que un nuevo controlador líder recupera las tareas pendientes tras perder al anterior.

**Evidencia** · Seguir la recuperación del líder y confirmar convergencia.
