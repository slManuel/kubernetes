# Helm, GitOps y operadores

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 102 · Git y manifiestos reproducibles

- **506** · Instalar Git, iniciar el repositorio de la tienda y excluir credenciales
- **507** · Preparar ramas y revisar cambios con diff
- **508** · Validar YAML y simular la aplicación en servidor
- **509** · Diagnóstico · Dos gestores compiten por el mismo campo
- **510** · Laboratorio · Resolver el conflicto de propiedad y reproducir el despliegue desde Git

**Evidencia** · Resolver el conflicto de propiedad y reproducir el despliegue desde Git.

## 103 · Kustomize

- **511** · Extraer una base común para la tienda
- **512** · Crear overlays de pruebas y producción
- **513** · Generar configuración versionada por contenido
- **514** · Diagnóstico · Un parche no encuentra su recurso de destino
- **515** · Laboratorio · Comparar manifiestos generados y verificar que solo cambia el entorno

**Evidencia** · Comparar manifiestos generados y verificar que solo cambia el entorno.

## 104 · Helm desde cero

- **516** · Instalar Helm y distinguir chart, repositorio y release
- **517** · Instalar una versión con valores explícitos
- **518** · Inspeccionar recursos e historial de la entrega
- **519** · Diagnóstico · Una actualización deja la release en estado fallido
- **520** · Laboratorio · Volver a una revisión sana y verificar el endpoint de pedidos

**Evidencia** · Volver a una revisión sana y verificar el endpoint de pedidos.

## 105 · Plantillas de Helm

- **521** · Convertir el Deployment en una plantilla parametrizada
- **522** · Validar valores y tipos mediante esquema
- **523** · Encapsular etiquetas comunes y gestionar dependencias
- **524** · Diagnóstico · Una plantilla genera selectores incompatibles
- **525** · Laboratorio · Ejecutar lint, render y prueba de instalación en un namespace nuevo

**Evidencia** · Ejecutar lint, render y prueba de instalación en un namespace nuevo.

## 106 · Integración continua

- **526** · Definir etapas de pruebas, construcción y publicación
- **527** · Comprobar manifiestos y políticas antes de integrar
- **528** · Promover el mismo digest entre ambientes
- **529** · Diagnóstico · La compilación pasa pero la validación de admisión falla
- **530** · Laboratorio · Impedir la promoción defectuosa y adjuntar la evidencia al cambio

**Evidencia** · Impedir la promoción defectuosa y adjuntar la evidencia al cambio.

## 107 · GitOps con Argo CD

- **531** · Instalar Argo CD y distinguir sincronización y salud de la aplicación
- **532** · Vincular una revisión de Git al clúster de ensayo
- **533** · Comparar corrección automática y eliminación de recursos
- **534** · Diagnóstico · OutOfSync reaparece por campos que administra el HPA
- **535** · Laboratorio · Delimitar responsabilidades y revertir desde un commit comprobado

**Evidencia** · Delimitar responsabilidades y revertir desde un commit comprobado.

## 108 · CRD y API personalizada

- **536** · Modelar una campaña como recurso con grupo y versión
- **537** · Validar duración y límites con un esquema estructural
- **538** · Distinguir spec, status y condiciones de la campaña
- **539** · Diagnóstico · El servidor rechaza un campo obligatorio ausente
- **540** · Laboratorio · Instalar la definición y probar objetos válidos e inválidos

**Evidencia** · Instalar la definición y probar objetos válidos e inválidos.

## 109 · Operador de promociones

- **541** · Observar cambios y reconciliar el estado de la campaña
- **542** · Hacer idempotente la creación de dependencias
- **543** · Gestionar propietarios, finalizers y limpieza externa
- **544** · Diagnóstico · El operador repite cambios y deja campañas en Terminating
- **545** · Laboratorio · Reiniciar el controlador y verificar limpieza sin recursos huérfanos

**Evidencia** · Reiniciar el controlador y verificar limpieza sin recursos huérfanos.
