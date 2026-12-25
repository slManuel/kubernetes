# Docker y Compose

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 009 · Entornos reproducibles

**Introducción** · ¿Por qué la misma tienda funciona en tu computadora y falla al instalarla en otro servidor?

Kubernetes puede ejecutar tu aplicación en diferentes servidores. Si desconoces qué programas y versiones necesita, cada traslado podría introducir errores difíciles de reproducir.

*Bases para KCNA · CKAD*

- **041** · Comparar dependencias, binarios y arquitecturas de dos servidores
- **042** · Distinguir proceso, contenedor y máquina virtual
- **043** · Instalar Docker Engine y comprobar cliente y daemon
- **044** · Diagnóstico · El cliente no llega al socket del daemon
- **045** · Laboratorio · Ejecutar y eliminar un contenedor sin alterar la tienda

**Cierre** · Prepararás una versión de la tienda que pueda ejecutarse de forma consistente en servidores compatibles.

**Evidencia** · Ejecutar y eliminar un contenedor sin alterar la tienda.

## 010 · Imágenes y contenedores

**Introducción** · ¿Por qué desaparecen los recibos cuando eliminas un contenedor y creas otro igual?

Kubernetes reemplaza contenedores durante actualizaciones y recuperaciones. Si desconoces dónde se guardan los cambios, podrías perder información importante al sustituir una instancia.

*Bases para KCNA · CKAD*

- **046** · Explorar capas de solo lectura y capa escribible
- **047** · Descargar una imagen por etiqueta y digest
- **048** · Crear, iniciar, detener y eliminar instancias
- **049** · Diagnóstico · El contenedor termina con código cero al arrancar
- **050** · Laboratorio · Demostrar qué datos sobreviven a cada operación

**Cierre** · Cuando actualices la tienda, separarás los datos que deben sobrevivir del contenido que puedes reconstruir.

**Evidencia** · Demostrar qué datos sobreviven a cada operación.

## 011 · Dockerfile de la API

**Introducción** · ¿Por qué la API funciona en tu computadora pero falla al iniciar dentro del contenedor?

Aprenderás a definir cómo se construye y arranca la aplicación. Kubernetes necesita una imagen que contenga los archivos correctos y ejecute el proceso adecuado.

*Bases para KCNA · CKAD*

- **051** · Elegir una base y el directorio de trabajo
- **052** · Ordenar COPY y RUN para reutilizar caché
- **053** · Combinar ENTRYPOINT, CMD y usuario sin privilegios
- **054** · Diagnóstico · COPY no encuentra un archivo del contexto
- **055** · Laboratorio · Construir desde cero y verificar el proceso principal

**Cierre** · Investigarás por qué un contenedor de pedidos se cierra inmediatamente después de arrancar.

**Evidencia** · Construir desde cero y verificar el proceso principal.

## 012 · Construcciones avanzadas

**Introducción** · ¿Por qué una imagen funciona en tu portátil pero el servidor rechaza su ejecución?

Aprenderás a construir imágenes compatibles con los procesadores de destino y a excluir archivos innecesarios. Una imagen incompatible puede impedir que Kubernetes inicie la aplicación.

*Bases para KCNA · CKAD*

- **056** · Excluir archivos sensibles con .dockerignore
- **057** · Separar compilación y ejecución por etapas
- **058** · Seleccionar arquitectura y plataforma de destino
- **059** · Diagnóstico · El nodo devuelve exec format error
- **060** · Laboratorio · Comparar tamaño y arranque de dos imágenes compatibles

**Cierre** · Prepararás una versión de la tienda compatible con servidores de distintas arquitecturas.

**Evidencia** · Comparar tamaño y arranque de dos imágenes compatibles.

## 013 · Redes de Docker

**Introducción** · ¿Por qué puedes consultar la API desde su contenedor pero no desde otra computadora?

Comprenderás cómo se comunican los contenedores y qué puertos aceptan conexiones. Sin distinguir estas condiciones, podrías atribuir a Kubernetes un problema de la propia aplicación.

*Bases para KCNA · CKAD*

- **061** · Escuchar en localhost o en todas las interfaces
- **062** · Diferenciar EXPOSE del puerto publicado
- **063** · Resolver nombres en una red bridge propia
- **064** · Diagnóstico · El puerto está ocupado o la API solo escucha dentro
- **065** · Laboratorio · Consultar la API desde el host y otro contenedor

**Cierre** · Diagnosticarás una aplicación que está funcionando pero resulta inaccesible desde otros pods.

**Evidencia** · Consultar la API desde el host y otro contenedor.

## 014 · Datos y configuración

**Introducción** · ¿Qué ocurre con el inventario si eliminas el contenedor que almacena los productos?

Aprenderás a separar los datos y la configuración de la aplicación. Kubernetes puede reemplazar contenedores, pero los archivos guardados únicamente dentro de ellos pueden desaparecer.

*Bases para KCNA · CKAD*

- **066** · Separar variables de entorno y archivos
- **067** · Comparar bind mounts y volúmenes administrados
- **068** · Respaldar los datos antes de sustituir un contenedor
- **069** · Diagnóstico · Un montaje oculta los archivos de la imagen
- **070** · Laboratorio · Restaurar un volumen y cotejar el inventario

**Cierre** · Recuperarás el inventario después de sustituir el contenedor de la base de datos.

**Evidencia** · Restaurar un volumen y cotejar el inventario.

## 015 · Registro de imágenes

**Introducción** · ¿Cómo consigues que tres servidores descarguen exactamente la misma versión de la tienda?

Aprenderás a publicar imágenes e identificarlas por su contenido. Sin una referencia precisa, Kubernetes podría ejecutar versiones diferentes de la aplicación bajo una misma etiqueta.

*Bases para KCNA · CKAD*

- **071** · Nombrar repositorio, versión y etiqueta
- **072** · Autenticar el cliente sin guardar secretos en Git
- **073** · Publicar la API y fijar su digest
- **074** · Diagnóstico · Distinguir acceso denegado de manifiesto inexistente
- **075** · Laboratorio · Desplegar el mismo digest en un segundo host

**Cierre** · Comprobarás qué versión de la API ejecuta cada réplica durante una actualización.

**Evidencia** · Desplegar el mismo digest en un segundo host.

## 016 · Compose para la tienda

**Introducción** · ¿Por qué falla el primer pedido si todos los contenedores de la tienda están encendidos?

Aprenderás a describir servicios y comprobar cuándo están preparados para trabajar. En Kubernetes, iniciar una aplicación antes de que sus dependencias respondan puede provocar errores.

*Bases para KCNA · CKAD*

- **076** · Leer YAML, listas, mapas y sangría
- **077** · Declarar API, caché y base de datos como servicios
- **078** · Coordinar dependencias con healthchecks
- **079** · Diagnóstico · La API arranca antes de que la base acepte consultas
- **080** · Laboratorio · Levantar la tienda y verificar el primer pedido

**Cierre** · Configurarás comprobaciones para evitar que una réplica reciba pedidos antes de estar preparada.

**Evidencia** · Levantar la tienda y verificar el primer pedido.

## 017 · Límites de Compose

**Introducción** · ¿De qué sirven tres copias de la tienda si están en el mismo servidor y este se apaga?

Descubrirás qué problemas resuelve multiplicar contenedores en una máquina y cuáles permanecen. Esta diferencia explica por qué Kubernetes permite distribuir aplicaciones entre varios servidores.

*Bases para KCNA · CKAD*

- **081** · Separar configuraciones por ambiente
- **082** · Recrear solo la API y observar sus conexiones
- **083** · Probar réplicas locales detrás de un proxy
- **084** · Diagnóstico · Varias réplicas compiten por un puerto fijo
- **085** · Laboratorio · Simular la pérdida del host y documentar qué no se recupera

**Cierre** · Distribuirás las réplicas de pedidos para reducir el impacto de perder una máquina.

**Evidencia** · Simular la pérdida del host y documentar qué no se recupera.
