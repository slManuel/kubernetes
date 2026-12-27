# Ruta de evaluación de Kubernetes

Los 600 episodios se organizan en 120 módulos. Las 120 aperturas, 120 cierres y la bienvenida se cuentan aparte. En el módulo 84 el laboratorio se llama «Dos alertas en la tienda».

Los módulos 1 a 17 son preparación. En particular, construir una máquina virtual y repetir una compra aportan fundamentos para diagnosticar, sin constituir objetivos directos de examen. En el 18 se introduce la orquestación. Del 110 al 115 se integran las competencias. Del 116 al 120 se defienden decisiones en un proyecto propio.

## Contraste con los programas oficiales

Revisión del 27 de diciembre de 2026 por dominios. Las cifras son pesos de examen. Los módulos asociados indican afinidad temática. Cada reto adicional cubre objetivos que los títulos no dejan explícitos. No se ha verificado dominio práctico de cada objetivo ni cobertura de todos los errores posibles.

### Módulo 110 · [KCNA](https://github.com/cncf/curriculum/blob/main/KCNA_Curriculum.pdf)

Fundamentos 44 % · Orquestación 28 % · Entrega 16 % · Arquitectura 12 %.

Enlaza con los módulos 18–45, 57–64, 95–107.

Relaciona una revisión de la tienda con una contribución del ecosistema. Explica quién mantiene el proyecto y cómo se reporta un error reproducible.

### Módulo 111 · [KCSA](https://github.com/cncf/curriculum/blob/main/KCSA_Curriculum.pdf)

Nube 14 % · Componentes 22 % · Fundamentos 22 % · Amenazas 16 % · Plataforma 16 % · Cumplimiento 10 %.

Enlaza con los módulos 21–26, 49, 65–76, 91.

Traza una petición desde la identidad del cliente hasta el dato, documenta fronteras de confianza, controles de malla y evidencia de cumplimiento.

### Módulo 112 · [CKA](https://github.com/cncf/curriculum/blob/main/CKA_Curriculum.pdf)

Discos 10 % · Cargas 15 % · Red 20 % · Arquitectura 25 % · Diagnóstico 30 %.

Enlaza con los módulos 20–26, 38–64, 77–100, 103–109.

Verifica el contexto activo, instala un complemento con Helm y aplica una personalización. Diagnostica un fallo de DNS y demuestra que el servicio vuelve a resolver.

### Módulo 113 · [CKAD](https://github.com/cncf/curriculum/blob/main/CKAD_Curriculum.pdf)

Diseño 20 % · Despliegue 20 % · Observabilidad 15 % · Configuración 25 % · Red 20 %.

Enlaza con los módulos 27–43, 46–55, 68–73, 95–105.

Detecta una API retirada, migra el recurso y compara una entrega azul-verde con una progresiva. Demuestra la reversión sin duplicar pedidos.

### Módulo 114 · [CKS](https://github.com/cncf/curriculum/blob/main/CKS_Curriculum.pdf)

Preparación 15 % · Clúster 15 % · Sistema 10 % · Servicios 20 % · Suministro 20 % · Ejecución 20 %.

Enlaza con los módulos 53–55, 65–76, 85–94, 99.

Comprueba configuración con CIS, metadatos del nodo, inventario de componentes y cifrado entre pods. Vincula evidencias de ejecución con el origen de la imagen.

### Módulo 115 · [CKNE](https://github.com/cncf/curriculum/blob/main/CKNE_Curriculum.pdf)

Infraestructura 15 % · Tráfico avanzado 20 % · Políticas 25 % · Servicios y DNS 25 % · Observabilidad 15 %.

Enlaza con los módulos 44–56, 96–100.

Añade una segunda interfaz en un laboratorio. Documenta selección de ruta, salida controlada y descubrimiento entre clústeres. Compara distribución de peticiones de inferencia y verifica certificados, cifrado y autorización por pod.

## Comprobación por módulo

Cada fila sigue la secuencia de tema, diagnóstico y prueba. El alumno debe explicar qué observó, justificar el cambio y verificar el resultado.

| Módulo | Episodios | Problema para diagnosticar | Evidencia exigida |
|---|---|---|---|
| 001 · La promoción de Manolito Shop | 001–005 | El pago figura dos veces tras reintentar | Dibujar el recorrido y comprobar un único cobro simulado. |
| 002 · El laboratorio local | 006–010 | Comando ausente o ruta equivocada | Restaurar el laboratorio y repetir una compra. |
| 003 · Archivos y permisos | 011–015 | El proceso no puede leer su configuración | Dar acceso mínimo y probar con dos usuarios. |
| 004 · Procesos y servicios | 016–020 | El servicio arranca y termina inmediatamente | Reconstruir el fallo con registros y validar el reinicio. |
| 005 · Recursos del servidor | 021–025 | Quedan gigabytes pero no se crean recibos | Comparar df, df -i y du en un disco de prueba. |
| 006 · Red de la tienda | 026–030 | Distinguir nombre inexistente, rechazo y espera agotada | Localizar la avería con getent, ip y ss. |
| 007 · HTTP y pedidos seguros | 031–035 | El cliente recibe un certificado para otro nombre | Validar el dominio y correlacionar petición y respuesta. |
| 008 · Línea base de rendimiento | 036–040 | La media parece sana pero el p95 empeora | Medir la capacidad inicial y decidir si lanzar la oferta. |
| 009 · Entornos reproducibles | 041–045 | El cliente no llega al socket del daemon | Ejecutar y eliminar un contenedor sin alterar la tienda. |
| 010 · Imágenes y contenedores | 046–050 | El contenedor termina con código cero al arrancar | Demostrar qué datos sobreviven a cada operación. |
| 011 · Dockerfile de la API | 051–055 | COPY no encuentra un archivo del contexto | Construir desde cero y verificar el proceso principal. |
| 012 · Construcciones avanzadas | 056–060 | El nodo devuelve exec format error | Comparar tamaño y arranque de dos imágenes compatibles. |
| 013 · Redes de Docker | 061–065 | El puerto está ocupado o la API solo escucha dentro | Consultar la API desde el host y otro contenedor. |
| 014 · Datos y configuración | 066–070 | Un montaje oculta los archivos de la imagen | Restaurar un volumen y cotejar el inventario. |
| 015 · Registro de imágenes | 071–075 | Distinguir acceso denegado de manifiesto inexistente | Desplegar el mismo digest en un segundo host. |
| 016 · Compose para la tienda | 076–080 | La API arranca antes de que la base acepte consultas | Levantar la tienda y verificar el primer pedido. |
| 017 · Límites de Compose | 081–085 | Varias réplicas compiten por un puerto fijo | Simular la pérdida del host y documentar qué no se recupera. |
| 018 · Por qué orquestar | 086–090 | La tienda se recupera pero vuelve una versión antigua | Elegir entre Compose y Kubernetes con criterios medibles. |
| 019 · Primer clúster con kind | 091–095 | kubectl consulta el clúster equivocado | Recrear el laboratorio y verificar los cuatro nodos. |
| 020 · Manifiestos y API | 096–100 | El servidor rechaza una versión o un campo desconocido | Comparar YAML enviado, objeto almacenado y status. |
| 021 · API server | 101–105 | Separar errores TLS, 401 y 403 | Probar la misma lectura con dos identidades de laboratorio. |
| 022 · etcd y estado persistente | 106–110 | La API lee con lentitud y las escrituras expiran | Interpretar el estado de tres miembros en registros de prueba. |
| 023 · Controller Manager | 111–115 | El controlador deja de reconciliar el estado deseado | Correlacionar propietario, UID y eventos de creación. |
| 024 · Scheduler | 116–120 | Pending por recursos o restricciones incompatibles | Corregir una condición y comprobar el nodo elegido. |
| 025 · Kubelet, CRI y containerd | 121–125 | Kubelet informa que el runtime no está disponible | Cruzar crictl con kubectl y verificar el mismo pod. |
| 026 · Salud del nodo | 126–130 | NetworkPluginNotReady frente a pérdida del kubelet | Trazar desde apply hasta el proceso y verificar recuperación. |
| 027 · Anatomía de un pod | 131–135 | Dos procesos intentan escuchar en 8080 | Probar comunicación por localhost y aislar el conflicto. |
| 028 · Inicio y auxiliares | 136–140 | Init:CrashLoopBackOff bloquea el proceso principal | Seguir cada etapa hasta que se publique el catálogo. |
| 029 · Descarga de imágenes | 141–145 | ErrImagePull e ImagePullBackOff por etiqueta o credenciales | Recuperar una descarga en un nodo sin caché. |
| 030 · CPU y memoria del pod | 146–150 | OOMKilled frente a una salida 137 de otro origen | Limitar la caché y comparar consumo y reinicios. |
| 031 · Ciclo de vida y reinicios | 151–155 | CrashLoopBackOff por argumentos de arranque inválidos | Comparar UID y containerID antes y después del reinicio. |
| 032 · Terminación y desalojo | 156–160 | Evicted por superar el límite de almacenamiento temporal | Reproducir la pérdida de emptyDir al cambiar de pod. |
| 033 · Namespaces y alcance | 161–165 | Namespace en Terminating por finalizers o APIs no disponibles | Resolver la dependencia y probar acceso y limpieza sin forzar el borrado. |
| 034 · Etiquetas y selección | 166–170 | Un selector mezcla pedidos de dos versiones | Demostrar que cada consulta devuelve solo su conjunto. |
| 035 · ConfigMaps | 171–175 | CreateContainerConfigError por clave obligatoria ausente | Cambiar una promoción y comprobar cuándo se actualiza. |
| 036 · Secrets | 176–180 | FailedMount por referencia a un Secret inexistente | Rotar la contraseña de prueba y retirar la anterior. |
| 037 · Probes de salud | 181–185 | Liveness reinicia una aplicación de arranque lento | Contrastar reinicios por startup o liveness con retirada de tráfico por readiness. |
| 038 · ReplicaSet | 186–190 | FailedCreate por una plantilla rechazada | Eliminar un pod y verificar la nueva identidad sin duplicar pedidos. |
| 039 · Deployment | 191–195 | ProgressDeadlineExceeded por una versión que nunca está lista | Revertir la revisión y probar pedidos con el Service de ensayo preconfigurado. |
| 040 · Jobs idempotentes | 196–200 | BackoffLimitExceeded al procesar un pedido inválido | Reanudar un lote sin duplicar recibos. |
| 041 · CronJobs | 201–205 | La conciliación se omite por solapamiento | Recrear una ejecución puntual y comparar el cierre contable. |
| 042 · DaemonSet | 206–210 | Faltan agentes por restricciones de ubicación | Contar agentes esperados y comprobar registros por nodo. |
| 043 · Cuotas y valores predeterminados | 211–215 | Exceeded quota impide crear la réplica adicional | Reservar margen para una actualización sin interrumpir la tienda. |
| 044 · Red entre pods | 216–220 | Solo fallan peticiones que cruzan nodos | Levantar una matriz de conectividad por origen y destino. |
| 045 · CNI e IPAM | 221–225 | FailedCreatePodSandBox por agotamiento de direcciones | Comprobar que vuelve a asignarse una IP tras recuperar capacidad. |
| 046 · Service y ClusterIP | 226–230 | El Service responde con conexión rechazada por targetPort erróneo | Contrastar acceso por IP de pod y por Service. |
| 047 · EndpointSlices | 231–235 | El Service se queda sin endpoints por etiquetas incompatibles | Recuperar un destino y verificar que solo recibe tráfico al estar listo. |
| 048 · CoreDNS | 236–240 | Distinguir NXDOMAIN, SERVFAIL y timeout | Probar nombres dentro y fuera del namespace tras corregir DNS. |
| 049 · kube-proxy y rutas de servicio | 241–245 | ClusterIP falla en un nodo aunque las IP directas funcionan | Contrastar reglas y endpoints antes y después de sincronizar. |
| 050 · NodePort | 246–250 | Local descarta tráfico en nodos sin destino local | Comparar resultados por nodo con Cluster y Local. |
| 051 · Balanceador externo | 251–255 | EXTERNAL-IP permanece en Pending | Publicar dos destinos sanos y medir conexiones nuevas por destino. |
| 052 · Ingress y controlador | 256–260 | 404 por host erróneo frente a 503 sin endpoints | Seguir POST /pedidos hasta 8080 y devolver 201 al cliente. |
| 053 · TLS en la entrada | 261–265 | El controlador presenta el certificado predeterminado | Renovar el certificado y verificar el nombre desde el cliente. |
| 054 · Gateway API | 266–270 | ResolvedRefs falla al faltar ReferenceGrant | Validar Accepted, Programmed y una compra de extremo a extremo. |
| 055 · Políticas de red | 271–275 | La API llega por IP pero la política bloquea DNS | Probar flujos permitidos y prohibidos con clientes separados. |
| 056 · Latencia y reintentos | 276–280 | 502 por respuesta inválida y 504 por espera agotada | Simular una dependencia lenta y verificar que no hay cobros dobles. |
| 057 · Vida útil de los datos | 281–285 | El reemplazo del pod pierde archivos necesarios | Construir una tabla de supervivencia por tipo de volumen. |
| 058 · PV y PVC | 286–290 | PVC Pending por capacidad o modo incompatible | Vincular un volumen y leer el mismo pedido desde un pod nuevo. |
| 059 · StorageClass | 291–295 | Una clase inexistente bloquea el aprovisionamiento | Crear consumidor y demostrar dónde se aprovisionó el volumen. |
| 060 · Controladores CSI | 296–300 | Diferenciar FailedAttachVolume de FailedMount | Recuperar un montaje y verificar escritura con el usuario de la API. |
| 061 · StatefulSet | 301–305 | Una réplica no preparada detiene la actualización | Restaurar la revisión funcional y verificar identidad y datos. |
| 062 · Capacidad y rendimiento del disco | 306–310 | FileSystemResizePending persiste tras ampliar el volumen | Comprobar tamaño efectivo y conservar los datos originales. |
| 063 · Instantáneas de volumen | 311–315 | La instantánea nunca alcanza readyToUse | Restaurar a otro PVC y comparar el contenido. |
| 064 · Recuperación de pedidos | 316–320 | La copia restaura tablas pero omite transacciones recientes | Recuperar en un entorno aislado y medir RPO y RTO reales. |
| 065 · Modelo de amenazas | 321–325 | Una herramienta de pruebas alcanza datos de producción | Demostrar aislamiento con una matriz de accesos esperados. |
| 066 · Autenticación | 326–330 | Unauthorized por token vencido o audiencia incorrecta | Renovar la sesión y comprobar la identidad efectiva. |
| 067 · ServiceAccounts | 331–335 | El cliente conserva un token caducado tras la rotación | Comprobar renovación sin registrar el contenido del token. |
| 068 · RBAC por namespace | 336–340 | Forbidden al consultar pods/log pese a poder listar pods | Permitir lectura de registros sin acceso a Secrets. |
| 069 · Permisos de clúster | 341–345 | Un permiso global sobrevive al borrar un enlace local | Retirar el acceso sobrante y repetir pruebas positivas y negativas. |
| 070 · SecurityContext | 346–350 | Permission denied al crear archivos de caché | Arrancar la tienda sin root y validar una compra. |
| 071 · Aislamiento del sistema operativo | 351–355 | El nodo no tiene el perfil solicitado | Distinguir rechazo del runtime y fallo del programa usando registros. |
| 072 · Pod Security Admission | 356–360 | Deployment aceptado y ReplicaSet con FailedCreate por pods restringidos | Corregir la plantilla manteniendo el nivel de protección. |
| 073 · Políticas y webhooks de admisión | 361–365 | Un webhook sin endpoints bloquea publicaciones | Recuperar el servicio de validación y probar una regla de rechazo. |
| 074 · Protección de secretos | 366–370 | Falla la lectura de secretos tras cambiar de proveedor | Verificar lectura y rotación con valores ficticios en un clúster aislado. |
| 075 · Cadena de suministro | 371–375 | Una política rechaza una imagen cuya firma no corresponde | Publicar la versión corregida y conservar prueba de validación. |
| 076 · Auditoría y respuesta | 376–380 | Faltan eventos por una regla de auditoría demasiado amplia | Reconstruir una modificación no autorizada simulada y comprobar su reversión. |
| 077 · Capacidad por nodo | 381–385 | FailedScheduling por memoria fragmentada entre nodos | Alojar 200 MiB en un nodo y liberar 200 en el otro para admitir el pod de 500. |
| 078 · Prioridad y presión | 386–390 | Un pod prioritario sigue sin caber tras evaluar víctimas | Comparar eventos del scheduler y kubelet sin afectar otras cargas. |
| 079 · Afinidad y taints | 391–395 | Ningún nodo cumple a la vez afinidad y tolerancias | Corregir la regla y verificar el reparto obtenido. |
| 080 · Distribución y continuidad | 396–400 | Dos réplicas listas se pierden al caer una máquina | Repartir pods y repetir la caída con capacidad de reserva. |
| 081 · Metrics Server | 401–405 | Metrics API not available por fallo de agregación | Comparar muestras de nodo y pod con su marca de tiempo. |
| 082 · HPA de pedidos | 406–410 | El HPA muestra Unknown o alterna entre dos tamaños | Lanzar la promoción y medir tiempos de expansión y reducción. |
| 083 · Escalado vertical y de nodos | 411–415 | El autoscaler no encuentra un grupo compatible | Comparar coste y capacidad de redimensionar, replicar o añadir nodos. |
| 084 · Mantenimiento durante la promoción | 416–420 | Drain queda bloqueado por un presupuesto sin margen | Documentar los dos incidentes, comprobar el UID y las rutas activas y drenar un nodo con capacidad de reserva sin perder pedidos. |
| 085 · Preparación de hosts | 421–425 | Las comprobaciones previas de kubeadm detectan conflictos | Documentar una plantilla reproducible de máquina limpia. |
| 086 · Inicialización con kubeadm | 426–430 | El plano de control no supera wait-control-plane | Comprobar readyz y registros del runtime antes de continuar. |
| 087 · Incorporación de nodos | 431–435 | kubeadm join falla por token vencido o CA incorrecta | Renovar el mecanismo de unión y programar una carga de prueba. |
| 088 · Alta disponibilidad del plano de control | 436–440 | El balanceador sigue enviando solicitudes a una API no preparada | Retirar un servidor de ensayo y probar lecturas y escrituras. |
| 089 · Operación de etcd | 441–445 | Alarma NOSPACE bloquea escrituras | Recuperar capacidad en el laboratorio y comprobar una escritura. |
| 090 · Restauración del clúster | 446–450 | Los controladores observan revisiones obsoletas tras restaurar | Verificar reconciliación y contrastar pedidos con la copia de datos. |
| 091 · Certificados y tiempo | 451–455 | x509 falla por caducidad o desfase de reloj | Confirmar vigencia desde el cliente y cada componente afectado. |
| 092 · Actualizaciones por etapas | 456–460 | Un manifiesto usa una API eliminada en el destino | Migrar el recurso y repetir las pruebas de compra. |
| 093 · Reparación del trabajador | 461–465 | El nodo sigue NotReady después de liberar disco | Reincorporar el trabajador solo tras validar red y ejecución. |
| 094 · Operación de los controladores | 466–470 | Hay réplicas deseadas pero no se crean objetos Pod | Seguir la recuperación del líder y confirmar convergencia. |
| 095 · Objetivos de servicio | 471–475 | La infraestructura está sana pero no se completan pagos | Medir pedidos correctos sobre intentos válidos. |
| 096 · Prometheus | 476–480 | Un destino aparece DOWN por puerto o ruta incorrecta | Restaurar la recolección y comparar con el generador de carga. |
| 097 · Estado y consumo | 481–485 | Una consulta suma dos veces las series de la misma réplica | Contrastar el panel con objetos de la API y muestras originales. |
| 098 · Grafana y alertas | 486–490 | La alerta se dispara pero no llega al receptor de ensayo | Comprobar notificación inicial y resolución en un buzón local. |
| 099 · Registros centralizados | 491–495 | Faltan registros de un nodo tras rotación | Reconstruir la secuencia de una solicitud antes del reinicio. |
| 100 · Trazas con OpenTelemetry | 496–500 | La traza se corta al entrar en la cola | Seguir un pedido completo e identificar la operación más lenta. |
| 101 · Guardia de Manolito Shop | 501–505 | Separar una caída de DNS de una base de datos lenta | Redactar un informe sin culpabilizar y verificar la acción preventiva. |
| 102 · Git y manifiestos reproducibles | 506–510 | Dos gestores compiten por el mismo campo | Resolver el conflicto de propiedad y reproducir el despliegue desde Git. |
| 103 · Kustomize | 511–515 | Un parche no encuentra su recurso de destino | Comparar manifiestos generados y verificar que solo cambia el entorno. |
| 104 · Helm desde cero | 516–520 | Una actualización deja la release en estado fallido | Volver a una revisión sana y verificar el endpoint de pedidos. |
| 105 · Plantillas de Helm | 521–525 | Una plantilla genera selectores incompatibles | Ejecutar lint, render y prueba de instalación en un namespace nuevo. |
| 106 · Integración continua | 526–530 | La compilación pasa pero la validación de admisión falla | Impedir la promoción defectuosa y adjuntar la evidencia al cambio. |
| 107 · GitOps con Argo CD | 531–535 | OutOfSync reaparece por campos que administra el HPA | Delimitar responsabilidades y revertir desde un commit comprobado. |
| 108 · CRD y API personalizada | 536–540 | El servidor rechaza un campo obligatorio ausente | Instalar la definición y probar objetos válidos e inválidos. |
| 109 · Operador de promociones | 541–545 | El operador repite cambios y deja campañas en Terminating | Reiniciar el controlador y verificar limpieza sin recursos huérfanos. |
| 110 · KCNA · fundamentos cloud native | 546–550 | Detectar conceptos confundidos en un mapa de arquitectura | Resolver casos originales y justificar cada elección. |
| 111 · KCSA · seguridad por capas | 551–555 | Una política protege el pod pero deja datos expuestos | Presentar un mapa de riesgos y evidencias de mitigación. |
| 112 · CKA · administración | 556–560 | Un trabajador acepta pods pero no llega al Service | Resolver un simulacro y comprobar cada recurso desde el contexto correcto. |
| 113 · CKAD · desarrollo | 561–565 | La nueva versión arranca pero falla el contrato HTTP | Completar una entrega cronometrada y verificarla con pedidos sintéticos. |
| 114 · CKS · protección del clúster | 566–570 | Una alerta de ejecución contradice el manifiesto aprobado | Correlacionar auditoría, imagen y proceso y verificar la contención. |
| 115 · CKNE · práctica de redes | 571–575 | Los clientes externos fallan solo en una zona | Recuperar la ruta y presentar pruebas por origen y destino. |
| 116 · Proyecto final · diseño | 576–580 | El diseño pierde capacidad al retirar una zona | Defender el diagrama, los supuestos y el presupuesto ante el equipo. |
| 117 · Proyecto final · construcción | 581–585 | Un entorno recién creado depende de un cambio manual | Reconstruir desde un repositorio limpio y comparar los resultados. |
| 118 · Proyecto final · lanzamiento | 586–590 | Crecen las réplicas pero la base se satura | Regular la carga y demostrar pedidos correctos sin duplicados. |
| 119 · Proyecto final · incidente sorpresa | 591–595 | La tienda vuelve a responder pero faltan pedidos | Reconstruir el estado, reconciliar cobros y repetir la prueba. |
| 120 · Proyecto final · defensa profesional | 596–600 | Otro operador no puede ejecutar el procedimiento de restauración | Corregir el manual y demostrar recuperación autónoma con evidencia. |
