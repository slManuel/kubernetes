# Fundamentos, Linux y redes

[Curso completo](../../TEMARIO.md) · [Comandos](../../COMANDOS.md)

## 001 · La promoción de Manolito Shop

- **001** · [Recorrer catálogo, carrito y pago como cliente](modulos/001/episodios/001/README.md)
- **002** · [Separar navegador, servidor y base de datos](modulos/001/episodios/002/README.md)
- **003** · [Seguir el identificador de un pedido de prueba](modulos/001/episodios/003/README.md)
- **004** · [Diagnóstico · El pago figura dos veces tras reintentar](modulos/001/episodios/004/README.md)
- **005** · [Laboratorio · Dibujar el recorrido y comprobar un único cobro simulado](modulos/001/episodios/005/README.md)

**Evidencia** · Dibujar el recorrido y comprobar un único cobro simulado.

## 002 · El laboratorio local

- **006** · Preparar una máquina Linux aislada y guardar un punto de retorno
- **007** · Moverse por la terminal y pedir ayuda
- **008** · Preparar la tienda de ejemplo, su base y la caché con datos ficticios
- **009** · Diagnóstico · Comando ausente o ruta equivocada
- **010** · Laboratorio · Restaurar el laboratorio y repetir una compra

**Evidencia** · Restaurar el laboratorio y repetir una compra.

## 003 · Archivos y permisos

- **011** · Distinguir rutas absolutas y relativas
- **012** · Leer archivos, filtrar texto y redirigir salidas
- **013** · Relacionar usuario, grupo y permisos con la API
- **014** · Diagnóstico · El proceso no puede leer su configuración
- **015** · Laboratorio · Dar acceso mínimo y probar con dos usuarios

**Evidencia** · Dar acceso mínimo y probar con dos usuarios.

## 004 · Procesos y servicios

- **016** · Identificar el proceso que atiende pedidos
- **017** · Detenerlo de forma ordenada con señales
- **018** · Gestionar el servicio y consultar el diario de systemd
- **019** · Diagnóstico · El servicio arranca y termina inmediatamente
- **020** · Laboratorio · Reconstruir el fallo con registros y validar el reinicio

**Evidencia** · Reconstruir el fallo con registros y validar el reinicio.

## 005 · Recursos del servidor

- **021** · Medir tiempo de CPU y carga
- **022** · Distinguir memoria libre, disponible y caché
- **023** · Interpretar espacio, inodos y espera de disco
- **024** · Diagnóstico · Quedan gigabytes pero no se crean recibos
- **025** · Laboratorio · Comparar df, df -i y du en un disco de prueba

**Evidencia** · Comparar df, df -i y du en un disco de prueba.

## 006 · Red de la tienda

- **026** · Ubicar interfaz, IP, subred y puerta de enlace
- **027** · Seguir la resolución DNS del nombre de la tienda
- **028** · Abrir una conexión TCP al puerto 8080
- **029** · Diagnóstico · Distinguir nombre inexistente, rechazo y espera agotada
- **030** · Laboratorio · Localizar la avería con getent, ip y ss

**Evidencia** · Localizar la avería con getent, ip y ss.

## 007 · HTTP y pedidos seguros

- **031** · Leer método, ruta, cabeceras y cuerpo con curl
- **032** · Relacionar códigos HTTP con errores del cliente y servidor
- **033** · Entender HTTPS, certificados y confianza
- **034** · Diagnóstico · El cliente recibe un certificado para otro nombre
- **035** · Laboratorio · Validar el dominio y correlacionar petición y respuesta

**Evidencia** · Validar el dominio y correlacionar petición y respuesta.

## 008 · Línea base de rendimiento

- **036** · Definir disponibilidad, tasa de pedidos y latencia p95
- **037** · Separar usuarios concurrentes de peticiones por segundo
- **038** · Preparar una carga sintética con límites de parada
- **039** · Diagnóstico · La media parece sana pero el p95 empeora
- **040** · Laboratorio · Medir la capacidad inicial y decidir si lanzar la oferta

**Evidencia** · Medir la capacidad inicial y decidir si lanzar la oferta.
