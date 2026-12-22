# ¿Por qué Lucía espera si el catálogo responde?

Usa la misma copia local, el mismo producto AUD-01 y la [medición inicial](medicion-base.md). Conserva base.json y base.txt. La carga cambia en dos aspectos juntos, hasta veinte usuarios virtuales en vez de uno y sin la pausa de un segundo. Cada prueba hace 50 consultas en total, no por usuario. Esta comparación por sí sola no permite separar los efectos de ambos cambios.

## Reproduce la promoción

1. Deja la tienda en la terminal A. Si se cerró, sigue el [README](README.md) y verifica en el navegador que http://127.0.0.1:8000/catalogo muestra AUD-01. No envíes tráfico a servicios externos.
2. Abre otra terminal en la misma carpeta de carga.js. Protege el resultado anterior. Si configuraste K6_OUT en esa terminal, quítalo con `unset K6_OUT` en Bash o `Remove-Item Env:K6_OUT -ErrorAction SilentlyContinue` en PowerShell. No reutilices el nombre base.json.
3. Ejecuta `k6 run -e CASO=promocion carga.js`. El archivo ya incluye los umbrales. Espera el resumen. Si k6 señala un umbral incumplido, revisa cuál antes de repetir. Guarda el resumen aparte en promocion.txt.
4. Compara primero las 50 iteraciones, las verificaciones de HTTP 200 con AUD-01 y la tasa de errores. Después compara el p95 con 500 ms y el ritmo de consultas completadas por segundo. Si no coinciden las cantidades, investiga antes de comparar.

## Dos ejecuciones de referencia del curso

| Indicador | Habitual | Promoción |
|---|---:|---:|
| Consultas completadas por segundo | 0,88 | 12,56 |
| Verificaciones correctas | 50 de 50 | 50 de 50 |
| Fallos HTTP | 0 % | 0 % |
| p95 de duración que mostró k6 | 149,98 ms | 2,03 s |
| Consultas por debajo de 500 ms | 50 | 9 |

El p95 de la promoción incumplió el umbral. También falló la meta de que al menos 48 de las 50 consultas tardaran menos de 500 ms. Este recuento se obtiene de las duraciones individuales, no del p95. Las mediciones de tu equipo pueden variar. La carga del equipo también influye. Aún no sabemos dónde se acumuló la espera.

Duraciones originales de la promoción en milisegundos, ordenadas de menor a mayor para comprobar el recuento.

```
119.602329 166.29412 178.671244 189.761501 254.235721
283.366419 336.364314 392.898144 450.02625 553.073567
738.395823 812.915296 922.92578 944.02916 1121.144138
1122.325652 1165.55966 1284.64174 1286.158614 1304.930484
1312.675831 1337.332641 1339.280871 1347.622593 1358.456577
1393.866172 1413.432044 1414.982805 1418.706396 1424.429254
1426.621103 1432.939658 1434.690835 1454.586563 1460.920408
1465.06665 1474.542557 1477.011557 1479.228426 1479.830239
1497.726538 1516.067394 1533.700781 1573.443439 1592.365338
1605.615067 1898.399804 2155.618557 2420.456723 2639.21865
```

## Una pregunta distinta sobre ventas

Descarga [promocion.py](promocion.py) con Download raw file en la misma carpeta y ejecuta `python3 promocion.py` o usa el mismo intérprete de la tienda. Lee la primera comparación. Son 60 y 240 pedidos confirmados en dos periodos comparables de una hora. Un identificador repetido cuenta una vez y un pedido cancelado no cuenta. Son datos simulados. La prueba de k6 consultó el catálogo y no realizó ninguna compra.
