# 008 · Una compra de referencia

[Ver video](https://youtu.be/CJIJVfRKG2A)

[Volver al módulo](../../README.md)

¿Cómo sabremos si la tienda sigue funcionando después de llevarla a Kubernetes? Primero necesitamos una compra que podamos repetir. Usa la VM encendida del 007. Desde el anfitrión ejecuta lo siguiente.

```bash
./lab instalar
./lab ssh
systemctl is-active nginx tienda postgresql redis-server
exit
```

La primera instalación descarga paquetes y puede tardar. Espera cuatro líneas con active y comprueba que la API informa de tres pares y cero pedidos. Antes de pulsar el botón de compra, guarda el estado de partida desde el anfitrión.

```bash
./lab apagar
./lab guardar lista
./lab iniciar
curl -s http://127.0.0.1:8086/api/estado
```

Abre <http://127.0.0.1:8086> en tu navegador. Calcula el precio de un par de $40 con $5 de envío. Compra y reintenta el mismo pedido. Compara tu resultado con las [capturas](../../EVIDENCIA.md). La clave ana-01 permite reconocer el mismo intento de compra. Los dos envíos deben devolver el pedido 1048 y el movimiento MOV-731, con un solo cobro de $45 y dos pares restantes.

**Reto opcional dentro de la VM**. Detén la caché, consulta la API y vuelve a iniciar Redis.

```bash
sudo systemctl stop redis-server
curl -s http://localhost/api/estado
sudo systemctl start redis-server
curl -s http://localhost/api/estado
```

El nombre puede recuperarse sin Redis. Los pedidos y cobros permanecen en PostgreSQL. Si aparece un 502, comprueba el servicio tienda y consulta `sudo journalctl -u tienda -n 20` dentro de la VM. Si ya compraste antes de guardar lista, ese punto incluye la compra. Vuelve a limpio y realiza la instalación de nuevo. Guarda el nuevo estado con otro nombre y úsalo en el 010. Sigue con el [diagnóstico](../009/README.md).

### ¿Por qué desaparece el número del pedido al consultar los registros?

Al comprar, `POST /api/pedidos` devuelve el comprobante individual. En la primera compra del laboratorio verás el pedido 1048 y el movimiento MOV-731. Guarda esas referencias antes de pulsar **Consultar registros**.

El navegador solicita entonces `GET /api/estado`. La respuesta resume la tienda. Verás **un pedido, un cobro, $45 y dos pares disponibles**. El número 1048 de la ilustración identifica la compra de Ana. La consulta devuelve la cantidad de pedidos, sin sus identificadores. Puedes comprobarlo en la [aplicación](../../lab/app/tienda) buscando `SELECT count(*) FROM pedidos`.
