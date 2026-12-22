# ¿Las 50 consultas terminaron a tiempo?

Resultados de referencia de una ejecución local con k6, dos plazas y 100 ms de trabajo simulado. Repite ambas pruebas en tu equipo y conserva tus cifras. El percentil 95 describe el tiempo por debajo del que cae aproximadamente el 95 % de las duraciones observadas.

| Prueba | Solicitudes | Ritmo completado | p95 | Fallos HTTP | Producto correcto |
|---|---:|---:|---:|---:|---:|
| Un usuario con pausa | 50 | 0,90/s | 107,46 ms | 0 | 50/50 |
| Hasta 20 usuarios sin pausa | 50 | 19,19/s | 1,03 s | 0 | 50/50 |

Ambas devolvieron AUD-01, pero la segunda incumplió el objetivo de 500 ms. El ritmo medio de consultas completadas no representa compradores por segundo. La prueba cambia el patrón de llegada al variar concurrencia y pausas. Por sí sola no aísla el efecto de cada factor ni demuestra saturación de CPU. En el diagnóstico conserva el mismo patrón y cambia solo las plazas disponibles.
