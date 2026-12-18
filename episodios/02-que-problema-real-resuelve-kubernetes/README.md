# Episodio 2: ¿Qué problema real resuelve Kubernetes? (El dolor antes de la orquestación)

**Módulo 1 · Puerta de Entrada a Kubernetes (Sin Jerga)**

Este laboratorio acompaña al Episodio 2 del curso de Kubernetes de **ManolitoAprende**. Aquí pasarás de los tres dolores clásicos de producción a experimentar en tu máquina los cuatro pilares de la orquestación automática.

## Objetivos

1. **Contenedores portables (adiós al "en mi máquina funciona")**: Empaquetar una aplicación con su runtime y dependencias en una imagen Docker reproducible.
2. **Auto-recuperación y balanceo de carga (adiós a las caídas a las 3:00 AM)**: Verificar cómo Kubernetes detecta fallos con *probes*, reinicia o reemplaza contenedores caídos y reparte el tráfico entre instancias sanas.
3. **Escalado y control de costos**: Definir límites de CPU y memoria (`requests` y `limits`) y ajustar réplicas bajo demanda.
4. **Motor declarativo**: Declarar el estado deseado en manifiestos YAML y comprobar cómo Kubernetes concilia la realidad contra ese estado.

## Requisitos previos

- [Docker](https://docs.docker.com/get-docker/) instalado y en ejecución.
- [kubectl](https://kubernetes.io/docs/tasks/tools/) instalado.
- Un clúster local de Kubernetes activo (Docker Desktop con Kubernetes habilitado, `minikube` o `kind`).
- `curl` para probar los endpoints desde la terminal.

## Estructura del laboratorio

- `app/server.js`: Servidor HTTP ligero en Node.js con endpoints `/`, `/health` y `/crash`.
- `Dockerfile`: Empaquetado portable de la aplicación.
- `k8s/deployment.yaml`: Estado deseado declarativo (3 réplicas, límites de recursos y *health checks*).
- `k8s/service.yaml`: Balanceo de carga interno hacia los Pods sanos.

---

## Paso 1: Contenedor vs. caída sin orquestación

Sitúate dentro de la carpeta del episodio:

```bash
cd episodios/02-que-problema-real-resuelve-kubernetes
```

Construye la imagen del contenedor:

```bash
docker build -t manolito-ep02-app:1.0 .
```

Ejecuta un contenedor individual con Docker:

```bash
docker run -d --name prueba-sola -p 8080:8080 manolito-ep02-app:1.0
```

Verifica que responde igual que un paquete sellado:

```bash
curl http://localhost:8080/
```

Salida esperada:

```json
{"app":"ManolitoAprende - Ep. 2","message":"¡Aplicación respondiendo correctamente!","host":"...","nodeVersion":"v20...","uptimeSeconds":...}
```

Ahora simula una caída crítica a las 3:00 AM:

```bash
curl http://localhost:8080/crash
```

Espera un segundo y vuelve a consultar `curl http://localhost:8080/` o revisa `docker ps -a --filter name=prueba-sola`. Verás que el contenedor quedó en estado `Exited (1)` y nadie lo levantó por ti. Limpia este contenedor antes de pasar a Kubernetes:

```bash
docker rm -f prueba-sola
```

---

## Paso 2: Cargar la imagen en tu clúster local (solo si usas `kind` o `minikube`)

Si usas **Docker Desktop**, el clúster ya ve la imagen local `manolito-ep02-app:1.0`. Si usas `kind` o `minikube`, cárgala explícitamente:

- Con **kind**:
  ```bash
  kind load docker-image manolito-ep02-app:1.0
  ```
- Con **minikube**:
  ```bash
  minikube image load manolito-ep02-app:1.0
  ```

---

## Paso 3: Aplicar el motor declarativo en Kubernetes

Despliega el `Deployment` y el `Service` declarados en `k8s/`:

```bash
kubectl apply -f k8s/deployment.yaml -f k8s/service.yaml
```

Comprueba que el estado real coincide con las 3 réplicas deseadas:

```bash
kubectl get deployments,pods,svc -l app=demo-app
```

Deberías ver `READY 3/3` en el `Deployment` `demo-app` y 3 Pods en estado `Running`.

---

## Paso 4: Balanceo de carga y auto-recuperación (sin despertarte a las 3 AM)

En una terminal, reenvía tráfico local hacia el `Service` (que balancea entre los Pods sanos):

```bash
kubectl port-forward svc/demo-app-service 8080:80
```

En otra terminal, haz varias peticiones seguidas y observa cómo cambia el campo `host` (cada Pod responde con su propio nombre):

```bash
for i in 1 2 3 4 5; do curl -s http://localhost:8080/; echo; done
```

Ahora vuelve a provocar el fallo de madrugada en una instancia:

```bash
curl http://localhost:8080/crash
```

Observa el estado de los Pods:

```bash
kubectl get pods -l app=demo-app
```

Verás que el Pod afectado incrementa su contador de `RESTARTS` y se recupera automáticamente, mientras el `Service` sigue atendiendo peticiones sin caída total gracias a las otras réplicas y al `readinessProbe`.

También puedes eliminar un Pod por completo para comprobar cómo el motor declarativo crea uno nuevo de inmediato para mantener `replicas: 3`:

```bash
kubectl delete pod -l app=demo-app --wait=false
kubectl get pods -l app=demo-app -w
```

Presiona `Ctrl+C` para salir del modo `-w` cuando vuelvas a ver 3 Pods `Running`.

---

## Paso 5: Escalado eficiente

Escala a 5 réplicas para absorber un pico de tráfico y luego vuelve a 3 para no inflar costos:

```bash
kubectl scale deployment demo-app --replicas=5
kubectl get pods -l app=demo-app
kubectl scale deployment demo-app --replicas=3
```

---

## Limpieza

Elimina los recursos del clúster al finalizar el laboratorio:

```bash
kubectl delete -f k8s/deployment.yaml -f k8s/service.yaml
```
