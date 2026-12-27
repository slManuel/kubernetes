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

## Fallo de la caché

Detuvimos Redis y consultamos la API a través de Nginx. La respuesta conservó la compra.

```json
{"pedidos":1,"cobros":1,"total":45,"pares":2,"producto":"Audífonos azules","cache":"sin caché"}
```

Después de iniciar Redis, el campo cache volvió a «activa». El resto de los valores se mantuvo. La aplicación incluye un nombre de respaldo para este producto. El mismo resultado no está garantizado si falla la base de datos.

## Tu registro de práctica

| Momento | Pedido y movimiento | Cobros | Total | Pares | ¿Qué comprobaste? |
|---|---|---|---|---|---|
| Antes de restaurar | | | | | |
| Después de restaurar | | | | | |
| Después de repetir la compra | | | | | |

Para comprobar la recuperación compara los datos de la primera y la tercera fila. En la segunda fila debes poder explicar por qué ya no aparece el pedido anterior. Todos los pagos de este laboratorio son locales y ficticios. Restaurar un disco no anula un pago enviado a un proveedor externo.

## Segunda ejecución aislada · 27 de diciembre de 2026

Se creó un disco nuevo con Debian 12, QEMU y KVM a partir de la imagen local verificada. Para evitar conflictos se usaron los puertos de anfitrión 29226 y 29086 en esta repetición. Los ejemplos de la guía mantienen 2226 y 8086. No se repitió la descarga de la imagen.

- **006–007.** Dos CPU virtuales, disco virtual de 12 GiB y nombre tienda-lab. El listado vacío devolvió 0. La carpeta inexistente devolvió 2.
- **008.** En el navegador, el primer envío y su reintento devolvieron 1048 y MOV-731. Los dos resúmenes indicaron dos pares y un cobro ficticio de $45. Redis inactivo cambió la señal de caché. El respaldo del nombre está en el código de la aplicación.
- **009.** Una lectura hecha justo después de arrancar el servicio devolvió 502 y al segundo siguiente 200. Comprueba la respuesta HTTP además del estado de la unidad.
- **010.** Restaurar lista recuperó tres pares y cero cobros. Tras otra restauración, diez envíos de Ana con la misma clave dieron un pedido. De cinco compradores nuevos solo dos obtuvieron producto. Los otros tres recibieron 409. Al final se registraron tres cobros por $135 y cero pares.

Se apagó la máquina temporal. Los cobros son simulados.
