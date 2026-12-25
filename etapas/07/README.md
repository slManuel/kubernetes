# Seguridad e identidad

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 065 · Modelo de amenazas

**Introducción** · ¿Por qué una herramienta de pruebas puede consultar los pedidos reales de los clientes?

Identificar quién accede a cada dato permite decidir dónde aplicar controles de seguridad. Sin ese análisis, una conexión innecesaria podría exponer información privada.

*Temas relacionados con KCSA · CKS*

- **321** · Inventariar datos, identidades y puntos de entrada
- **322** · Trazar límites de confianza entre comprador, tienda y clúster
- **323** · Distinguir controles de infraestructura y aplicación
- **324** · Diagnóstico · Una herramienta de pruebas alcanza datos de producción
- **325** · Laboratorio · Demostrar aislamiento con una matriz de accesos esperados

**Cierre** · Comprobarás que el entorno de pruebas permanece aislado de los datos de producción.

**Evidencia** · Demostrar aislamiento con una matriz de accesos esperados.

## 066 · Autenticación

**Introducción** · ¿Por qué Kubernetes rechaza tus credenciales si ayer podías administrar el clúster?

Comprender cómo Kubernetes verifica tu identidad permite detectar credenciales vencidas o destinadas a otro servicio. Sin comprobarlo, podrías modificar permisos que ya eran correctos.

*Temas relacionados con KCSA · CKS*

- **326** · Identificar usuarios, grupos y credenciales de cliente
- **327** · Leer contexto y vigencia de un certificado
- **328** · Seguir el inicio de sesión con un proveedor OIDC
- **329** · Diagnóstico · Unauthorized por token vencido o audiencia incorrecta
- **330** · Laboratorio · Renovar la sesión y comprobar la identidad efectiva

**Cierre** · Recuperarás el acceso al clúster y confirmarás con qué identidad estás trabajando.

**Evidencia** · Renovar la sesión y comprobar la identidad efectiva.

## 067 · ServiceAccounts

**Introducción** · ¿Por qué una aplicación pierde acceso a Kubernetes después de varias horas funcionando correctamente?

Las cuentas de servicio identifican aplicaciones ante Kubernetes. Si una aplicación conserva una credencial caducada, sus solicitudes fallarán aunque Kubernetes haya generado una nueva.

*Temas relacionados con KCSA · CKS*

- **331** · Asignar una identidad propia a la API
- **332** · Montar tokens proyectados de duración limitada
- **333** · Desactivar el montaje automático cuando no se necesita
- **334** · Diagnóstico · El cliente conserva un token caducado tras la rotación
- **335** · Laboratorio · Comprobar renovación sin registrar el contenido del token

**Cierre** · Verificarás que la aplicación renueva sus credenciales sin interrumpir el servicio ni exponerlas.

**Evidencia** · Comprobar renovación sin registrar el contenido del token.

## 068 · RBAC por namespace

**Introducción** · ¿Por qué el equipo de soporte puede listar los pods pero no consultar sus registros?

Kubernetes distingue los permisos para consultar pods de los necesarios para leer sus registros. Confundirlos puede impedir un diagnóstico o conceder acceso excesivo.

*Temas relacionados con KCSA · CKS*

- **336** · Traducir acciones a recursos, verbos y subrecursos
- **337** · Vincular Role y RoleBinding al equipo de soporte
- **338** · Verificar permisos efectivos con kubectl auth can-i
- **339** · Diagnóstico · Forbidden al consultar pods/log pese a poder listar pods
- **340** · Laboratorio · Permitir lectura de registros sin acceso a Secrets

**Cierre** · Permitirás que soporte investigue fallos de la tienda sin consultar sus credenciales privadas.

**Evidencia** · Permitir lectura de registros sin acceso a Secrets.

## 069 · Permisos de clúster

**Introducción** · ¿Por qué un desarrollador sigue accediendo a producción después de retirarle los permisos locales?

Los permisos de Kubernetes se acumulan y pueden abarcar todo el clúster. Revisar únicamente un espacio de nombres puede ocultar autorizaciones globales que siguen vigentes.

*Temas relacionados con KCSA · CKS*

- **341** · Distinguir ClusterRole de ClusterRoleBinding
- **342** · Reutilizar permisos en un único espacio de nombres
- **343** · Auditar comodines y permisos heredados
- **344** · Diagnóstico · Un permiso global sobrevive al borrar un enlace local
- **345** · Laboratorio · Retirar el acceso sobrante y repetir pruebas positivas y negativas

**Cierre** · Auditarás los accesos de un colaborador y retirarás los permisos que ya no necesita.

**Evidencia** · Retirar el acceso sobrante y repetir pruebas positivas y negativas.

## 070 · SecurityContext

**Introducción** · ¿Por qué la tienda deja de funcionar cuando intentas ejecutarla sin privilegios de administrador?

Configurar el usuario y los permisos del contenedor reduce los riesgos de seguridad. Si restringes la escritura sin preparar rutas adecuadas, la aplicación podría fallar.

*Temas relacionados con KCSA · CKS*

- **346** · Fijar UID, grupo y permisos de volumen
- **347** · Eliminar capacidades y evitar elevación de privilegios
- **348** · Usar raíz de solo lectura y rutas temporales
- **349** · Diagnóstico · Permission denied al crear archivos de caché
- **350** · Laboratorio · Arrancar la tienda sin root y validar una compra

**Cierre** · Ejecutarás la tienda sin privilegios de administrador y verificarás que puede guardar su caché y completar una compra.

**Evidencia** · Arrancar la tienda sin root y validar una compra.

## 071 · Aislamiento del sistema operativo

**Introducción** · ¿Por qué el contenedor arranca en un nodo y en otro ni siquiera inicia?

Los perfiles de seguridad limitan lo que un contenedor puede hacer en Linux. Si el nodo carece del perfil solicitado, podrías confundir el rechazo con un fallo de la aplicación.

*Temas relacionados con KCSA · CKS*

- **351** · Diferenciar namespaces Linux y namespaces Kubernetes
- **352** · Aplicar seccomp RuntimeDefault
- **353** · Comprobar compatibilidad de perfiles AppArmor
- **354** · Diagnóstico · El nodo no tiene el perfil solicitado
- **355** · Laboratorio · Distinguir rechazo del runtime y fallo del programa usando registros

**Cierre** · Investigarás por qué la tienda deja de arrancar al cambiar de nodo.

**Evidencia** · Distinguir rechazo del runtime y fallo del programa usando registros.

## 072 · Pod Security Admission

**Introducción** · ¿Por qué Kubernetes acepta tu Deployment pero no crea ningún pod?

Las restricciones de seguridad se aplican al crear los pods. Si desconoces sus requisitos, una actualización puede dejarte sin réplicas nuevas.

*Temas relacionados con KCSA · CKS*

- **356** · Comparar niveles privileged, baseline y restricted
- **357** · Aplicar etiquetas de auditoría y advertencia al namespace
- **358** · Evaluar manifiestos antes de activar enforce
- **359** · Diagnóstico · Deployment aceptado y ReplicaSet con FailedCreate por pods restringidos
- **360** · Laboratorio · Corregir la plantilla manteniendo el nivel de protección

**Cierre** · Corregirás la configuración de la tienda sin reducir la protección del entorno.

**Evidencia** · Corregir la plantilla manteniendo el nivel de protección.

## 073 · Políticas y webhooks de admisión

**Introducción** · ¿Cómo puede la caída de un servicio de validación impedir que publiques una actualización?

Kubernetes puede consultar servicios externos antes de aceptar cambios. Si configuras mal su alcance o el tratamiento de fallos, podrías bloquear operaciones esenciales.

*Temas relacionados con KCSA · CKS*

- **361** · Ordenar mutación y validación en la API
- **362** · Validar etiquetas con una política declarativa
- **363** · Configurar alcance, tiempo de espera y tratamiento de fallos
- **364** · Diagnóstico · Un webhook sin endpoints bloquea publicaciones
- **365** · Laboratorio · Recuperar el servicio de validación y probar una regla de rechazo

**Cierre** · Recuperarás las publicaciones de la tienda cuando falle el servicio de validación.

**Evidencia** · Recuperar el servicio de validación y probar una regla de rechazo.

## 074 · Protección de secretos

**Introducción** · ¿Por qué Kubernetes ya no puede leer las contraseñas guardadas después de cambiar las claves de cifrado?

Proteger los datos almacenados exige conservar acceso a las claves anteriores durante la transición. Si las retiras demasiado pronto, algunos secretos quedarán ilegibles.

*Temas relacionados con KCSA · CKS*

- **366** · Distinguir transporte seguro y cifrado en reposo
- **367** · Planificar cifrado de recursos almacenados en etcd
- **368** · Rotar claves conservando acceso a datos anteriores
- **369** · Diagnóstico · Falla la lectura de secretos tras cambiar de proveedor
- **370** · Laboratorio · Verificar lectura y rotación con valores ficticios en un clúster aislado

**Cierre** · Renovarás las claves del clúster sin perder acceso a las credenciales de la tienda.

**Evidencia** · Verificar lectura y rotación con valores ficticios en un clúster aislado.

## 075 · Cadena de suministro

**Introducción** · ¿Cómo compruebas que la imagen que vas a desplegar es exactamente la que aprobó tu equipo?

Verificar la procedencia y la firma de una imagen permite detectar sustituciones. Sin revisar también sus paquetes, podrías desplegar una versión legítima con vulnerabilidades conocidas.

*Temas relacionados con KCSA · CKS*

- **371** · Generar inventario de paquetes de la imagen
- **372** · Evaluar vulnerabilidades y actualizar la base
- **373** · Verificar firma, procedencia y digest del artefacto
- **374** · Diagnóstico · Una política rechaza una imagen cuya firma no corresponde
- **375** · Laboratorio · Publicar la versión corregida y conservar prueba de validación

**Cierre** · Validarás una nueva versión de la tienda antes de lanzar la promoción.

**Evidencia** · Publicar la versión corregida y conservar prueba de validación.

## 076 · Auditoría y respuesta

**Introducción** · ¿Quién modificó los permisos de la tienda y cómo puedes demostrarlo?

La auditoría permite reconstruir qué identidad realizó cada operación en Kubernetes. Si omites eventos importantes, podrías perder las pruebas necesarias para explicar un incidente.

*Temas relacionados con KCSA · CKS*

- **376** · Elegir eventos y niveles de auditoría sin capturar secretos
- **377** · Correlacionar identidad, verbo y recurso modificado
- **378** · Aislar una carga de laboratorio preservando evidencias
- **379** · Diagnóstico · Faltan eventos por una regla de auditoría demasiado amplia
- **380** · Laboratorio · Reconstruir una modificación no autorizada simulada y comprobar su reversión

**Cierre** · Investigarás un cambio de permisos no autorizado y comprobarás su reversión.

**Evidencia** · Reconstruir una modificación no autorizada simulada y comprobar su reversión.
