# 010 · Restaurar y repetir una compra

[Ver video](https://youtu.be/FbZRRUK_Ekw)

[Volver al módulo](../../README.md)

Anota los pedidos, cobros, importe y pares disponibles. En el anfitrión ejecuta lo siguiente. Restaurar sustituye el disco de trabajo por una copia basada en el punto elegido. Los cambios posteriores dejan de verse en la VM.

```bash
curl -s http://127.0.0.1:8086/api/estado
./lab apagar
./lab restaurar lista
./lab iniciar
curl -s http://127.0.0.1:8086/api/estado
```

Si ves un pedido después de restaurar, revisa cuándo guardaste el punto. Si falta la tienda, quizá elegiste limpio. Con lista debes ver tres pares y cero pedidos. Recarga <http://127.0.0.1:8086>, repite la compra y compara el movimiento y el inventario con el 008. Repetir un identificador después de restaurar es esperable porque también retrocedió la base de datos.

## ¿Y si llegan cinco clientes y solo quedan dos pares?

Vuelve a empezar con tres pares. El siguiente ensayo consume todo el inventario ficticio. Ejecútalo desde el anfitrión sin hacer compras manuales durante la prueba.

```bash
./lab apagar
./lab restaurar lista
./lab iniciar
python3 pruebas.py
```

[El ensayo](../../lab/pruebas.py) comprueba una clave vacía, diez solicitudes de la misma compra y cinco clientes distintos. Dos clientes consiguen comprar y tres reciben HTTP 409. Incluso sin existencias, reintentar la compra original recupera su comprobante. Explica por qué quedan tres pedidos y no quince. Verifica tus cifras en la [tabla de resultados](../../EVIDENCIA.md).

Para el próximo módulo apaga, restaura lista y deja la máquina apagada hasta que la necesites.

```bash
./lab apagar
./lab restaurar lista
```

## ¿Por qué volvimos a ver 1048 y MOV-731?

En el [esquema de la tienda](../../lab/app/schema.sql) hay una secuencia para pedidos que empieza en 1048 y otra para cobros que empieza en 731. La aplicación añade el prefijo MOV- al mostrar el movimiento. El punto `lista` conserva ambas secuencias antes de su primer uso.

Restaurar ese disco recupera las secuencias, además de las filas y las existencias. En cambio, borrar las filas de una tabla por sí solo no reinicia su secuencia. Ver cero pedidos no basta para deducir cuál será el próximo identificador.

Compara dos situaciones. Si pulsas **Reintentar el mismo pedido** sin restaurar, la tienda encuentra la clave `ana-01` ya guardada y devuelve el comprobante existente. Si restauras y vuelves a comprar, crea un registro nuevo en el laboratorio con los mismos números iniciales. Ninguna de las dos pruebas envía dinero a un proveedor externo.
