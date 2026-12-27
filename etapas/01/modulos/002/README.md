# Módulo 02 · El laboratorio local

[Ver la introducción](https://youtu.be/LaNaCgFUaO0) · [Ruta del curso](../../README.md) · [Comandos](../../../../COMANDOS.md)

Ayer Ana compró unos audífonos. Hoy la tienda no arranca. ¿Cómo comprobarías si el programa desapareció o si lo estamos buscando en otra carpeta? Antes de poner la tienda en Kubernetes practicaremos con una sola máquina. Si el comando de arranque apunta a un archivo inexistente, crear más réplicas repetirá el fallo.

1. [006 · Crear la máquina virtual y guardar Linux limpio](episodios/006/README.md) · [1. Anfitrión](https://youtu.be/7edZWYmBwLA) · [2. Arranque de Debian](https://youtu.be/_c-uItFIXmc) · [3. SSH y copia limpia](https://youtu.be/pxMkltfeqoE)
2. [007 · Encontrar tu ubicación y pedir ayuda en la terminal](episodios/007/README.md) · [Ver video](https://youtu.be/aaevllJToKQ)
3. [008 · Instalar la tienda y comprobar un pedido](episodios/008/README.md) · [Ver video](https://youtu.be/hkz31k0Y4zc)
4. [009 · Investigar un error de arranque sin reinstalar](episodios/009/README.md) · [Ver video](https://youtu.be/aS-qEFifE3A)
5. [010 · Restaurar y comparar dos compras](episodios/010/README.md) · [Ver video](https://youtu.be/1RBOWWiC7Yc)

## ¿Dónde trabajo?

El **anfitrión** es tu equipo Linux. Abre la terminal en la carpeta [lab](lab) para ejecutar `./lab`. Al ejecutar `./lab ssh` entras en la **máquina virtual**. Verifica que `hostname` devuelve `tienda-lab`. Usa `exit` para volver al anfitrión. Cerrar la terminal no apaga la máquina.

El navegador se conecta al puerto local 8086. QEMU lo dirige al puerto 80 de Nginx dentro de la máquina. Nginx sirve la [página](lab/app/index.html) y envía las rutas de la API a la [aplicación Python](lab/app/tienda) en el puerto 8080. [PostgreSQL](lab/app/schema.sql) conserva inventario, pedidos y cobros ficticios. Redis guarda una copia del nombre del producto. Todos los servicios viven en la misma VM. Todavía no hay contenedores ni clúster.

El [asistente](lab/lab) guarda el disco, los puntos de retorno y la clave privada en `~/.local/share/manolito-m02` salvo que definas LAB_HOME. Mantén ese directorio privado. Ejecuta el [instalador](lab/instalar.sh) únicamente mediante `./lab instalar` en esta VM de práctica. Modifica los servicios y el sitio predeterminado de Nginx. La VM tiene salida a Internet y solo publica SSH y la tienda en la interfaz local del anfitrión.

## Cierre · ¿Qué demostraste?

[Ver el cierre del módulo](https://youtu.be/-YUEljZZjoA)

Sin consultar las soluciones, encuentra el ejecutable, explica quién escucha en cada puerto y muestra el estado antes y después de restaurar. ¿Qué descarta que un reintento haya causado un cobro doble? Compara el identificador del movimiento, el total y las existencias en las [pruebas del laboratorio](EVIDENCIA.md).

Una compra correcta nos da una referencia para comparar futuros despliegues. No demuestra cuántos clientes soporta la tienda. En el siguiente módulo investigaremos por qué un archivo visible para ti puede estar fuera del alcance del usuario que ejecuta el servicio.
