# Una referencia antes de la promoción

Ejecuta la prueba únicamente contra la copia local de la tienda de este módulo. Esta medición de referencia se obtuvo con k6 v2.4.0, un usuario, 50 iteraciones, una pausa de un segundo por iteración y 100 ms de trabajo simulado. Tu equipo puede dar otros tiempos.

En el primer intento empezó la prueba antes de que el servidor aceptara conexiones. Hubo un rechazo y 49 de 50 verificaciones correctas. El p95 fue 159,21 ms, pero hubo un 2 % de fallos. Descartamos esa ejecución como referencia por no cumplir la meta de cero errores. En el segundo intento verificamos antes en el navegador que http://127.0.0.1:8000/catalogo devolvía AUD-01. Los tiempos, resumen y gráfica siguientes proceden únicamente de esa segunda ejecución.

## Repetir la medición

Conserva el servidor en la terminal A. Usa una terminal B nueva en la carpeta del módulo. Si ya existen base.json o base.txt, conserva la ejecución anterior en otra carpeta antes de continuar. Consulta la [instalación oficial de k6](https://grafana.com/docs/k6/latest/set-up/install-k6/) y sigue la sección de tu sistema. Comprueba la versión con `k6 version`.

En macOS o Linux usa estas instrucciones. La segunda consulta no debe imprimir ningún valor.

```sh
printenv CASO
unset CASO
printenv CASO
export K6_OUT=json=base.json
printenv K6_OUT
k6 run carga.js
unset K6_OUT
python3 grafica.py
```

En Windows con PowerShell usa estas. Si tu intérprete era otro, conserva su nombre.

```powershell
$env:CASO
Remove-Item Env:CASO -ErrorAction SilentlyContinue
$env:CASO
$env:K6_OUT="json=base.json"
$env:K6_OUT
k6 run carga.js
Remove-Item Env:K6_OUT
py -3 grafica.py
```

Antes de ejecutar, verifica que CASO no tiene valor y que la salida de K6_OUT es json=base.json. El escenario debe indicar 1 max VUs. Si muestra 20, interrumpe con Ctrl+C, aparta el archivo incompleto y revisa la variable. Conserva el resumen de tu propia ejecución.

## Resumen de referencia

```text
█ THRESHOLDS 

    checks
    ✓ 'rate==1' rate=100.00%

    http_req_duration
    ✓ 'p(95)<500' p(95)=149.98ms

    http_req_failed
    ✓ 'rate==0' rate=0.00%


  █ TOTAL RESULTS 

    checks_total.......: 50      0.882169/s
    checks_succeeded...: 100.00% 50 out of 50
    checks_failed......: 0.00%   0 out of 50

    ✓ HTTP 200 y AUD-01

    HTTP
    http_req_duration..............: avg=125.34ms min=107.31ms med=121.29ms max=190.06ms p(90)=143.67ms p(95)=149.98ms
      { expected_response:true }...: avg=125.34ms min=107.31ms med=121.29ms max=190.06ms p(90)=143.67ms p(95)=149.98ms
    http_req_failed................: 0.00%  0 out of 50
    http_reqs......................: 50     0.882169/s

    EXECUTION
    iteration_duration.............: avg=1.13s    min=1.11s    med=1.12s    max=1.19s    p(90)=1.15s    p(95)=1.16s   
    iterations.....................: 50     0.882169/s
    vus............................: 1      min=1       max=1
    vus_max........................: 1      min=1       max=1

    NETWORK
    data_received..................: 13 kB  229 B/s
    data_sent......................: 3.9 kB 69 B/s




running (0m56.7s), 0/1 VUs, 50 complete and 0 interrupted iterations
catalogo ✓ [ 100% ] 1 VUs  0m56.7s/1m15s  50/50 shared iters
```

## Duraciones en milisegundos, en orden de captura

```text
124.374513 138.265358 107.315925 118.403070 114.290281
171.830218 115.901314 121.454699 135.163852 114.682839
133.119939 132.250446 118.495771 107.342154 128.062480
114.702863 112.781058 143.420293 127.443150 121.126456
126.293926 118.298394 190.066988 108.646992 117.426156
114.095842 121.140204 108.164910 112.094759 108.731891
122.488182 126.006332 118.203969 120.198404 135.923734
119.683897 139.139583 145.987291 109.337918 124.732601
114.910428 122.241360 129.968698 152.399577 147.037277
117.571071 127.282193 123.075681 126.694923 119.037009
```

## Salida de grafica.py

```text
Muestras: 50
[100, 150) ms | ############################################### 47
[150, 200) ms | ### 3
```

## Ejemplo de base.txt

Catálogo local con 1 usuario. Duración 56,7 s. Hubo 50 iteraciones y 50 solicitudes, 0,882169 solicitudes/s, 50 comprobaciones correctas, 0 % de fallos y p95 de 149,98 ms. La meta de p95 inferior a 500 ms, contenido correcto y cero errores se cumplió con este patrón. No demuestra cuántas compras admite la tienda. Para la promoción conserva tu propia medición.
