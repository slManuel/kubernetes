# Arquitectura de Kubernetes

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 018 · Por qué orquestar

**Introducción** · ¿Quién vuelve a levantar la tienda si un servidor falla durante la madrugada?

Aprenderás cómo Kubernetes compara lo que debe funcionar con lo que realmente está funcionando. Sin definir correctamente el resultado esperado, la recuperación puede restaurar una versión equivocada.

*Temas relacionados con KCNA · CKA*

- **086** · Reconstruir el problema de depender de un host
- **087** · Definir clúster, nodo, pod y réplica
- **088** · Comparar recuperación manual y estado deseado
- **089** · Diagnóstico · La tienda se recupera pero vuelve una versión antigua
- **090** · Laboratorio · Elegir entre Compose y Kubernetes con criterios medibles

**Cierre** · Decidirás si la promoción justifica utilizar Kubernetes y medirás cuánto tarda la recuperación.

**Evidencia** · Elegir entre Compose y Kubernetes con criterios medibles.

## 019 · Primer clúster con kind

**Introducción** · ¿Cómo puedes practicar la caída de un servidor de Kubernetes sin arriesgar la tienda real?

Crearás un conjunto local de máquinas simuladas que trabajan juntas y aprenderás a identificar cuál estás administrando. Confundir el entorno puede provocar cambios en el clúster equivocado.

*Temas relacionados con KCNA · CKA*

- **091** · Preparar kubectl, kind y recursos de la máquina
- **092** · Crear un plano de control y tres nodos de trabajo
- **093** · Leer kubeconfig, contexto y namespace activo
- **094** · Diagnóstico · kubectl consulta el clúster equivocado
- **095** · Laboratorio · Recrear el laboratorio y verificar los cuatro nodos

**Cierre** · Ensayarás la pérdida de un nodo de trabajo dentro de un laboratorio reproducible.

**Evidencia** · Recrear el laboratorio y verificar los cuatro nodos.

## 020 · Manifiestos y API

**Introducción** · ¿Por qué Kubernetes acepta la descripción de un pod pero la aplicación todavía no funciona?

Aprenderás a declarar lo que quieres ejecutar y a consultar el resultado real. Sin distinguir ambos estados, podrías dar por terminado un despliegue que todavía presenta errores.

*Temas relacionados con KCNA · CKA*

- **096** · Leer apiVersion, kind, metadata y spec
- **097** · Consultar api-resources y explain y validar con dry-run del servidor
- **098** · Aplicar el pod y explorar get, describe, logs y eventos
- **099** · Diagnóstico · El servidor rechaza una versión o un campo desconocido
- **100** · Laboratorio · Comparar YAML enviado, objeto almacenado y status

**Cierre** · Compararás la configuración enviada con los eventos y el estado del pod que ejecuta la tienda.

**Evidencia** · Comparar YAML enviado, objeto almacenado y status.

## 021 · API server

**Introducción** · ¿Por qué puedes consultar los pedidos de prueba con una cuenta, pero Kubernetes rechaza la consulta de pods con otra?

Aprenderás cómo Kubernetes recibe y autoriza solicitudes. Sin distinguir identidad, permisos y conexión segura, podrías cambiar permisos innecesariamente al investigar un error.

*Temas relacionados con CKA*

- **101** · Seguir una solicitud de kubectl hasta el servidor
- **102** · Distinguir identidad, permisos y admisión
- **103** · Observar respuestas, eventos y registros de la API
- **104** · Diagnóstico · Separar errores TLS, 401 y 403
- **105** · Laboratorio · Probar la misma lectura con dos identidades de laboratorio

**Cierre** · Diagnosticarás por qué un desarrollador no puede consultar los pods de la tienda.

**Evidencia** · Probar la misma lectura con dos identidades de laboratorio.

## 022 · etcd y estado persistente

**Introducción** · ¿Por qué Kubernetes deja de guardar cambios cuando fallan dos de los tres miembros de etcd?

Comprenderás dónde Kubernetes conserva la configuración del clúster y por qué necesita una mayoría disponible. Sin ella, no puede confirmar nuevas escrituras.

*Temas relacionados con CKA*

- **106** · Distinguir objetos del clúster de pedidos comerciales
- **107** · Seguir escrituras, revisiones y lecturas
- **108** · Entender líder, mayoría y pérdida de quórum
- **109** · Diagnóstico · La API lee con lentitud y las escrituras expiran
- **110** · Laboratorio · Interpretar el estado de tres miembros en registros de prueba

**Cierre** · Evaluarás si puedes reemplazar un miembro de etcd durante un mantenimiento.

**Evidencia** · Interpretar el estado de tres miembros en registros de prueba.

## 023 · Controller Manager

**Introducción** · ¿Quién crea otro pod cuando eliminas una de las tres copias de la tienda?

Aprenderás cómo los controladores comparan el estado solicitado con el observado. Sin entender este mecanismo, podrías eliminar repetidamente pods que Kubernetes seguirá recreando.

*Temas relacionados con CKA*

- **111** · Leer un bucle de reconciliación
- **112** · Introducir Deployment, ReplicaSet y propiedad de pods
- **113** · Observar una réplica eliminada y su sustituta
- **114** · Diagnóstico · El controlador deja de reconciliar el estado deseado
- **115** · Laboratorio · Correlacionar propietario, UID y eventos de creación

**Cierre** · Investigarás por qué la tienda mantiene dos réplicas cuando solicitaste tres.

**Evidencia** · Correlacionar propietario, UID y eventos de creación.

## 024 · Scheduler

**Introducción** · ¿Por qué un pod que solicita 500 MiB queda pendiente si dos nodos tienen 400 MiB disponibles cada uno?

Aprenderás cómo Kubernetes selecciona un nodo que cumpla todos los requisitos del pod. Sumar la capacidad disponible de varios nodos puede llevarte a conclusiones equivocadas.

*Temas relacionados con CKA*

- **116** · Leer requests en millicores y MiB frente a la capacidad asignable
- **117** · Separar filtros, puntuación y asignación
- **118** · Observar la elección del nodo en eventos
- **119** · Diagnóstico · Pending por recursos o restricciones incompatibles
- **120** · Laboratorio · Corregir una condición y comprobar el nodo elegido

**Cierre** · Calcularás dónde colocar nuevas réplicas antes de lanzar la promoción.

**Evidencia** · Corregir una condición y comprobar el nodo elegido.

## 025 · Kubelet, CRI y containerd

**Introducción** · ¿Por qué un pod ya tiene nodo asignado, pero su contenedor todavía no arranca?

Conocerás cómo el kubelet de cada nodo solicita la creación de contenedores mediante la interfaz CRI. Sin identificar al responsable, podrías investigar el componente equivocado.

*Temas relacionados con CKA*

- **121** · Ubicar kubelet en cada nodo fuera del pod
- **122** · Seguir llamadas CRI al entorno de ejecución
- **123** · Distinguir sandbox, UID de pod e ID de contenedor
- **124** · Diagnóstico · Kubelet informa que el runtime no está disponible
- **125** · Laboratorio · Cruzar crictl con kubectl y verificar el mismo pod

**Cierre** · Comprobarás si containerd responde cuando varios contenedores dejan de arrancar.

**Evidencia** · Cruzar crictl con kubectl y verificar el mismo pod.

## 026 · Salud del nodo

**Introducción** · ¿Por qué todos los pods de un servidor presentan problemas mientras los demás servidores funcionan bien?

Aprenderás a interpretar las señales que indican si un nodo puede ejecutar aplicaciones. Sin ellas, podrías confundir un problema de red del servidor con un fallo de la tienda.

*Temas relacionados con CKA*

- **126** · Leer condiciones, latidos y Lease
- **127** · Separar un nodo NotReady de un pod no preparado
- **128** · Introducir red de pods, CNI y estado del plugin
- **129** · Diagnóstico · NetworkPluginNotReady frente a pérdida del kubelet
- **130** · Laboratorio · Trazar desde apply hasta el proceso y verificar recuperación

**Cierre** · Decidirás si debes reparar la red del nodo o recuperar su kubelet.

**Evidencia** · Trazar desde apply hasta el proceso y verificar recuperación.
