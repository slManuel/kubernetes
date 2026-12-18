# Episodio 2: ¿Qué problema real resuelve Kubernetes?

¡Bienvenido al laboratorio práctico del Episodio 2 de **ManolitoAprende**!

En este episodio exploramos los tres grandes dolores del software en producción antes de Kubernetes:
1. **"En mi máquina funciona"** (diferencias de entorno).
2. **La llamada de las 3 AM** (caídas del servicio que requieren intervención manual).
3. **Facturas cloud descontroladas** (falta de escalado y empaquetado eficiente).

En este laboratorio simularemos una caída del servicio ("la llamada de las 3 AM") primero en Docker tradicional y luego en Kubernetes para comprobar en directo la **autocuración (Self-Healing)** y la **orquestación declarativa**.

---

## 🛠️ Requisitos Previos

- Docker instalado ([Get Docker](https://docs.docker.com/get-docker/))
- Un clúster local de Kubernetes (Minikube, Kind o Docker Desktop con Kubernetes activado)
- `kubectl` configurado y funcionando

---

## 🚀 Paso 1: Construir la imagen Docker de prueba

Esta aplicación web incluye un endpoint especial `/crash` que simula un fallo crítico del proceso a medianoche.

Construye la imagen ejecutando en la raíz del episodio:

```bash
docker build -t demo-app:v1 .
```

*(Si estás usando Minikube, carga la imagen dentro de su entorno con: `minikube image load demo-app:v1`)*

---

## ❌ Paso 2: El Dolor - Despliegue Manual con Docker Solo

1. Ejecuta el contenedor manualmente:

```bash
docker run -d --name app-manual -p 8080:8080 demo-app:v1
```

2. Verifica que está funcionando:

```bash
curl http://localhost:8080/
```

3. **Simula la caída de las 3 AM:**

```bash
curl http://localhost:8080/crash
```

4. Intenta acceder de nuevo al servicio:

```bash
curl http://localhost:8080/
```

**Resultado:** La conexión fallará con `Connection refused`. El servidor cayó y nadie está ahí para levantarlo a las 3 AM. El negocio está detenido hasta que ejecutes `docker restart app-manual` a mano.

Limpia el contenedor manual:

```bash
docker rm -f app-manual
```

---

## ✅ Paso 3: La Solución - Orquestación y Autocuración con Kubernetes

Ahora desplegaremos la misma aplicación en Kubernetes declarando nuestro estado deseado: **2 réplicas siempre activas y con monitoreo de salud (LivenessProbe)**.

1. Aplica el manifiesto YAML de Kubernetes:

```bash
kubectl apply -f k8s/deployment.yaml
```

2. Verifica que los Pods estén ejecutándose:

```bash
kubectl get pods -l app=demo-app
```

3. Haz un redireccionamiento de puerto para probar la aplicación en tu navegador o terminal:

```bash
kubectl port-forward deployment/demo-app 8080:8080
```

4. Abre otra terminal y provoca la caída en uno de los pods:

```bash
curl http://localhost:8080/crash
```

5. Observa el estado de los Pods en Kubernetes inmediatamente:

```bash
kubectl get pods -l app=demo-app --watch
```

**Resultado:** Notarás que en la columna `RESTARTS` el contador incrementa a `1`. Kubernetes detectó la muerte del contenedor y lo **reinició de inmediato en milisegundos**, sin llamadas telefónicas ni intervención humana a las 3 AM.

---

## 🧹 Limpieza

Para eliminar los recursos del laboratorio:

```bash
kubectl delete -f k8s/deployment.yaml
```
