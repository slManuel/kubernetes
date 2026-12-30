# 004 · Diagnóstico · El pago figura dos veces tras reintentar

[Volver al módulo](../../../../README.md) · [Temario](../../../../../../TEMARIO.md)

## Ejercicio

Este incidente es un modelo con datos de prueba. La clave C-52 ilustra una solución con proveedor de pagos. El laboratorio del módulo 2 utiliza ana-01 con un cobro ficticio guardado localmente.

El pedido 1052 debía costar 45 dólares. Se perdió la primera respuesta y el cliente reintentó. ¿Qué evidencias permiten calcular el exceso? ¿Cómo lo evitarías?

Pedido | Movimiento | Importe | Estado
---|---|---|---
1052 | MOV-801 | $45 | Aprobado
1052 | MOV-802 | $45 | Aprobado

<details>
<summary>Comprobar la respuesta</summary>

Dos movimientos distintos aprobados por 45 dólares suman 90. El exceso es de 45 dólares. Investiga el estado final con el proveedor y verifica la corrección. Una clave estable como C-52 identifica la misma intención de pago en ambos intentos. Resérvala de manera atómica, conserva el resultado y utiliza la protección de idempotencia del proveedor. Prevenir reintentos duplicados no revierte cargos previos.

</details>

## Recorrido del episodio

- 00:00 El pago figura dos veces
- 01:03 Tienda · total
- 01:33 Guardar la referencia
- 01:54 ¿El aviso demuestra un rechazo?
- 02:40 Exceso de $45
- 02:54 Identificar la intención con C-52
- 03:55 Regreso al mapa con evidencia


## Notas para repasar

Hoy investigaremos una compra diferente a la de Ana. El pedido mil cincuenta y dos debía costar cuarenta y cinco dólares, pero aparecen dos cobros.

Observa las dos referencias del servicio de pago. Son movimientos diferentes y ambos aparecen aprobados. ¿Cómo podemos comprobar si pertenecen realmente al mismo pedido?

Consultamos los intentos de pago guardados por la tienda. Ambos corresponden al pedido mil cincuenta y dos. Ahora reconstruiremos lo sucedido, comenzando por el primer intento.

Retrocedamos unos segundos. El cliente pulsa Pagar una sola vez. Su navegador envía a la aplicación la solicitud para completar el pago de este pedido.

La aplicación comprueba el importe del pedido y solicita al servicio de pago que cobre cuarenta y cinco dólares utilizando nuestra tarjeta de prueba.

El servicio de pago aprueba la operación y devuelve el movimiento ochocientos uno. La aplicación recibe la respuesta. Hasta aquí tenemos exactamente un cobro aprobado.

La aplicación guarda la referencia del movimiento y marca el pedido como pagado. La base de datos conserva esos cambios antes de que la tienda responda al navegador.

Ahora ocurre el problema. La aplicación envía la confirmación, pero la conexión se interrumpe durante el recorrido. El navegador nunca recibe el mensaje completo.

El navegador deja de esperar y muestra un aviso. Si solamente pudieras ver esta pantalla, ¿podrías asegurar que el servicio rechazó el cobro?

El cliente interpreta el aviso como un rechazo y vuelve a pulsar Pagar. Llega una segunda solicitud para el mismo pedido. Aquí descubriremos el defecto de nuestra aplicación.

Nuestra aplicación defectuosa procesa cada solicitud como una operación nueva. Sin comprobar el pago anterior, vuelve a pedir al servicio que cobre cuarenta y cinco dólares.

El servicio recibe una nueva operación y también la aprueba. Esta vez devuelve el movimiento ochocientos dos. La tienda registra el segundo resultado bajo el mismo pedido.

Sumemos los dos movimientos aprobados. Tenemos noventa dólares frente a los cuarenta y cinco esperados. Pagamos cuarenta y cinco de más. La respuesta perdida motivó el reintento y la aplicación permitió cobrar nuevamente.

Repitamos la simulación desde el principio con una mejora. Antes del primer intento, asignamos a esta intención de pago una clave que llamaremos ce cincuenta y dos. Conservaremos esa misma clave al reintentar.

Antes de cobrar, la aplicación reserva esa clave en la base de datos mediante una operación que impide duplicados. También comparte la clave con el servicio de pago y guarda el resultado.

Si llega nuevamente la misma solicitud con esa clave, la aplicación recupera el resultado guardado. Si todavía está en proceso, espera o consulta su estado antes de continuar.

La aplicación devuelve la confirmación sin repetir el cobro. A esta propiedad la llamamos idempotencia. Para proteger también los reintentos externos, el servicio de pago debe admitirla.

La prevención no corrige cobros anteriores. En nuestro caso simulado, corresponde investigar ambos movimientos, gestionar la devolución del excedente y verificarla. En el laboratorio comprobaremos una compra completa.

## Comandos

La práctica no requiere terminal. [Referencia del curso](../../../../../../COMANDOS.md).
