# Fundamentos, Linux y redes

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 001 · La promoción de Manolito Shop

**[Introducción en YouTube](https://youtu.be/cwItYFU7Tiw)** · ¿Por qué empezamos un curso de Kubernetes siguiendo una compra de Ana?

Kubernetes puede mantener varias copias de la tienda en funcionamiento. Para saber si la tienda funciona bien, también necesitas comprobar que cada compra genera un pedido y un único cobro.

*Bases para CKAD*

- **001** · [Recorrer catálogo, carrito y pago como cliente](modulos/001/episodios/001/README.md)
- **002** · [Separar navegador, servidor y base de datos](modulos/001/episodios/002/README.md)
- **003** · [Seguir el identificador de un pedido de prueba](modulos/001/episodios/003/README.md)
- **004** · [Diagnóstico · El pago figura dos veces tras reintentar](modulos/001/episodios/004/README.md)
- **005** · [Laboratorio · Dibujar el recorrido y comprobar un único cobro simulado](modulos/001/episodios/005/README.md)

**[Cierre en YouTube](https://youtu.be/HguPjxxwL7A)** · Al aumentar las copias de la aplicación, compararás los pedidos, los pagos y las existencias con tu primera compra de prueba.

**Evidencia** · Dibujar el recorrido y comprobar un único cobro simulado.

## 002 · El laboratorio local

**[Introducción en YouTube](https://youtu.be/LaNaCgFUaO0)** · Ayer Ana pudo comprar. Hoy la aplicación no arranca. ¿Dónde empezarías a investigar?

Kubernetes ejecutará la tienda en un contenedor dentro de un pod. En nuestro laboratorio, el contenedor compartirá el núcleo de Linux del nodo. Aprenderás a comprobar qué archivo busca la aplicación y dónde.

*Bases para CKA · CKAD*

- **006** · [Preparar una máquina Linux aislada y guardar un punto de retorno](modulos/002/episodios/006/README.md) · [1. Anfitrión](https://youtu.be/7edZWYmBwLA) · [2. Arranque de Debian](https://youtu.be/_c-uItFIXmc) · [3. SSH y copia limpia](https://youtu.be/pxMkltfeqoE)
- **007** · [Moverse por la terminal y pedir ayuda](modulos/002/episodios/007/README.md) · [Ver video](https://youtu.be/aaevllJToKQ)
- **008** · [Preparar la tienda de ejemplo, su base y la caché con datos ficticios](modulos/002/episodios/008/README.md) · [Ver video](https://youtu.be/hkz31k0Y4zc)
- **009** · [Diagnóstico · Comando ausente o ruta equivocada](modulos/002/episodios/009/README.md) · [Ver video](https://youtu.be/aS-qEFifE3A)
- **010** · [Laboratorio · Restaurar el laboratorio y repetir una compra](modulos/002/episodios/010/README.md) · [Ver video](https://youtu.be/1RBOWWiC7Yc)

**[Cierre en YouTube](https://youtu.be/-YUEljZZjoA)** · Cuando un contenedor se reinicie, comprobarás si el programa existe y si la aplicación lo busca en la carpeta correcta.

**Evidencia** · Restaurar el laboratorio y repetir una compra.

## 003 · Archivos y permisos

**Introducción** · ¿Por qué la aplicación no puede leer un archivo que tú sí puedes abrir?

Kubernetes permite ejecutar aplicaciones con distintos usuarios. Si desconoces sus permisos, podrías impedir el arranque de la tienda o conceder acceso innecesario a información sensible.

*Bases para CKA · CKAD*

- **011** · Distinguir rutas absolutas y relativas
- **012** · Leer archivos, filtrar texto y redirigir salidas
- **013** · Relacionar usuario, grupo y permisos con la API
- **014** · Diagnóstico · El proceso no puede leer su configuración
- **015** · Laboratorio · Dar acceso mínimo y probar con dos usuarios

**Cierre** · Cuando entregues archivos de configuración a un contenedor, comprobarás quién puede leerlos.

**Evidencia** · Dar acceso mínimo y probar con dos usuarios.

## 004 · Procesos y servicios

**Introducción** · ¿Por qué el servicio de pedidos se detiene inmediatamente después de arrancar?

Kubernetes supervisa aplicaciones y puede reiniciarlas cuando fallan. Si desconoces cómo terminan sus procesos, podrías repetir el mismo error sin encontrar la causa.

*Bases para CKA · CKAD*

- **016** · Identificar el proceso que atiende pedidos
- **017** · Detenerlo de forma ordenada con señales
- **018** · Gestionar el servicio y consultar el diario de systemd
- **019** · Diagnóstico · El servicio arranca y termina inmediatamente
- **020** · Laboratorio · Reconstruir el fallo con registros y validar el reinicio

**Cierre** · Investigarás por qué una aplicación se reinicia continuamente y comprobarás que puede detenerse sin interrumpir pedidos.

**Evidencia** · Reconstruir el fallo con registros y validar el reinicio.

## 005 · Recursos del servidor

**Introducción** · ¿Por qué la tienda no puede guardar recibos si todavía quedan gigabytes disponibles?

Kubernetes distribuye aplicaciones entre servidores con recursos limitados. Si confundes el espacio disponible con la capacidad de crear archivos, podrías diagnosticar mal una avería.

*Bases para CKA · CKAD*

- **021** · Medir tiempo de CPU y carga
- **022** · Distinguir memoria libre, disponible y caché
- **023** · Interpretar espacio, inodos y espera de disco
- **024** · Diagnóstico · Quedan gigabytes pero no se crean recibos
- **025** · Laboratorio · Comparar df, df -i y du en un disco de prueba

**Cierre** · Cuando un servidor tenga problemas de almacenamiento, comprobarás qué recurso se agotó antes de ampliar el disco.

**Evidencia** · Comparar df, df -i y du en un disco de prueba.

## 006 · Red de la tienda

**Introducción** · ¿Por qué puedes abrir la tienda desde el servidor, pero no desde otra computadora?

Las aplicaciones de Kubernetes necesitan encontrarse y comunicarse por la red. Si desconoces cómo se establece una conexión, podrías buscar el fallo en el componente equivocado.

*Bases para CKNE · CKAD*

- **026** · Ubicar interfaz, IP, subred y puerta de enlace
- **027** · Seguir la resolución DNS del nombre de la tienda
- **028** · Abrir una conexión TCP al puerto 8080
- **029** · Diagnóstico · Distinguir nombre inexistente, rechazo y espera agotada
- **030** · Laboratorio · Localizar la avería con getent, ip y ss

**Cierre** · Localizarás por qué la aplicación de pedidos no consigue conectarse a su base de datos.

**Evidencia** · Localizar la avería con getent, ip y ss.

## 007 · HTTP y pedidos seguros

**Introducción** · ¿Por qué el navegador advierte que la conexión con la tienda no es segura?

Kubernetes puede dirigir solicitudes hacia distintas aplicaciones y gestionar conexiones cifradas. Si desconoces cómo verificar la identidad del servidor, podrías exponer datos de los clientes.

*Bases para CKNE · CKAD*

- **031** · Leer método, ruta, cabeceras y cuerpo con curl
- **032** · Relacionar códigos HTTP con errores del cliente y servidor
- **033** · Entender HTTPS, certificados y confianza
- **034** · Diagnóstico · El cliente recibe un certificado para otro nombre
- **035** · Laboratorio · Validar el dominio y correlacionar petición y respuesta

**Cierre** · Cuando publiques la tienda con su dominio, comprobarás que el certificado corresponde al sitio correcto.

**Evidencia** · Validar el dominio y correlacionar petición y respuesta.

## 008 · Línea base de rendimiento

**Introducción** · ¿Cómo decides si la tienda soportará la promoción antes de anunciarla?

Medir el rendimiento actual te permite evaluar si aumentar la capacidad en Kubernetes mejora realmente la experiencia. Sin una referencia, podrías ocultar esperas excesivas detrás de un promedio aceptable.

*Bases para CKA*

- **036** · Definir disponibilidad, tasa de pedidos y latencia p95
- **037** · Separar usuarios concurrentes de peticiones por segundo
- **038** · Preparar una carga sintética con límites de parada
- **039** · Diagnóstico · La media parece sana pero el p95 empeora
- **040** · Laboratorio · Medir la capacidad inicial y decidir si lanzar la oferta

**Cierre** · Durante la promoción, compararás los tiempos de respuesta antes y después de añadir capacidad.

**Evidencia** · Medir la capacidad inicial y decidir si lanzar la oferta.
