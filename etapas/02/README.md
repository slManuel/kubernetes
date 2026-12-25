# Docker y Compose

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 009 · Entornos reproducibles

- **041** · Comparar dependencias, binarios y arquitecturas de dos servidores
- **042** · Distinguir proceso, contenedor y máquina virtual
- **043** · Instalar Docker Engine y comprobar cliente y daemon
- **044** · Diagnóstico · El cliente no llega al socket del daemon
- **045** · Laboratorio · Ejecutar y eliminar un contenedor sin alterar la tienda

**Evidencia** · Ejecutar y eliminar un contenedor sin alterar la tienda.

## 010 · Imágenes y contenedores

- **046** · Explorar capas de solo lectura y capa escribible
- **047** · Descargar una imagen por etiqueta y digest
- **048** · Crear, iniciar, detener y eliminar instancias
- **049** · Diagnóstico · El contenedor termina con código cero al arrancar
- **050** · Laboratorio · Demostrar qué datos sobreviven a cada operación

**Evidencia** · Demostrar qué datos sobreviven a cada operación.

## 011 · Dockerfile de la API

- **051** · Elegir una base y el directorio de trabajo
- **052** · Ordenar COPY y RUN para reutilizar caché
- **053** · Combinar ENTRYPOINT, CMD y usuario sin privilegios
- **054** · Diagnóstico · COPY no encuentra un archivo del contexto
- **055** · Laboratorio · Construir desde cero y verificar el proceso principal

**Evidencia** · Construir desde cero y verificar el proceso principal.

## 012 · Construcciones avanzadas

- **056** · Excluir archivos sensibles con .dockerignore
- **057** · Separar compilación y ejecución por etapas
- **058** · Seleccionar arquitectura y plataforma de destino
- **059** · Diagnóstico · El nodo devuelve exec format error
- **060** · Laboratorio · Comparar tamaño y arranque de dos imágenes compatibles

**Evidencia** · Comparar tamaño y arranque de dos imágenes compatibles.

## 013 · Redes de Docker

- **061** · Escuchar en localhost o en todas las interfaces
- **062** · Diferenciar EXPOSE del puerto publicado
- **063** · Resolver nombres en una red bridge propia
- **064** · Diagnóstico · El puerto está ocupado o la API solo escucha dentro
- **065** · Laboratorio · Consultar la API desde el host y otro contenedor

**Evidencia** · Consultar la API desde el host y otro contenedor.

## 014 · Datos y configuración

- **066** · Separar variables de entorno y archivos
- **067** · Comparar bind mounts y volúmenes administrados
- **068** · Respaldar los datos antes de sustituir un contenedor
- **069** · Diagnóstico · Un montaje oculta los archivos de la imagen
- **070** · Laboratorio · Restaurar un volumen y cotejar el inventario

**Evidencia** · Restaurar un volumen y cotejar el inventario.

## 015 · Registro de imágenes

- **071** · Nombrar repositorio, versión y etiqueta
- **072** · Autenticar el cliente sin guardar secretos en Git
- **073** · Publicar la API y fijar su digest
- **074** · Diagnóstico · Distinguir acceso denegado de manifiesto inexistente
- **075** · Laboratorio · Desplegar el mismo digest en un segundo host

**Evidencia** · Desplegar el mismo digest en un segundo host.

## 016 · Compose para la tienda

- **076** · Leer YAML, listas, mapas y sangría
- **077** · Declarar API, caché y base de datos como servicios
- **078** · Coordinar dependencias con healthchecks
- **079** · Diagnóstico · La API arranca antes de que la base acepte consultas
- **080** · Laboratorio · Levantar la tienda y verificar el primer pedido

**Evidencia** · Levantar la tienda y verificar el primer pedido.

## 017 · Límites de Compose

- **081** · Separar configuraciones por ambiente
- **082** · Recrear solo la API y observar sus conexiones
- **083** · Probar réplicas locales detrás de un proxy
- **084** · Diagnóstico · Varias réplicas compiten por un puerto fijo
- **085** · Laboratorio · Simular la pérdida del host y documentar qué no se recupera

**Evidencia** · Simular la pérdida del host y documentar qué no se recupera.
