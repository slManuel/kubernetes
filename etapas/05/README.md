# Redes y comunicaciones

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 044 · Red entre pods

- **216** · Seguir interfaces y rutas desde un pod
- **217** · Comparar comunicación local y entre nodos
- **218** · Observar cómo cambia una IP al reemplazar un pod
- **219** · Diagnóstico · Solo fallan peticiones que cruzan nodos
- **220** · Laboratorio · Levantar una matriz de conectividad por origen y destino

**Evidencia** · Levantar una matriz de conectividad por origen y destino.

## 045 · CNI e IPAM

- **221** · Seguir la creación de red del sandbox
- **222** · Asignar y liberar IP desde un rango
- **223** · Examinar configuración y registros del agente CNI
- **224** · Diagnóstico · FailedCreatePodSandBox por agotamiento de direcciones
- **225** · Laboratorio · Comprobar que vuelve a asignarse una IP tras recuperar capacidad

**Evidencia** · Comprobar que vuelve a asignarse una IP tras recuperar capacidad.

## 046 · Service y ClusterIP

- **226** · Dar un destino estable al catálogo
- **227** · Conectar port 80 con targetPort 8080
- **228** · Seguir conexiones nuevas hacia distintas réplicas
- **229** · Diagnóstico · El Service responde con conexión rechazada por targetPort erróneo
- **230** · Laboratorio · Contrastar acceso por IP de pod y por Service

**Evidencia** · Contrastar acceso por IP de pod y por Service.

## 047 · EndpointSlices

- **231** · Relacionar selector, dirección y puerto
- **232** · Leer ready, serving y terminating
- **233** · Retirar temporalmente una réplica del tráfico
- **234** · Diagnóstico · El Service se queda sin endpoints por etiquetas incompatibles
- **235** · Laboratorio · Recuperar un destino y verificar que solo recibe tráfico al estar listo

**Evidencia** · Recuperar un destino y verificar que solo recibe tráfico al estar listo.

## 048 · CoreDNS

- **236** · Resolver nombres cortos y nombres completos
- **237** · Leer resolv.conf, búsqueda y ndots
- **238** · Seguir consultas internas y reenvío externo
- **239** · Diagnóstico · Distinguir NXDOMAIN, SERVFAIL y timeout
- **240** · Laboratorio · Probar nombres dentro y fuera del namespace tras corregir DNS

**Evidencia** · Probar nombres dentro y fuera del namespace tras corregir DNS.

## 049 · kube-proxy y rutas de servicio

- **241** · Ubicar la implementación de Service de cada nodo
- **242** · Comparar reglas de proxy y alternativas eBPF
- **243** · Relacionar conexiones persistentes y selección de destino
- **244** · Diagnóstico · ClusterIP falla en un nodo aunque las IP directas funcionan
- **245** · Laboratorio · Contrastar reglas y endpoints antes y después de sincronizar

**Evidencia** · Contrastar reglas y endpoints antes y después de sincronizar.

## 050 · NodePort

- **246** · Seguir el puerto expuesto en cada nodo
- **247** · Comparar dirección interna y dirección accesible
- **248** · Examinar conservación de IP con externalTrafficPolicy
- **249** · Diagnóstico · Local descarta tráfico en nodos sin destino local
- **250** · Laboratorio · Comparar resultados por nodo con Cluster y Local

**Evidencia** · Comparar resultados por nodo con Cluster y Local.

## 051 · Balanceador externo

- **251** · Distinguir proveedor, balanceador y backend
- **252** · Preparar soporte de LoadBalancer en el laboratorio
- **253** · Entender un único destino y cuándo añadir otro
- **254** · Diagnóstico · EXTERNAL-IP permanece en Pending
- **255** · Laboratorio · Publicar dos destinos sanos y medir conexiones nuevas por destino

**Evidencia** · Publicar dos destinos sanos y medir conexiones nuevas por destino.

## 052 · Ingress y controlador

- **256** · Instalar el controlador de ensayo y distinguirlo del recurso Ingress
- **257** · Seleccionar IngressClass y backend
- **258** · Enrutar por host y prefijo hacia pedidos
- **259** · Diagnóstico · 404 por host erróneo frente a 503 sin endpoints
- **260** · Laboratorio · Seguir POST /pedidos hasta 8080 y devolver 201 al cliente

**Evidencia** · Seguir POST /pedidos hasta 8080 y devolver 201 al cliente.

## 053 · TLS en la entrada

- **261** · Identificar dónde termina HTTPS
- **262** · Crear un Secret TLS con certificado de laboratorio
- **263** · Entender SNI, SAN y cadena de confianza
- **264** · Diagnóstico · El controlador presenta el certificado predeterminado
- **265** · Laboratorio · Renovar el certificado y verificar el nombre desde el cliente

**Evidencia** · Renovar el certificado y verificar el nombre desde el cliente.

## 054 · Gateway API

- **266** · Instalar una implementación compatible y sus recursos
- **267** · Separar GatewayClass, Gateway y HTTPRoute
- **268** · Vincular listeners, rutas y referencias entre namespaces
- **269** · Diagnóstico · ResolvedRefs falla al faltar ReferenceGrant
- **270** · Laboratorio · Validar Accepted, Programmed y una compra de extremo a extremo

**Evidencia** · Validar Accepted, Programmed y una compra de extremo a extremo.

## 055 · Políticas de red

- **271** · Preparar un perfil de laboratorio con CNI que aplique NetworkPolicy y verificarlo
- **272** · Aplicar denegación inicial en un entorno de ensayo
- **273** · Permitir DNS y comunicaciones mínimas de la tienda
- **274** · Diagnóstico · La API llega por IP pero la política bloquea DNS
- **275** · Laboratorio · Probar flujos permitidos y prohibidos con clientes separados

**Evidencia** · Probar flujos permitidos y prohibidos con clientes separados.

## 056 · Latencia y reintentos

- **276** · Separar tiempo de conexión y tiempo de respuesta
- **277** · Propagar un identificador por todas las capas
- **278** · Coordinar plazos, reintentos e idempotencia
- **279** · Diagnóstico · 502 por respuesta inválida y 504 por espera agotada
- **280** · Laboratorio · Simular una dependencia lenta y verificar que no hay cobros dobles

**Evidencia** · Simular una dependencia lenta y verificar que no hay cobros dobles.
