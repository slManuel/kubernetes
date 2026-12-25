# 001 · La primera compra

[Fundamentos, Linux y redes](../../../../README.md) · Módulo 001 · La promoción de Manolito Shop

Mañana habrá una oferta. Antes de abrirla al público, Ana necesita verificar que una sola compra funciona. En este ejercicio todo es simulado. No uses tarjetas reales ni introduzcas información personal.

## Sigue el recorrido

| Tiempo | Acción de Ana | Qué observar |
|---|---|---|
| 00:00 | Entra en la tienda | La promoción todavía no está activa. |
| 00:19 | Compara audífonos y altavoz | Cada par azul cuesta $40. Hay tres pares disponibles. |
| 00:46 | Agrega un par y cambia la cantidad | Dos pares cuestan $80. Al quitar uno, el subtotal vuelve a $40. El carrito de esta tienda no reserva unidades. |
| 01:23 | Elige entrega a domicilio | El envío añade $5. Subtotal y total son cantidades distintas. |
| 01:51 | Pulsa una sola vez el botón de pago | «Procesando» significa que todavía falta una respuesta. |
| 02:10 | Abre Mis pedidos y la tarjeta de prueba | El pedido registra lo comprado. El movimiento registra el importe cobrado. |
| 02:50 | Examina un segundo caso sin confirmación | ¿Qué pruebas faltan antes de decidir si se debe volver a pagar? |

## Ejercicio

Usa la [hoja de observación](observaciones.csv) o dibuja cinco casillas en papel. Para cada paso anota qué cambió y qué sigue sin estar demostrado. Completa la fila de la compra original y la del caso alternativo por separado.

1. Si Ana vuelve a un solo par, ¿qué importe debe figurar en el movimiento?
2. ¿Por qué la referencia bancaria y el número de pedido pueden ser distintos?
3. Si el carrito queda vacío y no aparece un pedido, ¿pagarías otra vez?

<details>
<summary>Contrastar con el resultado de la simulación</summary>

**Compra confirmada.** Un par de $40 más $5 de envío da $45. En Mis pedidos aparece una compra, #1048. La tarjeta muestra un solo movimiento aprobado, MOV-731, a las 10:24 por $45. Los identificadores pertenecen a registros distintos. El inventario visible baja de tres a dos pares al confirmarse la compra.

**Caso alternativo.** El movimiento MOV-846 de las 11:07 corresponde a otro ejemplo. No lo sumes al anterior. El carrito vacío no demuestra el resultado del pago. Consulta pedidos y movimientos. Si aparece el cobro pero falta el pedido, conserva referencia, hora e importe y consulta con soporte antes de reintentar. Nunca compartas el número completo de una tarjeta.

</details>

## Qué entregar

Un diagrama desde catálogo hasta confirmación y dos conclusiones breves. Indica qué demuestra cada evidencia y por qué una compra correcta todavía no demuestra que la tienda soporte cientos de clientes.

## Comandos

Este episodio se observa desde el punto de vista del cliente. No requiere terminal. El [índice general](../../../../../../COMANDOS.md) reúne los comandos de las clases técnicas.
