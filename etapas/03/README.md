# Arquitectura de Kubernetes

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 018 · Por qué orquestar

- **086** · Reconstruir el problema de depender de un host
- **087** · Definir clúster, nodo, pod y réplica
- **088** · Comparar recuperación manual y estado deseado
- **089** · Diagnóstico · La tienda se recupera pero vuelve una versión antigua
- **090** · Laboratorio · Elegir entre Compose y Kubernetes con criterios medibles

**Evidencia** · Elegir entre Compose y Kubernetes con criterios medibles.

## 019 · Primer clúster con kind

- **091** · Preparar kubectl, kind y recursos de la máquina
- **092** · Crear un plano de control y tres nodos de trabajo
- **093** · Leer kubeconfig, contexto y namespace activo
- **094** · Diagnóstico · kubectl consulta el clúster equivocado
- **095** · Laboratorio · Recrear el laboratorio y verificar los cuatro nodos

**Evidencia** · Recrear el laboratorio y verificar los cuatro nodos.

## 020 · Manifiestos y API

- **096** · Leer apiVersion, kind, metadata y spec
- **097** · Consultar api-resources y explain y validar con dry-run del servidor
- **098** · Aplicar el pod y explorar get, describe, logs y eventos
- **099** · Diagnóstico · El servidor rechaza una versión o un campo desconocido
- **100** · Laboratorio · Comparar YAML enviado, objeto almacenado y status

**Evidencia** · Comparar YAML enviado, objeto almacenado y status.

## 021 · API server

- **101** · Seguir una solicitud de kubectl hasta el servidor
- **102** · Distinguir identidad, permisos y admisión
- **103** · Observar respuestas, eventos y registros de la API
- **104** · Diagnóstico · Separar errores TLS, 401 y 403
- **105** · Laboratorio · Probar la misma lectura con dos identidades de laboratorio

**Evidencia** · Probar la misma lectura con dos identidades de laboratorio.

## 022 · etcd y estado persistente

- **106** · Distinguir objetos del clúster de pedidos comerciales
- **107** · Seguir escrituras, revisiones y lecturas
- **108** · Entender líder, mayoría y pérdida de quórum
- **109** · Diagnóstico · La API lee con lentitud y las escrituras expiran
- **110** · Laboratorio · Interpretar el estado de tres miembros en registros de prueba

**Evidencia** · Interpretar el estado de tres miembros en registros de prueba.

## 023 · Controller Manager

- **111** · Leer un bucle de reconciliación
- **112** · Introducir Deployment, ReplicaSet y propiedad de pods
- **113** · Observar una réplica eliminada y su sustituta
- **114** · Diagnóstico · El controlador deja de reconciliar el estado deseado
- **115** · Laboratorio · Correlacionar propietario, UID y eventos de creación

**Evidencia** · Correlacionar propietario, UID y eventos de creación.

## 024 · Scheduler

- **116** · Leer requests en millicores y MiB frente a la capacidad asignable
- **117** · Separar filtros, puntuación y asignación
- **118** · Observar la elección del nodo en eventos
- **119** · Diagnóstico · Pending por recursos o restricciones incompatibles
- **120** · Laboratorio · Corregir una condición y comprobar el nodo elegido

**Evidencia** · Corregir una condición y comprobar el nodo elegido.

## 025 · Kubelet, CRI y containerd

- **121** · Ubicar kubelet en cada nodo fuera del pod
- **122** · Seguir llamadas CRI al entorno de ejecución
- **123** · Distinguir sandbox, UID de pod e ID de contenedor
- **124** · Diagnóstico · Kubelet informa que el runtime no está disponible
- **125** · Laboratorio · Cruzar crictl con kubectl y verificar el mismo pod

**Evidencia** · Cruzar crictl con kubectl y verificar el mismo pod.

## 026 · Salud del nodo

- **126** · Leer condiciones, latidos y Lease
- **127** · Separar un nodo NotReady de un pod no preparado
- **128** · Introducir red de pods, CNI y estado del plugin
- **129** · Diagnóstico · NetworkPluginNotReady frente a pérdida del kubelet
- **130** · Laboratorio · Trazar desde apply hasta el proceso y verificar recuperación

**Evidencia** · Trazar desde apply hasta el proceso y verificar recuperación.
