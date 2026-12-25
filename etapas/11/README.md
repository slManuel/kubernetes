# Helm, GitOps y operadores

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 102 · Git y manifiestos reproducibles

**Introducción** · ¿Cómo reconstruyes la tienda si alguien modificó el despliegue directamente en el clúster y olvidó documentarlo?

Git te permite revisar y reproducir la configuración que aplicas a Kubernetes. Sin un historial fiable, podrías recuperar una versión que carece de correcciones importantes.

*Temas relacionados con CKA · CKAD*

- **506** · Instalar Git, iniciar el repositorio de la tienda y excluir credenciales
- **507** · Preparar ramas y revisar cambios con diff
- **508** · Validar YAML y simular la aplicación en servidor
- **509** · Diagnóstico · Dos gestores compiten por el mismo campo
- **510** · Laboratorio · Resolver el conflicto de propiedad y reproducir el despliegue desde Git

**Cierre** · Reconstruirás el despliegue de pedidos en otro clúster a partir de una revisión conocida.

**Evidencia** · Resolver el conflicto de propiedad y reproducir el despliegue desde Git.

## 103 · Kustomize

**Introducción** · ¿Cómo cambias la configuración de pruebas sin modificar accidentalmente la tienda de producción?

Aprenderás a mantener una configuración común de Kubernetes y aplicar diferencias por entorno. Si duplicas los archivos, una corrección puede quedar olvidada en alguna copia.

*Temas relacionados con CKA · CKAD*

- **511** · Extraer una base común para la tienda
- **512** · Crear overlays de pruebas y producción
- **513** · Generar configuración versionada por contenido
- **514** · Diagnóstico · Un parche no encuentra su recurso de destino
- **515** · Laboratorio · Comparar manifiestos generados y verificar que solo cambia el entorno

**Cierre** · Prepararás una promoción de prueba y verificarás que conserva la configuración correcta de producción.

**Evidencia** · Comparar manifiestos generados y verificar que solo cambia el entorno.

## 104 · Helm desde cero

**Introducción** · ¿Cómo recuperas la tienda si una actualización de Helm deja de aceptar pedidos?

Aprenderás a identificar qué instaló Helm en Kubernetes y consultar su historial. Sin conocer la revisión anterior, podrías repetir una instalación defectuosa durante la recuperación.

*Temas relacionados con CKA · CKAD*

- **516** · Instalar Helm y distinguir chart, repositorio y release
- **517** · Instalar una versión con valores explícitos
- **518** · Inspeccionar recursos e historial de la entrega
- **519** · Diagnóstico · Una actualización deja la release en estado fallido
- **520** · Laboratorio · Volver a una revisión sana y verificar el endpoint de pedidos

**Cierre** · Volverás a una revisión estable y comprobarás que la aplicación acepta pedidos nuevamente.

**Evidencia** · Volver a una revisión sana y verificar el endpoint de pedidos.

## 105 · Plantillas de Helm

**Introducción** · ¿Por qué el servicio de pedidos deja de encontrar sus pods después de cambiar una etiqueta en una plantilla?

Aprenderás a generar recursos de Kubernetes con valores y etiquetas coherentes. Una plantilla incorrecta puede dejar aplicaciones funcionando sin que sus servicios les envíen tráfico.

*Temas relacionados con CKA · CKAD*

- **521** · Convertir el Deployment en una plantilla parametrizada
- **522** · Validar valores y tipos mediante esquema
- **523** · Encapsular etiquetas comunes y gestionar dependencias
- **524** · Diagnóstico · Una plantilla genera selectores incompatibles
- **525** · Laboratorio · Ejecutar lint, render y prueba de instalación en un namespace nuevo

**Cierre** · Probarás una instalación completa de la tienda en un espacio aislado antes de distribuirla.

**Evidencia** · Ejecutar lint, render y prueba de instalación en un namespace nuevo.

## 106 · Integración continua

**Introducción** · ¿Por qué Kubernetes rechaza una actualización de la tienda que superó todas las pruebas del código?

Aprenderás a comprobar las políticas del clúster y los archivos de despliegue antes de publicar. Sin estas validaciones, una aplicación funcional puede resultar imposible de instalar.

*Temas relacionados con CKA · CKAD*

- **526** · Definir etapas de pruebas, construcción y publicación
- **527** · Comprobar manifiestos y políticas antes de integrar
- **528** · Promover el mismo digest entre ambientes
- **529** · Diagnóstico · La compilación pasa pero la validación de admisión falla
- **530** · Laboratorio · Impedir la promoción defectuosa y adjuntar la evidencia al cambio

**Cierre** · Bloquearás una versión incompatible antes de que llegue a producción y documentarás el motivo.

**Evidencia** · Impedir la promoción defectuosa y adjuntar la evidencia al cambio.

## 107 · GitOps con Argo CD

**Introducción** · ¿Por qué Argo CD sigue detectando diferencias después de que Kubernetes aumenta las réplicas para atender la promoción?

Aprenderás a distinguir qué configuración administra Git y cuál ajusta Kubernetes automáticamente. Si ambos modifican el mismo campo, pueden deshacer continuamente los cambios del otro.

*Temas relacionados con CKA · CKAD*

- **531** · Instalar Argo CD y distinguir sincronización y salud de la aplicación
- **532** · Vincular una revisión de Git al clúster de ensayo
- **533** · Comparar corrección automática y eliminación de recursos
- **534** · Diagnóstico · OutOfSync reaparece por campos que administra el HPA
- **535** · Laboratorio · Delimitar responsabilidades y revertir desde un commit comprobado

**Cierre** · Permitirás que la tienda ajuste sus réplicas según la demanda sin perder el control de su configuración.

**Evidencia** · Delimitar responsabilidades y revertir desde un commit comprobado.

## 108 · CRD y API personalizada

**Introducción** · ¿Cómo consigues que Kubernetes rechace una campaña de descuentos que carece de fecha de finalización?

Aprenderás a ampliar la API de Kubernetes para representar campañas y validar sus propiedades. Sin reglas claras, podrían aceptarse solicitudes incompletas que después resultarían difíciles de procesar.

*Temas relacionados con CKA · CKAD*

- **536** · Modelar una campaña como recurso con grupo y versión
- **537** · Validar duración y límites con un esquema estructural
- **538** · Distinguir spec, status y condiciones de la campaña
- **539** · Diagnóstico · El servidor rechaza un campo obligatorio ausente
- **540** · Laboratorio · Instalar la definición y probar objetos válidos e inválidos

**Cierre** · Definirás qué información debe proporcionar el equipo comercial para solicitar una promoción válida.

**Evidencia** · Instalar la definición y probar objetos válidos e inválidos.

## 109 · Operador de promociones

**Introducción** · ¿Por qué cancelar una promoción deja recursos activos y sigue generando gastos en la infraestructura?

Aprenderás a crear un controlador de Kubernetes que mantenga cada campaña en el estado solicitado. Si gestiona mal los reintentos y la limpieza, puede duplicar recursos o dejarlos abandonados.

*Temas relacionados con CKA · CKAD*

- **541** · Observar cambios y reconciliar el estado de la campaña
- **542** · Hacer idempotente la creación de dependencias
- **543** · Gestionar propietarios, finalizers y limpieza externa
- **544** · Diagnóstico · El operador repite cambios y deja campañas en Terminating
- **545** · Laboratorio · Reiniciar el controlador y verificar limpieza sin recursos huérfanos

**Cierre** · Reiniciarás el controlador durante una campaña y comprobarás que termina sin duplicados ni recursos huérfanos.

**Evidencia** · Reiniciar el controlador y verificar limpieza sin recursos huérfanos.
