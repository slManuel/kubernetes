import json
from collections import Counter

with open('base.json', encoding='utf-8') as archivo:
    puntos = (json.loads(linea) for linea in archivo)
    tiempos = [p['data']['value'] for p in puntos
               if p['type'] == 'Point'
               and p['metric'] == 'http_req_duration']

frecuencias = Counter(int(t // 50) for t in tiempos)
print('Muestras:', len(tiempos))
for bloque in sorted(frecuencias):
    inicio = bloque * 50
    cantidad = frecuencias[bloque]
    print(f'[{inicio}, {inicio + 50}) ms |', '#' * cantidad, cantidad)
