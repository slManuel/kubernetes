"""Tienda local de práctica. Solo admite compras ficticias."""
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import json, os, sqlite3, time
from threading import BoundedSemaphore

DB = os.getenv("BASE", "ensayo.db")
VERSION = os.getenv("VERSION", "v1")
PLAZAS = BoundedSemaphore(int(os.getenv("PLAZAS", "2")))
DEMORA = int(os.getenv("DEMORA_MS", "100")) / 1000

with sqlite3.connect(DB) as db:
    db.executescript("""
    CREATE TABLE IF NOT EXISTS catalogo (sku TEXT PRIMARY KEY, nombre TEXT);
    INSERT OR IGNORE INTO catalogo VALUES ('AUD-01','Audífonos');
    CREATE TABLE IF NOT EXISTS pedidos (id INTEGER PRIMARY KEY, sku TEXT);
    """)

class Tienda(BaseHTTPRequestHandler):
    def enviar(self, datos, tipo="application/json", estado=200):
        body = (datos if isinstance(datos, str) else json.dumps(datos, ensure_ascii=False)).encode()
        self.send_response(estado)
        self.send_header("Content-Type", tipo + "; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self):
        if self.path == "/":
            return self.enviar("""<!doctype html><html lang="es"><meta charset="utf-8">
            <title>Manolito Shop</title><style>body{background:#10263b;color:white;font:22px system-ui;max-width:640px;margin:10vh auto;padding:24px}button{background:#ffad52;padding:15px;font:inherit;border-radius:10px}strong{color:#5ce6ff}</style>
            <h1>Manolito Shop</h1><p>Laboratorio · sin cobros reales</p><strong id="producto">Cargando…</strong>
            <p><button disabled id="boton">Comprar un par</button></p><output id="resultado"></output>
            <script>
            const boton=document.querySelector('#boton'), resultado=document.querySelector('#resultado');
            fetch('/catalogo').then(r=>r.json()).then(p=>{document.querySelector('#producto').textContent=p.sku+' · '+p.nombre;boton.disabled=false});
            boton.onclick=async()=>{boton.disabled=true;try{const r=await fetch('/pedidos',{method:'POST'});if(!r.ok)throw Error();resultado.textContent='Pedido de ensayo '+(await r.json()).pedido}
            catch{resultado.textContent='No se pudo verificar el pedido'}finally{boton.disabled=false}};
            </script></html>""","text/html")
        if self.path == "/salud":
            return self.enviar(dict(version=VERSION, estado="ok"))
        if self.path != "/catalogo":
            return self.send_error(404)
        inicio = time.monotonic()
        with PLAZAS:
            espera = round((time.monotonic()-inicio)*1000, 1)
            time.sleep(DEMORA)  # coste controlado para observar la cola
            with sqlite3.connect(DB) as db:
                sku, nombre = db.execute("SELECT sku,nombre FROM catalogo WHERE sku='AUD-01'").fetchone()
            self.enviar(dict(sku=sku,nombre=nombre,version=VERSION,espera_ms=espera))

    def do_POST(self):
        if self.path != "/pedidos":
            return self.send_error(404)
        with sqlite3.connect(DB) as db:
            pedido=db.execute("INSERT INTO pedidos(sku) VALUES ('AUD-01')").lastrowid
        self.enviar(dict(pedido=f"P{pedido}",sku="AUD-01"),estado=201)

class Servidor(ThreadingHTTPServer):
    request_queue_size=64

if __name__=="__main__":
    Servidor((os.getenv("ESCUCHA","127.0.0.1"),8000),Tienda).serve_forever()
