# 003 · Seguir el identificador de un pedido de prueba

[Volver a la etapa](../../../../README.md) · [Temario](../../../../../../TEMARIO.md)

## Del inicio al catálogo

En la recreación de Manolito Shop, «Ver catálogo» envía `GET /api/catalogo` desde el navegador. Esa ruta pertenece al ejemplo visual. El laboratorio del curso tiene `GET /api/estado` para consultar el resumen de la tienda.

1. El navegador muestra la página inicial y envía la solicitud al pulsar «Ver catálogo».
2. La aplicación consulta a PostgreSQL y recibe la fila del producto. El ejemplo usa audífonos azules, $40 y tres pares disponibles al comienzo.
3. La aplicación prepara el mensaje de respuesta. El navegador recibe el estado 200 y construye el catálogo visible a partir de los datos.

```mermaid
sequenceDiagram
    participant N as Navegador
    participant A as Aplicación de la tienda
    participant D as PostgreSQL
    N->>A: GET /api/catalogo
    A->>D: Consultar productos disponibles
    D-->>A: Audífonos azules, $40, 3 pares
    A-->>N: 200 OK, datos del catálogo
    Note over N: El navegador muestra los productos
```

## Ejercicio con registros de prueba

Encuentra la compra de Ana si el comprobante dice 1048. ¿Basta con filtrar por $45?

| Pedido | Movimiento en pantalla | Importe |
| --- | --- | --- |
| 1048 | MOV-731 | $45 |
| 1049 | MOV-732 | $45 |
| 1050 | MOV-733 | $45 |

En esta práctica, `GET /api/estado` devuelve totales. La comprobación de una fila concreta se hace en PostgreSQL. La consulta vincula `c.pedido` con `p.id`, devuelve 1048 y su cobro 731, y permite contrastarla con MOV-731 en el comprobante. La cuenta de un cliente y la autorización para ver pedidos son conceptos de una tienda real que el video presenta aparte.

<details>
<summary>Comprobar la respuesta</summary>

El pedido 1048 corresponde a MOV-731. El importe coincide con las otras dos filas. El número del pedido y el movimiento asociado permiten elegir su registro.

</details>

## Servidor, programa y proceso

El [archivo tienda](../../../002/lab/app/tienda) contiene el código de Manolito Shop. Su primera línea identifica Python 3 como intérprete. Al ejecutarse, el programa es un proceso de software dentro del servidor. Cuando el navegador solicita información, el proceso atiende la petición y prepara la respuesta. El diagrama usa el mismo símbolo para localizarlo y para abrir el detalle dentro del servidor.

## Evidencia

El [registro del laboratorio](evidencia.json) incluye respuestas HTTP y la consulta que produjo la tabla. Las compras son de prueba y se ejecutaron en una base temporal. Repite la consulta de lectura en el laboratorio local una vez que lo prepares en el módulo 2.

```sql
SELECT p.id AS pedido, c.id AS cobro, c.importe
FROM pedidos p JOIN cobros c ON c.pedido=p.id
ORDER BY p.id;
```

`JOIN` relaciona el cobro con el pedido. `ORDER BY p.id` ordena por número de pedido. En la salida, `1048 | 731 | 45` corresponde a la compra de Ana.

## Recorrido del episodio

- 00:00 El identificador del pedido
- 00:35 De inicio a la petición del catálogo
- 01:57 Pedidos del mismo importe
- 03:15 Unir pedido y cobro en PostgreSQL
- 03:49 Contrastar la fila con el comprobante
- 05:01 Reconstruir la consulta
- 05:23 Regreso al mapa con evidencia
