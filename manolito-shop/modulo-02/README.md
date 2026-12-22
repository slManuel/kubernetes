# Manolito Shop · Módulo 2

¿Seguirá respondiendo el catálogo durante la promoción? Usa esta copia desechable en tu equipo, sin datos personales ni pedidos reales. Descarga el ZIP del repositorio desde Code → Download ZIP, extráelo y abre la carpeta manolito-shop/modulo-02. Si abriste una terminal en la carpeta raíz extraída, escribe `cd manolito-shop/modulo-02`. Comprueba con `ls` que ves tienda.py y carga.js.

## Una compra antes de medir

Instala [Python 3](https://www.python.org/downloads/) si aún no lo tienes. Comprueba la versión con `python3 --version` en Linux o macOS, o `py -3 --version` en Windows. Ejecuta `python3 tienda.py` o `py -3 tienda.py`. Deja esa terminal abierta y visita http://127.0.0.1:8000/ en el navegador. Busca AUD-01 y pulsa Comprar un par. Anota el identificador del pedido. SQLite crea ensayo.db en la carpeta de trabajo. El identificador cambia en cada compra.

## Repetir el mismo trabajo

Instala [Grafana k6](https://grafana.com/docs/k6/latest/set-up/install-k6/) y verifica `k6 version`. En una segunda terminal, en esta misma carpeta, ejecuta primero `k6 run carga.js` y luego `k6 run -e CASO=promocion carga.js`. Ambas pruebas consultan 50 veces el catálogo local. La primera usa un usuario virtual con una pausa de un segundo tras cada respuesta y la segunda hasta 20 simultáneos sin pausa. No son 50 compradores ni se exige que duren exactamente un minuto. No se crean pedidos durante estas pruebas.

Anota solicitudes completadas, duración, http_req_duration p(95), http_req_failed y checks. El objetivo didáctico es p95 menor que 500 ms, todas las respuestas correctas y cero errores. Un umbral incumplido puede producir un código de salida distinto de cero. Revisa los datos antes de concluir que hubo un fallo del programa.

El laboratorio añade 100 ms de trabajo simulado y dos plazas de atención. Inspecciona espera_ms en /catalogo. Si cambia la espera, eso no demuestra que la CPU esté saturada. Detén la aplicación con Ctrl+C. En Linux o macOS usa `PLAZAS=4 python3 tienda.py`. En PowerShell usa `$env:PLAZAS="4"` y luego `py -3 tienda.py`. Repite la promoción sin cambiar la prueba. Cierra la terminal al terminar. Las cifras solo describen este laboratorio.

## Empaquetar y arrancar

Con Docker en marcha y desde esta carpeta ejecuta cada línea en orden. Confirma primero que los nombres y el puerto estén libres.

```sh
docker build -t manolito-shop:lab .
docker image ls manolito-shop
docker run -d --name tienda manolito-shop:lab
docker ps
docker logs tienda
# Espera a que arranque el proceso. Si la conexión se rechaza, consulta los logs y repite esta prueba.
docker exec tienda python -c "import urllib.request as u; print(u.urlopen('http://127.0.0.1:8000/salud').read())"
docker stop tienda
docker rm tienda
docker run -d --name tienda -p 127.0.0.1:8080:8000 manolito-shop:lab
```

Abre http://127.0.0.1:8080/catalogo y comprueba AUD-01. La base de este contenedor es temporal. Detén y retira solo la copia de ensayo con `docker stop tienda` y `docker rm tienda`. Ejecuta `docker compose config`, `docker compose up -d`, `docker compose ps` y `docker compose logs`. Haz una compra. Ejecuta `docker compose down`, vuelve a levantar el servicio y comprueba que la numeración continúa. El volumen conserva datos locales, no es un respaldo. Termina con `docker compose down`. No uses este servidor de demostración en producción.
