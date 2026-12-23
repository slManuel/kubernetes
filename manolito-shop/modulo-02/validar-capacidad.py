"""Laboratorio local de consulta del catálogo: cuatro copias frente a tres."""
from pathlib import Path
from subprocess import run
import os,sys,tempfile,json,urllib.request

if __name__=="__main__":
    origen=Path.cwd()
    salida=Path(tempfile.mkdtemp(prefix="capacidad-",dir=origen))
    print("Resultados en",salida,flush=True)
    os.environ.update(BASE=str(salida/"ensayo.db"),PLAZAS="2",DEMORA_MS="100",VERSION="v1")
    import subprocess
    procesos=[]
    try:
        for i in range(4):
            cmd="from tienda import Servidor,Tienda;Servidor(('127.0.0.1',"+str(18101+i)+"),Tienda).serve_forever()"
            env=dict(os.environ,BASE=str(salida/f"copia-{i+1}.db"))
            procesos.append(subprocess.Popen([sys.executable,"-c",cmd],env=env,stderr=(salida/f"copia-{i+1}.txt").open('w')))
        import time
        for i,p in enumerate(procesos):
            for _ in range(100):
                if p.poll() is not None: raise RuntimeError('No se pudo abrir una copia. Comprueba los puertos.')
                if 'GET /catalogo' in (salida/f"copia-{i+1}.txt").read_text(): break
                try:
                    with urllib.request.build_opener(urllib.request.ProxyHandler({})).open(f"http://127.0.0.1:{18101+i}/catalogo",timeout=2) as r:
                        assert json.load(r)["sku"]=="AUD-01"
                except OSError: pass
                time.sleep(.1)
            else: raise RuntimeError("No se verificó la copia de ensayo.")
        for n in (4,3):
            if n==3:
                procesos[3].terminate()
                procesos[3].wait()
            env={k:v for k,v in os.environ.items() if not k.startswith("K6_")}
            env.update(K6_NO_USAGE_REPORT="true",NO_PROXY="127.0.0.1",no_proxy="127.0.0.1")
            with (salida/f"resultado-{n}.txt").open("w") as out:
                r=run(["k6","run","--quiet","-e",f"COPIAS={n}","demanda-constante.js"],env=env,stdout=out,stderr=subprocess.STDOUT)
            print(n,"copias, código de k6",r.returncode,flush=True)
            if r.returncode not in (0,99): raise RuntimeError("Consulta resultado-"+str(n)+".txt")
    finally:
        for p in procesos:
            if p.poll() is None: p.terminate()
            p.wait()
