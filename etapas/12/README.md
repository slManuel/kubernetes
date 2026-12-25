# Certificaciones y proyecto final

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 110 · KCNA · fundamentos cloud native

**Introducción** · ¿Cómo explicas quién recupera una copia caída de la tienda, quién dirige los pedidos y quién detecta los errores?

Aprenderás a relacionar los fundamentos de Kubernetes con las responsabilidades de cada componente. Confundirlas puede llevarte a elegir herramientas que no resuelven el problema observado.

*Preparación específica para KCNA*

- **546** · Clasificar responsabilidades del clúster en la tienda
- **547** · Comparar orquestación, aislamiento y descubrimiento
- **548** · Relacionar entrega declarativa y observabilidad
- **549** · Diagnóstico · Detectar conceptos confundidos en un mapa de arquitectura
- **550** · Laboratorio · Resolver casos originales y justificar cada elección

**Cierre** · Justificarás tus decisiones ante casos prácticos de arquitectura y preguntas de preparación para KCNA.

**Evidencia** · Resolver casos originales y justificar cada elección.

## 111 · KCSA · seguridad por capas

**Introducción** · ¿Cómo pueden quedar expuestos los pedidos si los pods cumplen todas las políticas de seguridad?

Aprenderás a identificar riesgos en cada capa de la infraestructura. Una protección incompleta puede dejar datos accesibles aunque los contenedores estén protegidos.

*Preparación específica para KCSA*

- **551** · Ordenar controles de nube, clúster, contenedor y código
- **552** · Relacionar amenazas con prevención y detección
- **553** · Revisar cumplimiento y trazabilidad del despliegue
- **554** · Diagnóstico · Una política protege el pod pero deja datos expuestos
- **555** · Laboratorio · Presentar un mapa de riesgos y evidencias de mitigación

**Cierre** · Presentarás al equipo de seguridad los riesgos de la tienda y las pruebas de su mitigación.

**Evidencia** · Presentar un mapa de riesgos y evidencias de mitigación.

## 112 · CKA · administración

**Introducción** · ¿Por qué un nodo acepta nuevos pods pero estos no consiguen comunicarse con el servicio de pedidos?

Aprenderás a diagnosticar el clúster y comprobar cada reparación en el entorno correcto. Confundir contextos puede provocar cambios accidentales en producción.

*Preparación específica para CKA*

- **556** · Planificar un laboratorio cronometrado con varios contextos
- **557** · Recuperar servicios de control en un entorno aislado
- **558** · Restablecer planificación y almacenamiento de una carga
- **559** · Diagnóstico · Un trabajador acepta pods pero no llega al Service
- **560** · Laboratorio · Resolver un simulacro y comprobar cada recurso desde el contexto correcto

**Cierre** · Recuperarás un servicio durante una guardia y verificarás su funcionamiento desde los nodos afectados.

**Evidencia** · Resolver un simulacro y comprobar cada recurso desde el contexto correcto.

## 113 · CKAD · desarrollo

**Introducción** · ¿Por qué la nueva versión de la tienda aparece saludable pero rechaza pedidos que antes aceptaba?

Aprenderás a comprobar el comportamiento de una aplicación durante su despliegue. Una prueba de salud insuficiente puede permitir que una versión defectuosa reciba clientes.

*Preparación específica para CKAD*

- **561** · Diseñar una API con auxiliar y tarea de migración
- **562** · Configurar salud, secretos y consumo por contenedor
- **563** · Entregar una revisión gradual con reversión
- **564** · Diagnóstico · La nueva versión arranca pero falla el contrato HTTP
- **565** · Laboratorio · Completar una entrega cronometrada y verificarla con pedidos sintéticos

**Cierre** · Desplegarás una actualización gradual y decidirás si debes revertirla según los resultados de compras simuladas.

**Evidencia** · Completar una entrega cronometrada y verificarla con pedidos sintéticos.

## 114 · CKS · protección del clúster

**Introducción** · ¿Por qué aparece un proceso desconocido dentro de un contenedor cuya configuración fue aprobada?

Aprenderás a contrastar la configuración autorizada con lo que realmente se ejecuta. Sin esa comparación, una actividad sospechosa puede pasar inadvertida.

*Preparación específica para CKS*

- **566** · Revisar configuración de hosts y superficie de la API
- **567** · Reducir privilegios de cargas e identidades
- **568** · Validar origen de imágenes y aislamiento en ejecución
- **569** · Diagnóstico · Una alerta de ejecución contradice el manifiesto aprobado
- **570** · Laboratorio · Correlacionar auditoría, imagen y proceso y verificar la contención

**Cierre** · Investigarás una alerta de seguridad y comprobarás que la carga afectada quedó aislada.

**Evidencia** · Correlacionar auditoría, imagen y proceso y verificar la contención.

## 115 · CKNE · práctica de redes

**Introducción** · ¿Por qué los compradores de una zona no pueden acceder a la tienda mientras los demás compran normalmente?

Aprenderás a reconstruir el recorrido de las conexiones y comprobar ambos sentidos del tráfico. Sin localizar el tramo afectado, podrías modificar reglas que funcionan correctamente.

*Preparación específica para CKNE*

- **571** · Reconstruir la ruta entre dos namespaces
- **572** · Separar conectividad de nodo, CNI y Service
- **573** · Evaluar Gateway y políticas en ambos sentidos
- **574** · Diagnóstico · Los clientes externos fallan solo en una zona
- **575** · Laboratorio · Recuperar la ruta y presentar pruebas por origen y destino

**Cierre** · Restablecerás el acceso desde la zona afectada y demostrarás que las respuestas llegan a los clientes.

**Evidencia** · Recuperar la ruta y presentar pruebas por origen y destino.

## 116 · Proyecto final · diseño

**Introducción** · ¿Cuántos servidores necesita Manolito Shop para mantener la promoción si pierde una zona completa?

Aprenderás a calcular capacidad y reservas usando mediciones reales. Ignorar los escenarios de fallo puede dejar al clúster sin recursos suficientes durante la campaña.

*Proyecto integrado de CKA · CKAD · CKS · CKNE*

- **576** · Recuperar la línea base de la primera promoción
- **577** · Fijar objetivos de tráfico, latencia y continuidad
- **578** · Estimar nodos y reservas durante un fallo
- **579** · Diagnóstico · El diseño pierde capacidad al retirar una zona
- **580** · Laboratorio · Defender el diagrama, los supuestos y el presupuesto ante el equipo

**Cierre** · Defenderás ante el equipo una arquitectura que equilibre disponibilidad, rendimiento y presupuesto.

**Evidencia** · Defender el diagrama, los supuestos y el presupuesto ante el equipo.

## 117 · Proyecto final · construcción

**Introducción** · ¿Por qué la tienda funciona en el clúster original pero falla cuando otro compañero la instala desde cero?

Aprenderás a construir una infraestructura reproducible mediante instrucciones versionadas. Los cambios manuales sin documentar pueden impedir la recuperación completa del entorno.

*Proyecto integrado de CKA · CKAD · CKS · CKNE*

- **581** · Crear el clúster desde instrucciones versionadas
- **582** · Publicar catálogo, pedidos y datos con permisos mínimos
- **583** · Conectar entrada segura, paneles y copias de seguridad
- **584** · Diagnóstico · Un entorno recién creado depende de un cambio manual
- **585** · Laboratorio · Reconstruir desde un repositorio limpio y comparar los resultados

**Cierre** · Reconstruirás Manolito Shop en un clúster nuevo y compararás sus resultados con el original.

**Evidencia** · Reconstruir desde un repositorio limpio y comparar los resultados.

## 118 · Proyecto final · lanzamiento

**Introducción** · ¿Por qué aumentan las réplicas de la aplicación pero los compradores siguen esperando para pagar?

Aprenderás a evaluar el escalado de Kubernetes junto con las dependencias de la aplicación. Aumentar las réplicas puede agravar la saturación de la base de datos.

*Proyecto integrado de CKA · CKAD · CKS · CKNE*

- **586** · Ensayar la campaña con umbrales de parada
- **587** · Aumentar compradores por etapas y observar el HPA
- **588** · Verificar inventario, pagos y reintentos concurrentes
- **589** · Diagnóstico · Crecen las réplicas pero la base se satura
- **590** · Laboratorio · Regular la carga y demostrar pedidos correctos sin duplicados

**Cierre** · Regularás el tráfico durante la promoción y comprobarás que cada compra genera un único cobro.

**Evidencia** · Regular la carga y demostrar pedidos correctos sin duplicados.

## 119 · Proyecto final · incidente sorpresa

**Introducción** · ¿Cómo investigarías una caída si la tienda vuelve a responder pero algunos clientes ya pagaron y no encuentran sus pedidos?

Aprenderás a priorizar hipótesis, conservar evidencias y comprobar la recuperación de los datos. Restablecer el servicio sin revisar las transacciones puede ocultar pérdidas.

*Proyecto integrado de CKA · CKAD · CKS · CKNE*

- **591** · Recibir síntomas sin conocer el componente afectado
- **592** · Priorizar hipótesis y pedir evidencia discriminante
- **593** · Aplicar una mitigación reversible y preservar datos
- **594** · Diagnóstico · La tienda vuelve a responder pero faltan pedidos
- **595** · Laboratorio · Reconstruir el estado, reconciliar cobros y repetir la prueba

**Cierre** · Reconciliarás los cobros con los pedidos registrados antes de dar por resuelto el incidente.

**Evidencia** · Reconstruir el estado, reconciliar cobros y repetir la prueba.

## 120 · Proyecto final · defensa profesional

**Introducción** · ¿Podría otro administrador recuperar Manolito Shop siguiendo únicamente las instrucciones que dejaste?

Aprenderás a justificar decisiones técnicas con resultados medibles y documentar procedimientos reproducibles. Un manual incompleto puede prolongar una interrupción cuando tú no estés disponible.

*Proyecto integrado de CKA · CKAD · CKS · CKNE*

- **596** · Contrastar rendimiento y coste con el servidor inicial
- **597** · Entregar procedimientos de guardia y recuperación
- **598** · Intercambiar laboratorios y evaluar reproducibilidad
- **599** · Diagnóstico · Otro operador no puede ejecutar el procedimiento de restauración
- **600** · Laboratorio · Corregir el manual y demostrar recuperación autónoma con evidencia

**Cierre** · Entregarás la operación de la tienda a otro equipo y verificarás que pueda recuperarla de forma autónoma.

**Evidencia** · Corregir el manual y demostrar recuperación autónoma con evidencia.
