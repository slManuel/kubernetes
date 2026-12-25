# Seguridad e identidad

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 065 · Modelo de amenazas

- **321** · Inventariar datos, identidades y puntos de entrada
- **322** · Trazar límites de confianza entre comprador, tienda y clúster
- **323** · Distinguir controles de infraestructura y aplicación
- **324** · Diagnóstico · Una herramienta de pruebas alcanza datos de producción
- **325** · Laboratorio · Demostrar aislamiento con una matriz de accesos esperados

**Evidencia** · Demostrar aislamiento con una matriz de accesos esperados.

## 066 · Autenticación

- **326** · Identificar usuarios, grupos y credenciales de cliente
- **327** · Leer contexto y vigencia de un certificado
- **328** · Seguir el inicio de sesión con un proveedor OIDC
- **329** · Diagnóstico · Unauthorized por token vencido o audiencia incorrecta
- **330** · Laboratorio · Renovar la sesión y comprobar la identidad efectiva

**Evidencia** · Renovar la sesión y comprobar la identidad efectiva.

## 067 · ServiceAccounts

- **331** · Asignar una identidad propia a la API
- **332** · Montar tokens proyectados de duración limitada
- **333** · Desactivar el montaje automático cuando no se necesita
- **334** · Diagnóstico · El cliente conserva un token caducado tras la rotación
- **335** · Laboratorio · Comprobar renovación sin registrar el contenido del token

**Evidencia** · Comprobar renovación sin registrar el contenido del token.

## 068 · RBAC por namespace

- **336** · Traducir acciones a recursos, verbos y subrecursos
- **337** · Vincular Role y RoleBinding al equipo de soporte
- **338** · Verificar permisos efectivos con kubectl auth can-i
- **339** · Diagnóstico · Forbidden al consultar pods/log pese a poder listar pods
- **340** · Laboratorio · Permitir lectura de registros sin acceso a Secrets

**Evidencia** · Permitir lectura de registros sin acceso a Secrets.

## 069 · Permisos de clúster

- **341** · Distinguir ClusterRole de ClusterRoleBinding
- **342** · Reutilizar permisos en un único espacio de nombres
- **343** · Auditar comodines y permisos heredados
- **344** · Diagnóstico · Un permiso global sobrevive al borrar un enlace local
- **345** · Laboratorio · Retirar el acceso sobrante y repetir pruebas positivas y negativas

**Evidencia** · Retirar el acceso sobrante y repetir pruebas positivas y negativas.

## 070 · SecurityContext

- **346** · Fijar UID, grupo y permisos de volumen
- **347** · Eliminar capacidades y evitar elevación de privilegios
- **348** · Usar raíz de solo lectura y rutas temporales
- **349** · Diagnóstico · Permission denied al crear archivos de caché
- **350** · Laboratorio · Arrancar la tienda sin root y validar una compra

**Evidencia** · Arrancar la tienda sin root y validar una compra.

## 071 · Aislamiento del sistema operativo

- **351** · Diferenciar namespaces Linux y namespaces Kubernetes
- **352** · Aplicar seccomp RuntimeDefault
- **353** · Comprobar compatibilidad de perfiles AppArmor
- **354** · Diagnóstico · El nodo no tiene el perfil solicitado
- **355** · Laboratorio · Distinguir rechazo del runtime y fallo del programa usando registros

**Evidencia** · Distinguir rechazo del runtime y fallo del programa usando registros.

## 072 · Pod Security Admission

- **356** · Comparar niveles privileged, baseline y restricted
- **357** · Aplicar etiquetas de auditoría y advertencia al namespace
- **358** · Evaluar manifiestos antes de activar enforce
- **359** · Diagnóstico · Deployment aceptado y ReplicaSet con FailedCreate por pods restringidos
- **360** · Laboratorio · Corregir la plantilla manteniendo el nivel de protección

**Evidencia** · Corregir la plantilla manteniendo el nivel de protección.

## 073 · Políticas y webhooks de admisión

- **361** · Ordenar mutación y validación en la API
- **362** · Validar etiquetas con una política declarativa
- **363** · Configurar alcance, tiempo de espera y tratamiento de fallos
- **364** · Diagnóstico · Un webhook sin endpoints bloquea publicaciones
- **365** · Laboratorio · Recuperar el servicio de validación y probar una regla de rechazo

**Evidencia** · Recuperar el servicio de validación y probar una regla de rechazo.

## 074 · Protección de secretos

- **366** · Distinguir transporte seguro y cifrado en reposo
- **367** · Planificar cifrado de recursos almacenados en etcd
- **368** · Rotar claves conservando acceso a datos anteriores
- **369** · Diagnóstico · Falla la lectura de secretos tras cambiar de proveedor
- **370** · Laboratorio · Verificar lectura y rotación con valores ficticios en un clúster aislado

**Evidencia** · Verificar lectura y rotación con valores ficticios en un clúster aislado.

## 075 · Cadena de suministro

- **371** · Generar inventario de paquetes de la imagen
- **372** · Evaluar vulnerabilidades y actualizar la base
- **373** · Verificar firma, procedencia y digest del artefacto
- **374** · Diagnóstico · Una política rechaza una imagen cuya firma no corresponde
- **375** · Laboratorio · Publicar la versión corregida y conservar prueba de validación

**Evidencia** · Publicar la versión corregida y conservar prueba de validación.

## 076 · Auditoría y respuesta

- **376** · Elegir eventos y niveles de auditoría sin capturar secretos
- **377** · Correlacionar identidad, verbo y recurso modificado
- **378** · Aislar una carga de laboratorio preservando evidencias
- **379** · Diagnóstico · Faltan eventos por una regla de auditoría demasiado amplia
- **380** · Laboratorio · Reconstruir una modificación no autorizada simulada y comprobar su reversión

**Evidencia** · Reconstruir una modificación no autorizada simulada y comprobar su reversión.
