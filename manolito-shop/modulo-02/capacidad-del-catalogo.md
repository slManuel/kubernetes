# Episodio 15 · ¿Qué pasa si quitamos una copia?

El cálculo presupone 15 consultas sostenibles por segundo y por copia. Para una demanda estimada de 36 por segundo el mínimo teórico es tres. Añadimos una para poder perder una réplica. Comprueba esa hipótesis, sin confundir el cálculo con una prueba de capacidad.

En una copia local nueva del módulo, comprueba tienda.py, validar-capacidad.py y demanda-constante.js. Lee los tres antes de ejecutar. Solo se usa el catálogo ficticio en la interfaz local y no se realizan compras. Necesitas Python 3 y k6 en la ruta de esta terminal. Comprueba k6 version. Si no responde, recupera la ruta del binario como en la clase de instalación. Deja libres los puertos locales 18101 a 18104. Si están ocupados o la verificación falla, detén la práctica y revisa las ventanas de ensayo.

Ejecuta python3 validar-capacidad.py en Linux o macOS, o py -3 validar-capacidad.py en PowerShell. Espera ambas rondas y conserva la nueva carpeta de resultados. El programa crea cuatro procesos de la tienda con datos locales independientes, dos plazas y 100 ms de trabajo cada uno. Verifica AUD-01 y el registro de cada servidor. Llama a k6 con la opción COPIAS=4, detiene la última copia y repite con COPIAS=3. Al terminar cierra sus procesos. El guion de k6 rota el puerto de destino en cada vuelta. Es una distribución de laboratorio, no reproduce una caída durante una petición ni la pérdida de un servidor completo.

Abre resultado-4.txt y resultado-3.txt. En cada ronda se programan 36 llegadas por segundo durante 20 segundos. Cada vuelta hace una consulta. Exige cero iteraciones omitidas, todas las respuestas correctas, cero errores HTTP y p95 menor de 500 ms. Si además se piden al menos 36 consultas completadas por segundo en el resumen global, evalúalo aparte. La tasa del resumen incluye el tiempo de finalización y puede diferir de las llegadas programadas. El número real se lee de la salida, no se presupone que sea exactamente 720.

| Medida de una ejecución local | Cuatro copias | Tres copias |
|---|---:|---:|
| Iteraciones omitidas | 0 | 0 |
| HTTP 200 con AUD-01 | 722/722 | 721/721 |
| Errores HTTP | 0 | 0 |
| p95 HTTP | 153,18 ms | 137,49 ms |
| Consultas completadas por segundo | 35,388920 | 35,843514 |

Ambas rondas superaron los umbrales configurados en k6. Ninguna acreditó 36 consultas terminadas por segundo en el resumen. No autorices la promoción si se exige ese mínimo. La diferencia de p95 no demuestra que tres copias sean mejores. Repite durante más tiempo y mide por ventanas estables antes de decidir. No se han validado las compras ni la pérdida de una máquina.
