# Apertura · El laboratorio local

En el módulo anterior seguimos el pedido de Ana hasta el comprobante. Ahora usamos una máquina virtual con Debian para comprobar qué ocurre si dejamos la pestaña abierta y apagamos la máquina que atiende Manolito Shop.

## Qué se observa

| Momento | Evidencia |
| --- | --- |
| Antes de apagar | El comprobante indica 1048 y MOV-731. El resumen muestra un cobro ficticio por $45 y dos pares disponibles. |
| Con Debian apagado | La página ya cargada conserva la imagen y el recuento anterior. El intento de repetir el pedido muestra que la aplicación del navegador no pudo confirmarlo. |
| Después de arrancar | La consulta nueva al estado devuelve un pedido, un cobro por $45 y dos pares. Al repetir el pedido de Ana con la misma clave, el comprobante vuelve a indicar 1048 y MOV-731. |

El navegador corre en el anfitrión y el proceso Python vive en Debian. En el laboratorio, Nginx recibe la petición dentro de la máquina virtual y la envía a la aplicación. PostgreSQL guarda los datos de la compra. [Guía del módulo](../../README.md) · [Interfaz real](../../lab/app/index.html) · [Evidencia de la compra](../../EVIDENCIA.md).

## Dos puntos de retorno

El episodio 006 guarda `limpio` con Debian preparado. En el 010 se restaura `lista`, una copia con la tienda instalada antes de la compra. En ese punto quedan tres pares y cero pedidos y cobros. [Preparar el anfitrión](../006/README.md) · [Restaurar y repetir la compra](../010/README.md).
