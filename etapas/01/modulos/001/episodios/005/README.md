# 005 · Laboratorio · Dibujar el recorrido y comprobar un único cobro simulado

[Volver al módulo](../../../../README.md) · [Temario](../../../../../../TEMARIO.md)

## Ejercicio

Simulación con datos ficticios. No realices pagos reales.

Dibuja la compra de Ana. Numera las ocho flechas. Comprueba el importe, el pedido, el movimiento y las existencias. Tapa la última flecha y decide cómo verificar el resultado.

Pedido | Movimiento | Importe | Estado
---|---|---|---
1048 | MOV-731 | $45 | Registrado
1049 | MOV-732 | $45 | Registrado
1050 | MOV-733 | $45 | Registrado

<details>
<summary>Comprobar la respuesta</summary>

1. Navegador → aplicación, pedir la compra. 2. Aplicación → datos, consultar. 3. Datos → aplicación, 40 dólares y tres unidades. 4. Aplicación → pagos, cobrar 45 con el envío. 5. Pagos → aplicación, MOV-731 aprobado. 6. Aplicación → datos, guardar el pedido 1048 y descontar un par. 7. Datos → aplicación, guardado y dos pares disponibles. 8. Aplicación → navegador, confirmar. Si se pierde el último mensaje, consulta los registros antes de volver a pagar. El laboratorio permite consultar el resumen mediante GET /api/estado.

</details>

## Recorrido del episodio

- 00:00 Prueba de un único cobro
- 00:37 Separar recorrido y pruebas
- 01:13 1 · Enviar la compra
- 02:07 6 · Guardar pedido y descontar un par
- 02:41 Cuatro peticiones y cuatro respuestas
- 03:17 Simulación de la respuesta perdida
- 03:29 Prueba real del reintento con la misma clave
- 04:05 Regreso al mapa con evidencia


## Notas para repasar

Antes de lanzar la promoción, volvamos a la compra de Ana. Hoy tendrás que demostrar, con un dibujo y registros de prueba, que la tienda cobró una sola vez.

Divide una hoja en dos partes. Arriba dibujaremos el recorrido de la compra. Abajo anotaremos las pruebas que necesitamos para comprobar el resultado.

Ana eligió un par de audífonos de cuarenta dólares. La entrega cuesta cinco dólares y todavía no hay descuentos. Calcula cuánto debería cobrar la tienda.

El total esperado es de cuarenta y cinco dólares. Dibuja el navegador a la izquierda, la aplicación al centro, la base de datos a la derecha y el servicio de pago debajo de la aplicación.

Ana pulsa Comprar. Dibuja una flecha desde el navegador hasta la aplicación. Encima escribe crear pedido. El mensaje solicita un par de audífonos con entrega a domicilio.

La aplicación necesita comprobar el precio y las existencias. Traza una flecha desde la aplicación hasta la base de datos y escribe consultar producto.

Dibuja una flecha de regreso hacia la aplicación. La consulta devuelve un precio de cuarenta dólares y tres pares disponibles. Ana solamente necesita un par.

La aplicación suma el envío y solicita el cobro. Traza una flecha desde la aplicación hasta el servicio de pago. Anota el importe que calculaste al inicio.

El servicio aprueba el cobro de cuarenta y cinco dólares y devuelve la referencia del movimiento setecientos treinta y uno. Dibuja la respuesta hacia la aplicación y copia esa referencia en tu tabla.

La aplicación solicita guardar el pedido mil cuarenta y ocho junto con la referencia del pago y descontar un par de audífonos. Dibuja otra flecha hacia la base de datos y escribe guardar compra.

La base de datos confirma que guardó el pedido como pagado. Añade la flecha de regreso. De los tres pares iniciales descontamos uno, así que deben quedar dos.

Traza la última flecha desde la aplicación hasta el navegador. Ana recibe la confirmación del pedido por cuarenta y cinco dólares. Revisa tu dibujo. ¿Cada solicitud tiene su correspondiente respuesta?

Compara tu hoja con el mapa. Debes tener cuatro solicitudes y cuatro respuestas. La aplicación se comunica con los otros tres componentes. El navegador nunca consulta directamente la base de datos.

Ahora revisa los registros de prueba. Varias compras tienen el mismo importe. ¿Qué referencia corresponde a Ana y cuántos movimientos aprobados pertenecen a su pedido?

Para el pedido mil cuarenta y ocho encontramos un único movimiento aprobado, el setecientos treinta y uno. Su importe coincide con los cuarenta y cinco dólares esperados.

Cambiemos solamente el último paso de la simulación. La tienda guarda la compra, pero la confirmación se pierde antes de llegar al navegador. ¿Qué comprobarías antes de intentar pagar nuevamente?

En una base temporal se ejecutaron dos POST a /api/pedidos con la misma clave ana-01. Las respuestas devolvieron 1048 y MOV-731. GET /api/estado confirmó un pedido, un cobro y dos pares después de ambos POST. La pérdida de la confirmación pertenece a la simulación visual. Puedes cotejar la prueba en el [registro del laboratorio del 003](../003/evidencia.json).

Conserva tu dibujo y la tabla de comprobación. Ya sabes qué verificar cuando una compra termina correctamente. En el cierre del módulo usarás la prueba para explicar qué comprobar si no llega una confirmación. El laboratorio aislado de Linux se prepara en el módulo 2.

## Comandos

La práctica no requiere terminal. [Referencia del curso](../../../../../../COMANDOS.md).
