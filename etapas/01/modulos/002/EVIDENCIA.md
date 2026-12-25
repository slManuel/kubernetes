# Comprobaciones de Manolito Shop

[Regresar al laboratorio](README.md)

Resultados observados en Debian 12 sobre QEMU/KVM con dos procesadores virtuales. Los importes corresponden a cobros simulados.

| Prueba | Pedidos | Cobros | Importe | Pares disponibles |
|---|---:|---:|---:|---:|
| Punto lista | 0 | 0 | $0 | 3 |
| Pago de Ana | 1 | 1 | $45 | 2 |
| Reintento con ana-01 | 1 | 1 | $45 | 2 |
| Restauración de lista | 0 | 0 | $0 | 3 |
| Repetición de la compra | 1 | 1 | $45 | 2 |
| Ensayo independiente desde lista con diez intentos de ana-01 | 1 | 1 | $45 | 2 |
| Cinco claves adicionales sobre los dos pares restantes | 3 | 3 | $135 | 0 |

![Antes de pagar, tres pares disponibles](antes.png)

![Pedido 1048 y movimiento MOV-731 por 45 dólares](despues.png)

En el [diagnóstico](episodios/009/README.md), el comando equivocado devolvió 127. Al ejecutar el programa desde bin, la consulta directa al puerto 8080 devolvió HTTP 200. Al devolver el proceso a systemd, la consulta por Nginx conservó la compra.
