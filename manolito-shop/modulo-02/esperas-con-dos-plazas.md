# Episodio 13 · ¿Una máquina mayor resolvería la espera?

En la copia local de Manolito Shop se mantuvieron la versión v1, dos plazas y 100 ms de trabajo simulado por plaza. Se verificó la variable de arranque del proceso local. El resultado fue `PLAZAS=2`. En Linux se ejecutó `PLAZAS=2 python3 tienda.py` en una carpeta de laboratorio independiente. El catálogo respondió con AUD-01 antes de iniciar k6.

## Primero medir y después observar

La ejecución normal de `k6 run -e CASO=promocion carga.js` devolvió 50 comprobaciones correctas de 50 y un p95 de 2,52 s. Son datos de esta ejecución. El documento mediciones.md recoge otro ensayo. No se pueden deducir esperas individuales del p95.

En una segunda ejecución se usó `k6 run --http-debug=full -e CASO=promocion carga.js` únicamente con los datos ficticios de la copia local. Esta opción muestra contenido de las respuestas, por lo que nunca se debe utilizar aquí con datos de clientes ni credenciales. Se registraron 50 verificaciones correctas de 50. Estas fueron las tres primeras respuestas en el orden en que se imprimieron. Se omiten los metadatos internos del registrador. El detalle puede cambiar el tiempo de la prueba.

### Respuesta 1

```http
HTTP/1.0 200 OK
Connection: close
Content-Length: 76
Cache-Control: no-store
Content-Type: application/json; charset=utf-8
Date: Wed, 23 Dec 2026 00:48:30 GMT
Server: BaseHTTP/0.6 Python/3.14.7

{"sku": "AUD-01", "nombre": "Audífonos", "version": "v1", "espera_ms": 0.0}
```

### Respuesta 2

```http
HTTP/1.0 200 OK
Connection: close
Content-Length: 76
Cache-Control: no-store
Content-Type: application/json; charset=utf-8
Date: Wed, 23 Dec 2026 00:48:30 GMT
Server: BaseHTTP/0.6 Python/3.14.7

{"sku": "AUD-01", "nombre": "Audífonos", "version": "v1", "espera_ms": 0.0}
```

### Respuesta 3

```http
HTTP/1.0 200 OK
Connection: close
Content-Length: 78
Cache-Control: no-store
Content-Type: application/json; charset=utf-8
Date: Wed, 23 Dec 2026 00:48:30 GMT
Server: BaseHTTP/0.6 Python/3.14.7

{"sku": "AUD-01", "nombre": "Audífonos", "version": "v1", "espera_ms": 109.5}
```

## Decisión

Dividimos la espera en milisegundos por los 100 ms de trabajo simulado y multiplicamos por 100. Las proporciones son 0 %, 0 % y 109,5 %. La última supera el 100 % porque esperó más tiempo del que dura el trabajo simulado. No es el porcentaje del tiempo total.

Solo una de estas tres respuestas alcanzó el criterio de 50 ms. No extrapolamos esa frecuencia al conjunto de consultas. Tanto con el presupuesto de 4 GB como con el de 8 GB, el programa conservaría sus dos plazas si no cambia la configuración. No se amplió la RAM ni se midió aquí la utilización de memoria o CPU. Antes de invertir, falta registrar ambas durante la misma carga y comparar pruebas repetidas.
