# Administración y mantenimiento

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 085 · Preparación de hosts

- **421** · Preparar máquinas independientes de kind y elegir versiones compatibles
- **422** · Preparar nombres, hora, puertos y direcciones estables
- **423** · Alinear cgroups, swap y configuración de containerd
- **424** · Diagnóstico · Las comprobaciones previas de kubeadm detectan conflictos
- **425** · Laboratorio · Documentar una plantilla reproducible de máquina limpia

**Evidencia** · Documentar una plantilla reproducible de máquina limpia.

## 086 · Inicialización con kubeadm

- **426** · Definir endpoint de control y rangos de red
- **427** · Ejecutar init y proteger la configuración administrativa
- **428** · Identificar pods estáticos y sus manifiestos locales
- **429** · Diagnóstico · El plano de control no supera wait-control-plane
- **430** · Laboratorio · Comprobar readyz y registros del runtime antes de continuar

**Evidencia** · Comprobar readyz y registros del runtime antes de continuar.

## 087 · Incorporación de nodos

- **431** · Instalar el CNI compatible con los rangos elegidos
- **432** · Seguir descubrimiento, confianza inicial y solicitud de certificado
- **433** · Unir un nodo y verificar sus componentes
- **434** · Diagnóstico · kubeadm join falla por token vencido o CA incorrecta
- **435** · Laboratorio · Renovar el mecanismo de unión y programar una carga de prueba

**Evidencia** · Renovar el mecanismo de unión y programar una carga de prueba.

## 088 · Alta disponibilidad del plano de control

- **436** · Comparar etcd apilado y externo
- **437** · Preparar un endpoint estable entre servidores de API
- **438** · Agregar miembros manteniendo mayoría disponible
- **439** · Diagnóstico · El balanceador sigue enviando solicitudes a una API no preparada
- **440** · Laboratorio · Retirar un servidor de ensayo y probar lecturas y escrituras

**Evidencia** · Retirar un servidor de ensayo y probar lecturas y escrituras.

## 089 · Operación de etcd

- **441** · Medir salud, líder, tamaño y latencia de persistencia
- **442** · Verificar una copia de seguridad antes del mantenimiento
- **443** · Distinguir compactación del historial y desfragmentación
- **444** · Diagnóstico · Alarma NOSPACE bloquea escrituras
- **445** · Laboratorio · Recuperar capacidad en el laboratorio y comprobar una escritura

**Evidencia** · Recuperar capacidad en el laboratorio y comprobar una escritura.

## 090 · Restauración del clúster

- **446** · Separar la copia de etcd de los volúmenes de aplicación
- **447** · Inventariar certificados, claves y configuración de arranque
- **448** · Restaurar el estado en un entorno independiente
- **449** · Diagnóstico · Los controladores observan revisiones obsoletas tras restaurar
- **450** · Laboratorio · Verificar reconciliación y contrastar pedidos con la copia de datos

**Evidencia** · Verificar reconciliación y contrastar pedidos con la copia de datos.

## 091 · Certificados y tiempo

- **451** · Inventariar certificados del plano de control
- **452** · Distinguir renovación manual y rotación de kubelet
- **453** · Revisar solicitudes CSR e identidad antes de aprobar
- **454** · Diagnóstico · x509 falla por caducidad o desfase de reloj
- **455** · Laboratorio · Confirmar vigencia desde el cliente y cada componente afectado

**Evidencia** · Confirmar vigencia desde el cliente y cada componente afectado.

## 092 · Actualizaciones por etapas

- **456** · Consultar compatibilidad de versiones y API retiradas
- **457** · Preparar copia, ensayo y criterios de parada
- **458** · Actualizar plano de control y después trabajadores por lotes
- **459** · Diagnóstico · Un manifiesto usa una API eliminada en el destino
- **460** · Laboratorio · Migrar el recurso y repetir las pruebas de compra

**Evidencia** · Migrar el recurso y repetir las pruebas de compra.

## 093 · Reparación del trabajador

- **461** · Separar fallos de sistema, kubelet y runtime
- **462** · Interpretar DiskPressure, MemoryPressure y PIDPressure
- **463** · Planificar limpieza y sustitución de un nodo
- **464** · Diagnóstico · El nodo sigue NotReady después de liberar disco
- **465** · Laboratorio · Reincorporar el trabajador solo tras validar red y ejecución

**Evidencia** · Reincorporar el trabajador solo tras validar red y ejecución.

## 094 · Operación de los controladores

- **466** · Localizar el líder activo con Lease
- **467** · Medir retrasos en colas de reconciliación
- **468** · Comparar latencia del scheduler y del controlador
- **469** · Diagnóstico · Hay réplicas deseadas pero no se crean objetos Pod
- **470** · Laboratorio · Seguir la recuperación del líder y confirmar convergencia

**Evidencia** · Seguir la recuperación del líder y confirmar convergencia.
