"""Simulación local. Desde la carpeta del laboratorio ejecuta python3 promocion.py.
No se envían peticiones ni pagos. Los datos son ficticios y editables.
"""
from math import ceil

def ventas(pedidos):
    # Una hora de actividad. Reintentar la confirmación no crea otra venta.
    eventos = [(i, "confirmado") for i in range(pedidos)]
    eventos += [(0, "confirmado"), (pedidos, "cancelado")]
    return len({clave for clave, estado in eventos if estado == "confirmado"})

normal, oferta = ventas(60), ventas(240)
print(f"Pedidos únicos en una hora: {normal} → {oferta} (×{oferta / normal:g})")

# Hipótesis independiente para lecturas del catálogo, no para cobros.
# Sustituye por tus mediciones bajo la misma meta de latencia y errores.
demanda, capacidad = 36, 15  # consultas por segundo, total y por copia
minimo = ceil(demanda / capacidad)
objetivo = minimo + 1
print(f"Catálogo: {demanda}/s. Mínimo {minimo} copias, con una de reserva {objetivo}.")
for reparto in ([2, 2], [2, 1, 1]):
    # Dos plazas por máquina y un fallo en la que aloja más copias.
    disponibles = sum(reparto) - max(reparto)
    plazas = 2 * (len(reparto) - 1)
    recuperables = min(objetivo, plazas)
    print(f"{reparto} al perder el servidor más ocupado: {disponibles * capacidad}/s.")
    print(f"Tras reponer en los supervivientes: hasta {recuperables * capacidad}/s.")
    print("¿Se recupera la demanda?", "Sí" if recuperables >= minimo else "No")
# Ejemplo de tiempos desde la alarma. No son garantías de ningún producto.
for accion, segundos in [("Intervención manual", 480), ("Reposición simulada", 95)]:
    print(f"{accion}: {segundos} s. ¿Dentro de 120 s?", "Sí" if segundos <= 120 else "No")
