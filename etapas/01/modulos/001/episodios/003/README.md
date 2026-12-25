# 003 · Seguir el identificador de un pedido de prueba

[Volver al módulo](../../../../README.md) · [Temario](../../../../../../TEMARIO.md)

## Ejercicio

Simulación con datos ficticios. No realices pagos reales.

Compara los registros de abajo. ¿Cuál corresponde a Ana si su comprobante dice 1048? ¿Bastaría con filtrar por 45 dólares?

Pedido | Movimiento | Importe | Estado
---|---|---|---
1047 | MOV-730 | $45 | Aprobado
1048 | MOV-731 | $45 | Aprobado
1049 | MOV-732 | $60 | Aprobado

<details>
<summary>Comprobar la respuesta</summary>

El pedido 1048 apunta a MOV-731. El pedido 1047 tiene el mismo total y corresponde a otro movimiento. Antes de mostrar detalles, la aplicación verifica que la cuenta pueda ver ese pedido.

</details>

## Recorrido del episodio

- 00:00 Una compra entre muchas
- 00:36 Qué es un identificador
- 01:05 El número viaja en la petición
- 01:38 Recuperar los detalles
- 02:13 Relacionar pedido y movimiento
- 02:46 Comprobar la respuesta

## Notas para repasar

Mientras preparamos la promoción de Manolito Shop, simulamos varias compras al mismo tiempo. Dos clientes eligieron los mismos audífonos. ¿Cómo encontramos exactamente la compra de Ana?

Observa estos tres pedidos. Dos tienen un total de cuarenta y cinco dólares. Si buscamos solamente por el importe, ¿cómo sabremos cuál debemos revisar?

Volvamos al comprobante de Ana. Encima del producto aparece un dato que habíamos dejado pendiente. Es el número de pedido mil cuarenta y ocho.

Un identificador es un valor que permite distinguir un registro de los demás. En nuestra tienda, dos pedidos diferentes nunca reciben el mismo número.

Recorre la primera columna de la tabla y busca mil cuarenta y ocho. Ya podemos separar la compra de Ana, aunque otra tenga exactamente el mismo precio.

Ana quiere comprobar qué compró. Dentro de nuestra tienda simulada, abre Mis pedidos y selecciona el número mil cuarenta y ocho para consultar sus detalles.

El navegador envía una petición a la aplicación. Esta vez incluye el número del pedido que queremos consultar. Así indicamos exactamente qué información necesitamos recuperar.

Imagina que alguien conoce el número de otra compra. ¿Debería poder verla? El identificador nos ayuda a encontrarla, pero todavía necesitamos comprobar quién está autorizado.

La aplicación identifica a Ana mediante su sesión y consulta la base de datos. Busca un pedido que coincida tanto con su cuenta como con el número solicitado.

La base de datos devuelve el registro correspondiente. Encontramos el importe, el estado pagado y otra referencia que merece atención. Es el movimiento setecientos treinta y uno.

La aplicación devuelve los detalles al navegador. Ana reconoce los audífonos y los cinco dólares del envío. El número sigue siendo el mismo que aparece en su comprobante.

Ahora revisemos el registro simulado del servicio de pago. Este servicio utiliza su propia referencia para identificar el cobro. Aquí aparece como movimiento setecientos treinta y uno.

¿Cómo sabemos que ese cobro corresponde a la compra de Ana? La aplicación guardó la referencia del movimiento dentro del registro del pedido cuando confirmó la compra.

Observa el pedido mil cuarenta y siete. También cuesta cuarenta y cinco dólares, pero está relacionado con otro movimiento. Ahora entendemos por qué el importe resulta insuficiente.

Toma una hoja y escribe el número del pedido de Ana. Busca su referencia de pago en la tabla. ¿Qué movimiento consultarías para comprobar el cobro?

La respuesta es el movimiento setecientos treinta y uno. Para el pedido mil cuarenta y ocho encontramos un único cobro aprobado de cuarenta y cinco dólares.

Ya tenemos un método para investigar una compra entre muchas. Primero localizamos el pedido, después seguimos su referencia de pago y finalmente comprobamos el movimiento registrado.

En la siguiente prueba perderemos una respuesta y alguien intentará pagar otra vez. Investigaremos cómo un solo pedido puede terminar relacionado con dos cobros aprobados.

## Comandos

La práctica no requiere terminal. [Referencia del curso](../../../../../../COMANDOS.md).
