# Redes y comunicaciones

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 044 · Red entre pods

**Introducción** · ¿Por qué dos pods se comunican en el mismo nodo pero fallan cuando están en servidores distintos?

Seguir las rutas de red te permite localizar dónde se interrumpe una petición entre pods. Sin esa información, podrías atribuirle a la aplicación un fallo de conectividad.

*Temas relacionados con CKNE · CKA*

- **216** · Seguir interfaces y rutas desde un pod
- **217** · Comparar comunicación local y entre nodos
- **218** · Observar cómo cambia una IP al reemplazar un pod
- **219** · Diagnóstico · Solo fallan peticiones que cruzan nodos
- **220** · Laboratorio · Levantar una matriz de conectividad por origen y destino

**Cierre** · Identificarás qué nodos tienen problemas para comunicarse con el servicio de pedidos.

**Evidencia** · Levantar una matriz de conectividad por origen y destino.

## 045 · CNI e IPAM

**Introducción** · ¿Por qué un pod nuevo no consigue una dirección IP aunque tenga CPU y memoria disponibles?

Kubernetes utiliza componentes de red para conectar los pods y asignarles direcciones IP. Si se agotan las direcciones, las nuevas réplicas no podrán iniciar correctamente.

*Temas relacionados con CKNE · CKA*

- **221** · Seguir la creación de red del sandbox
- **222** · Asignar y liberar IP desde un rango
- **223** · Examinar configuración y registros del agente CNI
- **224** · Diagnóstico · FailedCreatePodSandBox por agotamiento de direcciones
- **225** · Laboratorio · Comprobar que vuelve a asignarse una IP tras recuperar capacidad

**Cierre** · Comprobarás que las réplicas vuelvan a recibir direcciones después de ampliar el rango disponible.

**Evidencia** · Comprobar que vuelve a asignarse una IP tras recuperar capacidad.

## 046 · Service y ClusterIP

**Introducción** · ¿Cómo encuentra la tienda al catálogo cuando Kubernetes reemplaza su pod y cambia su dirección IP?

Un Service proporciona un destino estable y distribuye conexiones entre réplicas. Si configuras mal el puerto de destino, las peticiones no llegarán a la aplicación.

*Temas relacionados con CKNE · CKA*

- **226** · Dar un destino estable al catálogo
- **227** · Conectar port 80 con targetPort 8080
- **228** · Seguir conexiones nuevas hacia distintas réplicas
- **229** · Diagnóstico · El Service responde con conexión rechazada por targetPort erróneo
- **230** · Laboratorio · Contrastar acceso por IP de pod y por Service

**Cierre** · Conectarás el puerto 80 del catálogo con el puerto 8080 de sus contenedores.

**Evidencia** · Contrastar acceso por IP de pod y por Service.

## 047 · EndpointSlices

**Introducción** · ¿Por qué el Service de pedidos se queda sin destinos si sus tres pods siguen funcionando?

Los EndpointSlices muestran qué destinos tiene un Service y en qué estado se encuentran. Si las etiquetas no coinciden, ninguna réplica recibirá tráfico por esa vía.

*Temas relacionados con CKNE · CKA*

- **231** · Relacionar selector, dirección y puerto
- **232** · Leer ready, serving y terminating
- **233** · Retirar temporalmente una réplica del tráfico
- **234** · Diagnóstico · El Service se queda sin endpoints por etiquetas incompatibles
- **235** · Laboratorio · Recuperar un destino y verificar que solo recibe tráfico al estar listo

**Cierre** · Verificarás que una réplica recuperada reciba peticiones cuando esté lista para atenderlas.

**Evidencia** · Recuperar un destino y verificar que solo recibe tráfico al estar listo.

## 048 · CoreDNS

**Introducción** · ¿Por qué puedes consultar el catálogo mediante su dirección IP pero falla cuando utilizas su nombre?

CoreDNS permite encontrar servicios de Kubernetes por nombre. Si desconoces cómo se resuelven las consultas, podrías confundir un nombre inexistente con una interrupción de la red.

*Temas relacionados con CKNE · CKA*

- **236** · Resolver nombres cortos y nombres completos
- **237** · Leer resolv.conf, búsqueda y ndots
- **238** · Seguir consultas internas y reenvío externo
- **239** · Diagnóstico · Distinguir NXDOMAIN, SERVFAIL y timeout
- **240** · Laboratorio · Probar nombres dentro y fuera del namespace tras corregir DNS

**Cierre** · Diagnosticarás por qué la aplicación de pedidos no encuentra el catálogo de otro namespace.

**Evidencia** · Probar nombres dentro y fuera del namespace tras corregir DNS.

## 049 · kube-proxy y rutas de servicio

**Introducción** · ¿Por qué la dirección del Service funciona desde todos los nodos excepto uno?

Cada nodo necesita mecanismos que dirijan las conexiones del Service hacia sus destinos. Si las reglas quedan desactualizadas, algunas peticiones podrían fallar aunque los pods estén disponibles.

*Temas relacionados con CKNE · CKA*

- **241** · Ubicar la implementación de Service de cada nodo
- **242** · Comparar reglas de proxy y alternativas eBPF
- **243** · Relacionar conexiones persistentes y selección de destino
- **244** · Diagnóstico · ClusterIP falla en un nodo aunque las IP directas funcionan
- **245** · Laboratorio · Contrastar reglas y endpoints antes y después de sincronizar

**Cierre** · Compararás las reglas de dos nodos para localizar un fallo de encaminamiento.

**Evidencia** · Contrastar reglas y endpoints antes y después de sincronizar.

## 050 · NodePort

**Introducción** · ¿Por qué el mismo puerto permite entrar a la tienda desde un nodo y rechaza conexiones desde otro?

NodePort permite acceder a un Service mediante las direcciones de los nodos. Si desconoces su política de tráfico, podrías enviar clientes a nodos sin destinos locales disponibles.

*Temas relacionados con CKNE · CKA*

- **246** · Seguir el puerto expuesto en cada nodo
- **247** · Comparar dirección interna y dirección accesible
- **248** · Examinar conservación de IP con externalTrafficPolicy
- **249** · Diagnóstico · Local descarta tráfico en nodos sin destino local
- **250** · Laboratorio · Comparar resultados por nodo con Cluster y Local

**Cierre** · Elegirás qué nodos deben recibir conexiones externas cuando necesites conservar la dirección IP del cliente.

**Evidencia** · Comparar resultados por nodo con Cluster y Local.

## 051 · Balanceador externo

**Introducción** · ¿Por qué la tienda sigue sin dirección pública aunque sus dos copias funcionan?

Aprenderás cómo Kubernetes solicita un balanceador al proveedor y qué destinos reciben conexiones. Sin ese soporte, la dirección externa puede quedar pendiente.

*Temas relacionados con CKNE · CKA*

- **251** · Distinguir proveedor, balanceador y backend
- **252** · Preparar soporte de LoadBalancer en el laboratorio
- **253** · Entender un único destino y cuándo añadir otro
- **254** · Diagnóstico · EXTERNAL-IP permanece en Pending
- **255** · Laboratorio · Publicar dos destinos sanos y medir conexiones nuevas por destino

**Cierre** · Comprobarás cómo se distribuyen las conexiones nuevas durante la promoción.

**Evidencia** · Publicar dos destinos sanos y medir conexiones nuevas por destino.

## 052 · Ingress y controlador

**Introducción** · ¿Por qué la tienda abre correctamente pero devuelve un error 404 al enviar un pedido?

Aprenderás cómo el controlador interpreta las reglas de entrada y dirige cada solicitud al servicio correspondiente. Una regla incorrecta puede impedir que los pedidos lleguen a la aplicación.

*Temas relacionados con CKNE · CKA*

- **256** · Instalar el controlador de ensayo y distinguirlo del recurso Ingress
- **257** · Seleccionar IngressClass y backend
- **258** · Enrutar por host y prefijo hacia pedidos
- **259** · Diagnóstico · 404 por host erróneo frente a 503 sin endpoints
- **260** · Laboratorio · Seguir POST /pedidos hasta 8080 y devolver 201 al cliente

**Cierre** · Seguirás una compra desde el navegador hasta el puerto 8080 de la aplicación.

**Evidencia** · Seguir POST /pedidos hasta 8080 y devolver 201 al cliente.

## 053 · TLS en la entrada

**Introducción** · ¿Por qué el navegador advierte que la conexión es insegura si ya instalaste un certificado?

Aprenderás cómo se selecciona y valida el certificado HTTPS de la tienda. Una configuración incorrecta puede presentar al cliente un certificado que pertenece a otro dominio.

*Temas relacionados con CKNE · CKA*

- **261** · Identificar dónde termina HTTPS
- **262** · Crear un Secret TLS con certificado de laboratorio
- **263** · Entender SNI, SAN y cadena de confianza
- **264** · Diagnóstico · El controlador presenta el certificado predeterminado
- **265** · Laboratorio · Renovar el certificado y verificar el nombre desde el cliente

**Cierre** · Renovarás el certificado de producción y comprobarás su validez desde el navegador.

**Evidencia** · Renovar el certificado y verificar el nombre desde el cliente.

## 054 · Gateway API

**Introducción** · ¿Por qué una ruta aceptada por Kubernetes no consigue enviar pedidos al servicio de otro equipo?

Aprenderás a separar la infraestructura de entrada de las reglas de cada aplicación. Sin los permisos adecuados, una ruta puede quedar sin acceso al servicio de destino.

*Temas relacionados con CKNE · CKA*

- **266** · Instalar una implementación compatible y sus recursos
- **267** · Separar GatewayClass, Gateway y HTTPRoute
- **268** · Vincular listeners, rutas y referencias entre namespaces
- **269** · Diagnóstico · ResolvedRefs falla al faltar ReferenceGrant
- **270** · Laboratorio · Validar Accepted, Programmed y una compra de extremo a extremo

**Cierre** · Compartirás una entrada pública entre los equipos de catálogo y pedidos.

**Evidencia** · Validar Accepted, Programmed y una compra de extremo a extremo.

## 055 · Políticas de red

**Introducción** · ¿Cómo impides que el catálogo consulte directamente la base de datos de pedidos sin interrumpir las compras?

Aprenderás a limitar las comunicaciones entre aplicaciones mediante políticas de Kubernetes. Una restricción mal diseñada puede bloquear incluso la búsqueda de servicios por nombre.

*Temas relacionados con CKNE · CKS*

- **271** · Preparar un perfil de laboratorio con CNI que aplique NetworkPolicy y verificarlo
- **272** · Aplicar denegación inicial en un entorno de ensayo
- **273** · Permitir DNS y comunicaciones mínimas de la tienda
- **274** · Diagnóstico · La API llega por IP pero la política bloquea DNS
- **275** · Laboratorio · Probar flujos permitidos y prohibidos con clientes separados

**Cierre** · Aislarás los componentes de la tienda y verificarás qué conexiones siguen permitidas.

**Evidencia** · Probar flujos permitidos y prohibidos con clientes separados.

## 056 · Latencia y reintentos

**Introducción** · ¿Qué sucede si el pago se completa pero la tienda tarda demasiado en recibir la confirmación?

Aprenderás a localizar demoras y coordinar los reintentos entre servicios. Sin identificar cada operación, una solicitud repetida podría provocar un segundo cobro.

*Temas relacionados con CKNE*

- **276** · Separar tiempo de conexión y tiempo de respuesta
- **277** · Propagar un identificador por todas las capas
- **278** · Coordinar plazos, reintentos e idempotencia
- **279** · Diagnóstico · 502 por respuesta inválida y 504 por espera agotada
- **280** · Laboratorio · Simular una dependencia lenta y verificar que no hay cobros dobles

**Cierre** · Simularás una demora del proveedor de pagos y comprobarás que Ana paga una sola vez.

**Evidencia** · Simular una dependencia lenta y verificar que no hay cobros dobles.
