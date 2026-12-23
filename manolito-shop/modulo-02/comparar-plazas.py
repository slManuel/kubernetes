"""Ejecutar en una copia local con datos de ensayo. Requiere k6 en PATH y psutil."""
import json, os, shutil, statistics, subprocess, sys, tempfile, time, urllib.request
from pathlib import Path
import psutil

def ensayo(plazas, carpeta, solo_comprobar=False):
    env = {k:v for k,v in os.environ.items() if not k.startswith("K6_")}
    env.update(PLAZAS=str(plazas), DEMORA_MS="100", BASE="ensayo.db",
               VERSION="v1", ESCUCHA="127.0.0.1", NO_PROXY="127.0.0.1",
               no_proxy="127.0.0.1", K6_NO_USAGE_REPORT="true")
    registro = carpeta / ("restauracion.txt" if solo_comprobar else f"servidor-{plazas}.txt")
    with registro.open("w") as log:
        tienda = subprocess.Popen([sys.executable, "tienda.py"], cwd=carpeta, env=env, stderr=log)
        try:
            proceso = psutil.Process(tienda.pid)
            for _ in range(100):
                if tienda.poll() is not None:
                    raise RuntimeError("No arrancó la tienda. Revisa el puerto 8000 y el registro.")
                if any(s.status=="LISTEN" and s.laddr.port==8000 for s in proceso.net_connections(kind="tcp")): break
                time.sleep(.1)
            else: raise RuntimeError("No se confirmó el servidor propio.")
            cliente=urllib.request.build_opener(urllib.request.ProxyHandler({}))
            with cliente.open("http://127.0.0.1:8000/catalogo",timeout=5) as r:
                if json.load(r)["sku"]!="AUD-01": raise RuntimeError("Revisa el catálogo.")
            print(plazas,"plazas · AUD-01 confirmado")
            if solo_comprobar: return
            cmd=["k6","run","-e","CASO=promocion","carga.js"]
            salida=carpeta/f"resumen-{plazas}.txt"
            muestras=[]
            with salida.open("w") as resumen:
                carga=subprocess.Popen(cmd,env=env,cwd=carpeta,stdout=resumen,stderr=subprocess.STDOUT)
                proceso.cpu_percent()
                while carga.poll() is None:
                    cpu=proceso.cpu_percent(interval=.2)
                    if carga.poll() is None and 1<registro.read_text().count("GET /catalogo")<51:
                        muestras.append((cpu, round(proceso.memory_info().rss/1048576,2)))
            print("CPU del proceso (%) y memoria residente (MiB)",muestras)
            if muestras: print("Medianas",*[statistics.median(x) for x in zip(*muestras)])
            print("Salida de k6",carga.returncode,"· verifica umbrales y recuentos en",salida.name)
            with (carpeta/f"diagnostico-{plazas}.txt").open("w") as detalle:
                subprocess.run(cmd[:2]+["--http-debug=full"]+cmd[2:],env=env,cwd=carpeta,stdout=detalle,stderr=subprocess.STDOUT)
        finally:
            if tienda.poll() is None: tienda.terminate()
            tienda.wait()

if __name__=="__main__":
    carpeta=Path(tempfile.mkdtemp(prefix="prueba-plazas-",dir=".")).resolve()
    print("Resultados en",carpeta)
    for f in ("tienda.py","carga.js"): shutil.copyfile(f,carpeta/f)
    for plazas in (2,4): ensayo(plazas,carpeta)
    ensayo(2,carpeta,True)
    print("Entorno de dos plazas verificado. Procesos de ensayo cerrados.")
