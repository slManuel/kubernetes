# Episodio 11 · ¿Dónde se atasca una consulta?

Compara dos y cuatro plazas de la misma aplicación local. Una plaza permite que una petición pase de la cola al trabajo simulado y la consulta SQLite. No equivale a un núcleo de CPU.

## Preparación

Detén con Ctrl+C el servidor del ejercicio anterior en la terminal que lo inició. Cierra las pruebas anteriores. Abre una terminal nueva en manolito-shop/modulo-02. Debes ver comparar-plazas.py, tienda.py y carga.js. Lee los tres antes de iniciar. Usa solo la copia de ensayo, sin datos reales. La herramienta arranca sus propios procesos en 127.0.0.1:8000. Si el puerto está ocupado o el sistema no permite consultar los datos de tu propio proceso, detente. No eleves permisos.

Comprueba con k6 version que el ejecutable está en la ruta de esta sesión. Si falta, recupera la carpeta de instalación de la clase de k6. Prepara un entorno virtual nuevo para aislar psutil, la biblioteca que lee CPU y memoria. Si ya existe .venv-plazas, usa otro nombre en todas las órdenes.

Linux y macOS
```bash
python3 -m venv .venv-plazas
.venv-plazas/bin/python -m pip install psutil
.venv-plazas/bin/python comparar-plazas.py
```

Windows PowerShell
```powershell
py -3 -m venv .venv-plazas
.venv-plazas\Scripts\python.exe -m pip install psutil
.venv-plazas\Scripts\python.exe comparar-plazas.py
```

## Qué observar

La primera línea indica una carpeta de resultados nueva. Se copian únicamente tienda.py y carga.js. El programa fija versión v1, ensayo.db, dirección local y demora de 100 ms en cada proceso. Comprueba el puerto del proceso y AUD-01 antes de enviar tráfico. En cada configuración ejecuta k6 run -e CASO=promocion carga.js. Son hasta 20 usuarios y 50 vueltas compartidas sin pausa. Durante esa ejecución normal lee CPU y memoria residente del proceso Python aproximadamente cada 0,2 segundos. Conserva las lecturas tomadas después de la primera respuesta de carga y antes de la última. La CPU se expresa como porcentaje de un núcleo y la memoria en MiB. No son lecturas de todo el equipo. Si no hay muestras suficientes, conserva la carpeta y repite el laboratorio sin combinar intentos.

Abre resumen-2.txt y resumen-4.txt. Valida 50 iteraciones, 50 solicitudes, 50 verificaciones correctas y cero fallos HTTP por separado antes de comparar los p95. La salida 99 de k6 indica que no se cumplió algún umbral. Busca cuál. Un intento incompleto no sirve para concluir.

La ejecución adicional con --http-debug=full registra las respuestas ficticias en diagnostico-2.txt y diagnostico-4.txt. Puede modificar los tiempos. No uses su p95 como si fuera el del resumen normal. Comprueba de nuevo los recuentos. Busca espera_ms en los cuerpos de las respuestas, ordena los 50 valores y promedia los puestos 25 y 26. La espera mide desde antes de entrar en el semáforo hasta obtener plaza. El programa vuelve a comprobar dos plazas y cierra sus servidores al terminar. No borra tu tienda.

## Referencia medida en Linux

Una corrida por configuración en un equipo con otros procesos activos. Conserva tus propias medidas.

### 2 plazas

Normal y diagnóstico por separado, 50 iteraciones, 50 solicitudes, 50/50 correctas y 0 fallos HTTP en cada una. El p95 normal fue 2,02 s con 17,801149 solicitudes/s.

Pares (CPU %, memoria MiB) de la normal

[(15.0, 22.3), (5.0, 22.8), (5.0, 23.3), (5.0, 23.89), (10.0, 24.5), (5.0, 25.08), (5.0, 25.55), (10.0, 26.16), (5.0, 26.59), (0.0, 27.16), (4.9, 27.51), (4.9, 27.81), (4.9, 28.26), (0.0, 28.73)]

Medianas 5.0 25.855 respectivamente.

Esperas en ms del diagnóstico por orden de impresión

[0.0, 0.0, 104.7, 0.0, 208.4, 206.9, 313.2, 320.8, 418.7, 444.3, 434.6, 436.9, 545.4, 549.3, 648.1, 643.7, 750.4, 749.2, 863.3, 0.0, 967.0, 970.2, 987.9, 990.2, 993.8, 996.9, 990.3, 982.8, 1003.7, 1005.5, 971.5, 984.7, 984.5, 995.0, 986.0, 992.7, 1848.4, 988.9, 973.4, 988.6, 977.1, 993.4, 971.8, 985.6, 964.7, 982.4, 955.7, 966.0, 955.4, 968.8]

Mediana de espera de diagnóstico, 967.9 ms.

### 4 plazas

Normal y diagnóstico por separado, 50 iteraciones, 50 solicitudes, 50/50 correctas y 0 fallos HTTP en cada una. El p95 normal fue 740,94 ms con 34,49403 solicitudes/s.

Pares (CPU %, memoria MiB) de la normal

[(14.7, 23.27), (9.9, 24.47), (9.9, 25.51), (14.9, 26.45), (9.7, 27.38), (5.0, 28.11)]

Medianas 9.9 25.98 respectivamente.

Esperas en ms del diagnóstico por orden de impresión

[0.0, 0.0, 0.0, 0.0, 265.2, 0.0, 0.0, 0.0, 0.0, 143.5, 148.9, 396.2, 505.3, 509.2, 251.1, 249.6, 354.6, 361.5, 360.4, 358.6, 458.3, 0.0, 461.5, 0.0, 838.8, 471.5, 0.0, 0.0, 450.8, 460.4, 0.0, 462.8, 436.5, 442.0, 453.7, 456.9, 903.3, 910.4, 466.3, 461.2, 910.5, 434.5, 914.5, 460.2, 442.4, 898.6, 443.6, 461.8, 446.5, 437.5]

Mediana de espera de diagnóstico, 437 ms.

El p95 normal bajó al aumentar las plazas pero siguió por encima de 500 ms. Se mantuvo la corrección de las respuestas. No autorices la promoción basándote solo en esta mejora. Repite las pruebas y mide SQLite por separado antes de atribuirle la demora.
