import os
import sys
from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/")
def index():
    hostname = os.uname().nodename
    return jsonify({
        "mensaje": "¡Aplicación activa y saludable!",
        "pod_hostname": hostname,
        "estado": "OK"
    })

@app.route("/healthz")
def healthz():
    # Endpoint de verificación de salud para Kubernetes (LivenessProbe)
    return "OK", 200

@app.route("/crash")
def crash():
    print("🔥 [ALERTA 3 AM] ¡Simulando fallo crítico del sistema! CERRANDO PROCESO...", flush=True)
    # Forzar salida del proceso inmediatamente (simula un error fatal)
    os._exit(1)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
