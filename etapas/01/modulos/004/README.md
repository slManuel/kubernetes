# Módulo 04 · ¿Quién atiende el pedido?

![Recorrido de procesos y servicios](Mapa.jpg)

¿La tienda sigue respondiendo al cerrar la terminal? En este laboratorio el servicio del sistema tiene su propia ejecución. Vamos a identificarla y a detener una segunda instancia sin interrumpir la original. Esta distinción nos servirá al estudiar el arranque y la disponibilidad de los contenedores. Todavía trabajamos en Debian.

## Antes de ejecutar

Usa la [máquina virtual del módulo 2](../002/README.md) con la aplicación instalada. Desde la raíz del repositorio, abre la carpeta del ayudante y revisa los dos archivos antes de ejecutarlos. Los scripts requieren la cuenta debian con sudo de la VM del curso. No los uses en producción.

```bash
cd etapas/01/modulos/002/lab
cat ../../004/identificar.sh
cat ../../004/ensayo.sh
./lab ssh 'bash -s' < ../../004/identificar.sh
```

La redirección lee el archivo en tu equipo y lo entrega a Bash en Debian. Para practicar a mano entra con `./lab ssh` y sal con `exit`. Dentro de la VM, confirma que `hostname` dice tienda-lab e `id -nu` dice debian.

## 016 · Del archivo a una respuesta

Abre [la toma original](sesion.txt). Busca User, WorkingDirectory y ExecStart. Conecta MainPID con la fila de ps y el pid del socket 8080. En la toma era 497. Usa el número que obtengas tú. El estado HTTP 200 indica que la consulta directa funcionó. No demuestra que Nginx o el pago funcionen.

## 017 · Una parada ordenada

El siguiente archivo ejecuta **el ensayo completo del 017 al 020**. Lee [el código](ensayo.sh) y mantén a mano [la transcripción de referencia](ensayo.txt). Las funciones start y get y las variables unit y base viven dentro de ese archivo. No pegues las líneas sueltas en una terminal vacía.

```bash
./lab ssh 'bash -s' < ../../004/ensayo.sh
```

Si hay otra escucha en 18080, el ensayo se detiene antes de crear archivos. Comprueba con `sudo ss -ltnp '( sport = :18080 )'` dentro de Debian. Identifica su dueño antes de continuar. No detengas procesos desconocidos. El script crea un directorio temporal en /srv y una unidad transitoria con nombre único. La copia rechaza POST. Busca SIGTERM recibido, Escucha cerrada y Deactivated successfully. La unidad tienda en 8080 permanece intacta.

## 018 · Volver al primer arranque

Lee los primeros intentos de curl. Un rechazo de conexión ocurre antes de recibir una respuesta HTTP. La cantidad de reintentos depende de la velocidad de tu máquina. La toma muestra tres rechazos antes del éxito. El estado active se consultó después. No podemos deducir de esa línea el instante exacto en que empezó a escuchar.

## 019 · Identificar la causa

¿Por qué hay un mensaje Started y después un fallo? Compara el argumento 18081 con la condición de Python. El programa sale con código 1 antes de abrir el socket. El mensaje que exige 18080 explica el fallo. Las cifras de CPU de la ejecución anterior no explican esta salida.

## 020 · Recuperar y volver a probar

Distingue limpiar el estado de fallo, corregir el argumento y reiniciar. Verifica el cuerpo antes y después del reinicio. En la toma, 13977 corresponde al inicio del ejercicio y 14020 al final. Son ejemplos. El script comprueba que no cambió el PID de la tienda original y consulta su estado. Al salir retira la unidad de práctica y el archivo temporal.

## Reto de cierre

Desde la misma carpeta del anfitrión, después del ensayo, repite la primera prueba y comprueba la escucha temporal.

```bash
./lab ssh 'bash -s' < ../../004/identificar.sh
./lab ssh "ss -H -ltn '( sport = :18080 )'"
```

Compara los datos con los tuyos de partida. En el ensayo eran tres pares, cero pedidos y cero cobros. La última consulta de sockets debe terminar correctamente y sin filas. Explica qué demuestra cada resultado y qué falta para afirmar que se podría completar una venta.

[Referencia de comandos](../../../../COMANDOS.md)
