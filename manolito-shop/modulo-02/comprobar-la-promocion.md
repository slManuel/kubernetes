# Episodio 10 · Dos mediciones que sí se pueden comparar

Usa esta hoja antes de comenzar el video y mantenla abierta junto a la terminal. Solo se emplean el servidor local y datos ficticios. Trabaja en la carpeta modulo-02, con tienda.py, carga.js, promocion.py y [grafica.py](grafica.py). Si falta el último, abre su enlace, pulsa Download raw file y guárdalo junto a base.json. Abre grafica.py con el editor. Selecciona los puntos http_req_duration de base.json y muestra «Muestras» con la cantidad de duraciones.

## Antes de iniciar o recuperar la tienda en A

Conserva un proceso anterior únicamente si conoces sus condiciones y se mantuvo sin cambios. No puedes deducirlas de la versión. Si no las conoces, guarda por separado los resultados de la ejecución anterior, conserva ensayo.db, detén tu copia con Ctrl+C y repite desde la referencia habitual. Un proceso ya iniciado conserva los valores con los que arrancó.

En una terminal de ensayo de macOS o Linux ejecuta cada línea.
```bash
unset PLAZAS DEMORA_MS BASE ESCUCHA VERSION
printenv PLAZAS
printenv DEMORA_MS
printenv BASE
printenv ESCUCHA
printenv VERSION
```

En PowerShell usa estas dos líneas.
```powershell
Remove-Item Env:PLAZAS,Env:DEMORA_MS,Env:BASE,Env:ESCUCHA,Env:VERSION -ErrorAction SilentlyContinue
Get-Item Env:PLAZAS,Env:DEMORA_MS,Env:BASE,Env:ESCUCHA,Env:VERSION -ErrorAction SilentlyContinue
```

Las consultas deben quedar sin valores. Si queda alguno, detente. Inicia con `python3 tienda.py` o `py -3 tienda.py` en Windows. Visita http://127.0.0.1:8000/catalogo. Comprueba AUD-01 y registra version. Si reiniciaste con estas variables ausentes, los valores de tienda.py son 2 plazas, 100 ms de trabajo, ensayo.db, 127.0.0.1 y v1. Mantén este proceso para ambas pruebas. Si lo interrumpes, recupera la configuración y vuelve a medir ambas.

## Acepta o repite la referencia

En B, reúne el resumen de base.txt, las condiciones anotadas y base.json de una única ejecución. Confirma CASO ausente al medir, un usuario, la pausa sleep(1) en carga.js, 50 iteraciones, 50 verificaciones correctas y cero errores HTTP. Ejecuta `python3 grafica.py` o `py -3 grafica.py` desde la carpeta de base.json. Busca «Muestras: 50». Este número por sí solo no demuestra que el archivo sea de esa ejecución. Si falta cualquier requisito o no puedes demostrar la procedencia, conserva los archivos anteriores en otra carpeta y repite [la medición inicial](medicion-base.md). Si debes repetir, sigue este orden.
1. Aparta solo los resultados anteriores, antes de crear el nuevo base.txt. Abre medicion-base.md y completa la preparación de B sin ejecutar todavía la carga.
2. En un base.txt nuevo escribe el producto, la versión observada y los ajustes de A. No muevas ese archivo nuevo. Ejecuta la medición siguiendo la guía y añade su resumen al final sin sobrescribir las condiciones.
3. Comprueba de nuevo la gráfica, el número de muestras y el resumen. Si aceptaste la referencia anterior verifica que ya figuren las mismas condiciones en su registro.

## Si se interrumpe una prueba

Si solo se interrumpe la carga en B y A sigue intacta, aparta el resultado incompleto y repite esa carga. Si tuviste que detener o arrancar otra vez A, incluso al volver otro día, regresa al primer paso de esta hoja, comprueba las variables y el catálogo, y mide de nuevo la referencia y la promoción. Ver AUD-01 confirma disponibilidad, pero no prueba que se conservaron los ajustes.

## Durante y después de la promoción

Antes de ejecutar, aparta cualquier promocion.txt anterior y anota en una hoja el producto, la versión devuelta por /catalogo y los ajustes de la terminal A. Ejecuta la [prueba promocional](promocion-catalogo.md). Al terminar guarda el resumen en promocion.txt como indica el video. Añade a ese mismo archivo el producto, la versión y los ajustes anotados. El resumen de k6 no contiene la versión de la tienda.

Abre los dos archivos lado a lado. Rellena solo con observaciones propias.

| Comprobación | base.txt | promocion.txt |
|---|---|---|
| Producto y versión | | |
| Plazas y demora | | |
| Base de datos y dirección | | |
| Iteraciones y verificaciones correctas | | |
| Errores HTTP | | |
| p95 con su unidad | | |
| Consultas por segundo | | |

Si cambió el producto, la versión, la configuración o el proceso del servidor, no compares esas mediciones. El cambio que estudiamos es el patrón de carga, de un usuario con pausa a un máximo de veinte sin pausa.
