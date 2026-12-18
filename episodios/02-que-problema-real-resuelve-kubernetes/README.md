# Episodio 2: ¿Qué problema real resuelve Kubernetes?

Este laboratorio técnico práctico demuestra los 3 grandes dolores de la gestión de software sin orquestador y cómo Kubernetes los resuelve automáticamente:

1. **"En mi máquina funciona"** (Incompatibilidad de entornos) $\rightarrow$ *Solución:* Contenedores estandarizados.
2. **Caídas manuales a las 3 AM** (Falta de resiliencia) $\rightarrow$ *Solución:* Autorreparación (*Self-Healing*).
3. **Desperdicio de recursos y escalado manual** $\rightarrow$ *Solución:* Declaración de Estado Deseado y escalado dinámico.

---

## 🛠️ Requisitos Previos

- [Docker Desktop](https://www.docker.com/) o `minikube` / `kind` instalado.
- `kubectl` configurado y apuntando a tu clúster local.

---

## 🚀 Paso 1: Entender la App de Ejemplo

En la carpeta `app/` encontrarás `server.js`, una aplicación HTTP simple que expone tres endpoints:
- `GET /`: Muestra el ID del Pod y el tiempo encendido.
- `GET /healthz`: Comprobación de salud (*Liveness Probe*).
- `GET /crash`: **Simula un colapso del sistema a las 3 AM** forzando un `process.exit(1)`.

---

## 📦 Paso 2: Desplegar el Estado Deseado en Kubernetes

Aplica el manifiesto completo que incluye un `ConfigMap`, un `Deployment` con 3 réplicas y un `Service`:

```bash
kubectl apply -f k8s/deployment.yaml
```

Verifica que Kubernetes haya creado automáticamente las 3 instancias (réplicas):

```bash
kubectl get pods -l app=app-demo
```

*Resultado esperado:* Verás 3 Pods en estado `Running`.

---

## 🚨 Paso 3: Simular el Incidente de las 3 AM (Autorreparación / Self-Healing)

En la arquitectura tradicional, si la aplicación colapsaba a medianoche, requería intervención humana para reiniciar el servidor. Vamos a probar cómo lo resuelve Kubernetes sin ayuda de nadie.

1. Inicia la redirección de puertos hacia el servicio:
```bash
kubectl port-forward svc/app-demo-service 8080:80
```

2. En otra terminal, consulta el endpoint principal para ver cuál Pod responde:
```bash
curl http://localhost:8080/
```

3. Simula la caída catastrófica a las 3 AM enviando una petición al endpoint `/crash`:
```bash
curl http://localhost:8080/crash
```

4. Inspecciona los Pods inmediatamente:
```bash
kubectl get pods -l app=app-demo
```

*Resultado esperado:* Notarás que uno de los Pods muestra `RESTARTS: 1`. Kubernetes detectó la muerte del contenedor y levantó un repuesto en milisegundos sin intervención humana.

---

## 📈 Paso 4: Ajustar la Demanda (Escalado Automático/Declarativo)

Sin Kubernetes, añadir o quitar servidores requiere aprovisionar máquinas virtuales y configurar balanceadores a mano. Con el estado deseado, basta con ajustar el número de réplicas.

Aumenta las instancias a 5 ante un pico de tráfico:

```bash
kubectl scale deployment app-demo --replicas=5
kubectl get pods -l app=app-demo -w
```

Reduce las instancias a 2 durante la noche para ahorrar costos:

```bash
kubectl scale deployment app-demo --replicas=2
kubectl get pods -l app=app-demo
```

---

## 🧹 Limpieza

Para eliminar todos los recursos creados en este episodio:

```bash
kubectl delete -f k8s/deployment.yaml
```
