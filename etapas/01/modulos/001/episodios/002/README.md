# 002 · Separar navegador, servidor y base de datos

[Volver al módulo](../../../../README.md) · [Temario](../../../../../../TEMARIO.md)

## Ejercicio

Simulación con datos ficticios. No realices pagos reales.

Cierra la pestaña después de comprar y vuelve a Mis pedidos. Dibuja la consulta. ¿Debe volver a intervenir el servicio de pago?

<details>
<summary>Comprobar la respuesta</summary>

Navegador → aplicación → base de datos → aplicación → navegador. La aplicación valida la sesión y el acceso al pedido. El pedido 1048 ya está guardado. Leerlo no requiere cobrar otra vez.

</details>

## Recorrido del episodio

- 00:00 Una compra, tres tareas
- 00:37 Dónde se conserva el pedido
- 01:15 Consultar el producto
- 01:48 Autorizar el pago
- 02:26 Confirmar el registro
- 03:01 Volver a Mis pedidos

## Notas para repasar

Antes de la promoción, Ana compró un par de audífonos. Pagó cuarenta dólares por el producto y cinco por el envío. ¿Dónde quedó guardado su pedido cuando cerró la página?

Empecemos en la computadora de Ana. El navegador es el programa que abre la tienda. Dibuja los botones y recoge lo que ella selecciona. En este ejemplo, el carrito está en la página.

Al otro lado hay un servidor. Es una computadora que atiende solicitudes. Allí corre la aplicación de Manolito Shop, el programa que aplica las reglas de la tienda.

La aplicación necesita recordar las compras. Para eso usa una base de datos. Imagina una libreta organizada donde cada pedido tiene su propia ficha, que podemos volver a consultar.

Miremos el mapa completo. Cada pieza representa una función. Aquí dibujamos la aplicación y la base de datos por separado para seguir la conversación. Podrían compartir una máquina.

Ana pulsa Comprar. El navegador envía una petición a la aplicación. Hache te te pe es el protocolo que usan para comunicarse. El mensaje pide crear un pedido con un par de audífonos y entrega a domicilio.

¿Puede la tienda confiar en cualquier precio que llegue desde la página? Alguien podría modificarlo. Por eso, la aplicación consulta el precio y las existencias en su propia base de datos.

La base de datos devuelve el precio de cuarenta dólares y tres pares disponibles. La aplicación compara esos tres pares con el único par que pidió Ana.

Hay suficientes unidades. La aplicación suma cinco dólares por el envío. Como todavía no empieza la oferta, el importe es de cuarenta y cinco dólares.

Falta una pieza. Para cobrar, nuestra aplicación se comunica con un servicio de pago externo. Usamos una simulación, sin dinero real. El servicio recibe la solicitud por cuarenta y cinco dólares.

El servicio responde que aprobó el cobro. Devuelve una referencia del movimiento. Aún falta guardar el pedido. Un cobro aprobado por sí solo no demuestra que ese paso terminó.

En esta compra todo sale bien. La aplicación pide guardar el pedido mil cuarenta y ocho con la referencia del cobro y descontar un par. Ambas modificaciones se guardan juntas en la base de datos.

La base de datos confirma que guardó los cambios. Ahora quedan dos pares. Si hubiera fallado ese guardado tras el cobro, la tienda tendría que investigar la diferencia.

La aplicación envía una respuesta al navegador con el número de pedido y el importe. El navegador usa esos datos para mostrarle a Ana la confirmación.

Ana cierra la pestaña. Desaparece la pantalla de confirmación. Detente a pensar. ¿El pedido también se borró? ¿En qué pieza del mapa buscarías la respuesta?

El pedido sigue en la base de datos. Al abrir Mis pedidos con su sesión, Ana solicita una consulta. La aplicación comprueba su identidad, busca el registro y devuelve el resultado. Esta consulta no genera otro cobro.

Con cientos de clientes, cada uno de estos pasos puede tardar más. Una página lenta por sí sola no nos dice dónde está la demora. Necesitamos seguir una compra concreta entre muchas.

Dibuja el navegador, la aplicación y la base de datos. Traza las flechas de ida y vuelta de una consulta. En el próximo episodio seguiremos el pedido de Ana por su número, aunque haya otros pedidos al mismo tiempo.

## Comandos

La práctica no requiere terminal. [Referencia del curso](../../../../../../COMANDOS.md).
