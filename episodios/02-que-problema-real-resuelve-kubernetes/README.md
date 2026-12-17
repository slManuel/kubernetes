# Episodio 02 · ¿Qué problema real resuelve Kubernetes? El dolor antes de la solución

> Módulo 1: Puerta de Entrada — De Cero a Tu Primer Clúster sin Miedo
> Curso: **Kubernetes** · Repo: https://github.com/slManuel/kubernetes

---

## 🎯 Objetivos del episodio

Al terminar este laboratorio vas a poder:

1. **Sentir en tus propias manos** el dolor de administrar contenedores Docker de forma manual.
2. Comprobar que un contenedor Docker aislado, **sin políticas de reinicio**, se queda caído indefinidamente si nadie lo levanta (la famosa "caída a medianoche").
3. Ver por qué el **escalado manual** con Docker puro obliga a asignar puertos de host a mano y a montar balanceadores artesanales.
4. Diferenciar formalmente **Docker (empaqueta y ejecuta un contenedor)** de **Kubernetes (orquesta el conjunto a gran escala)**.
5. Contrastar el fallo manual con el **auto-reparado declarativo** de Kubernetes (`replicas: 3`).

---

## 🧰 Requisitos

| Herramienta | Versión mínima | Verificación |
|---|---|---|
| Docker Engine / Docker Desktop | 20.10+ | `docker version` |
| curl | cualquiera | `curl --version` |
| (Opcional, Escena 13) kubectl + un clúster local (kind/minikube/Docker Desktop) | 1.27+ | `kubectl get nodes` |

> El puerto **8080** del host debe estar libre. Compruébalo con `curl -I http://localhost:8080` (debe fallar).

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/02-que-problema-real-resuelve-kubernetes
chmod +x scripts/*.sh
```

---

## 🧪 Parte 1 · Demostración de fallo manual (Escenas 4 y 5)

### Paso 1.1 — Desplegar un Nginx **sin política de reinicio**

```bash
docker run -d -p 8080:80 --name web-legacy nginx
```

Verifica que está vivo:

```bash
docker ps --filter name=web-legacy
curl -I http://localhost:8080
```

**Salida esperada:**

```
CONTAINER ID   IMAGE   COMMAND                  STATUS         PORTS                  NAMES
6f2a1c9d3b84   nginx   "/docker-entrypoint.…"   Up 3 seconds   0.0.0.0:8080->80/tcp   web-legacy

HTTP/1.1 200 OK
Server: nginx/1.27.x
```

### Paso 1.2 — Simular el colapso fatal (las 02:00 AM)

```bash
docker kill web-legacy
```

### Paso 1.3 — Comprobar el desastre

```bash
docker ps --filter name=web-legacy        # vacío: ya no hay proceso activo
docker ps -a --filter name=web-legacy     # Exited (137)
curl -I --max-time 3 http://localhost:8080
```

**Salida esperada:**

```
CONTAINER ID   IMAGE   COMMAND   CREATED   STATUS   PORTS   NAMES
(ninguna fila)

...  STATUS                       ...
...  Exited (137) 4 seconds ago   ...

curl: (7) Failed to connect to localhost port 8080: Connection refused
```

> 💥 **Conclusión:** nadie reinició nada. El puerto 8080 dejó de responder **por completo** y así seguirá hasta que un humano se conecte. Esto es el capitán bajando al almacén a amarrar cajas a mano (Escena 7).

Puedes ejecutar toda la Parte 1 automatizada:

```bash
./scripts/01-demo-fallo-manual.sh
```

---

## 🩹 Parte 2 · El parche artesanal: `--restart=always`

Docker ofrece un parche parcial, pero **solo** vigila el proceso dentro de **ese host**:

```bash
docker rm -f web-legacy 2>/dev/null
docker run -d -p 8080:80 --restart=always --name web-legacy nginx
docker kill web-legacy
sleep 3
docker ps --filter name=web-legacy
```

**Salida esperada:** el contenedor vuelve a estar `Up ... seconds`.

### ¿Por qué esto NO es Kubernetes?

| Problema | `--restart=always` | Kubernetes |
|---|---|---|
| Reinicia el proceso caído | ✅ | ✅ (`restartPolicy`, kubelet) |
| Sobrevive a la caída **del nodo físico** | ❌ | ✅ (rescheduling en nodos sanos) |
| Mantiene N réplicas declaradas | ❌ | ✅ (`replicas: 3`) |
| Balanceo y descubrimiento automático | ❌ (manual) | ✅ (Service) |
| Escalado sin tocar puertos de host | ❌ | ✅ |
| Chequeos de salud de la app (no solo del proceso) | ❌ | ✅ (readiness/liveness) |

---

## 📈 Parte 3 · El problema del escalado manual (Escena 6)

Para absorber más tráfico con Docker puro hay que **clonar a mano** y **asignar un puerto de host por instancia**:

```bash
docker run -d -p 8081:80 --name web-legacy-2 nginx
docker run -d -p 8082:80 --name web-legacy-3 nginx
docker ps --filter name=web-legacy
```

Y después… montar el balanceador **a mano** (upstream con las tres IP/puertos). Si una instancia muere, el balanceador no se entera solo.

Automatizado:

```bash
./scripts/02-escalado-manual.sh
```

> 😵 Imagina esto con 40 servicios y 12 nodos. Eso es el capitán barriendo cubiertas.

---

## 🗼 Parte 4 · La torre de control automatizada (Escenas 8 y 13)

> "No mueves las cajas a mano; le dices a la torre: **quiero exactamente tres copias de api-pagos vivas en todo momento**."

Si ya tienes un clúster (lo montamos en el Episodio 3, aquí es solo el *teaser*):

```bash
kubectl apply -f k8s/api-pagos-deployment.yaml
kubectl get pods -l app=api-pagos -w
```

Mata un Pod a mano y observa la magia declarativa:

```bash
kubectl delete pod -l app=api-pagos --field-selector status.phase=Running --wait=false | head -n 1
kubectl get pods -l app=api-pagos
```

**Salida esperada:** el ReplicaSet crea un Pod nuevo en segundos; **siempre vuelven a ser 3**. Nadie se levantó a las 02:00.

Limpieza:

```bash
kubectl delete -f k8s/api-pagos-deployment.yaml
```

---

## 📚 Definición formal (Escena 9 · lenguaje CKA)

> **Kubernetes** es una plataforma portable y extensible de código abierto para la **orquestación declarativa** de cargas de trabajo contenedorizadas y la **automatización de su ciclo de vida**.

Palabras clave que debes memorizar para el examen: *portable*, *extensible*, *declarativa*, *ciclo de vida*.

---

## ⚠️ Error típico de principiante (Escena 11)

**"Kubernetes reemplaza a Docker"** → **FALSO**. No compiten:

- **Docker** → empaqueta (imagen) y ejecuta **un** contenedor.
- **Kubernetes** → gestiona **el conjunto** de contenedores a gran escala, a través de **múltiples servidores**.

Docker te da **la caja estandarizada**; Kubernetes te da **la infraestructura inteligente** que la mantiene viva, la escala según la demanda y la conecta con el mundo exterior.

---

## 🧹 Limpieza final

```bash
./scripts/03-limpieza.sh
```

O manualmente:

```bash
docker rm -f web-legacy web-legacy-2 web-legacy-3 2>/dev/null
docker ps -a --filter name=web-legacy
```

---

## ✅ Checklist de verificación

- [ ] `docker run -d -p 8080:80 --name web-legacy nginx` devolvió `HTTP/1.1 200 OK` en el puerto 8080.
- [ ] Tras `docker kill web-legacy`, `docker ps` **no** muestra el contenedor y `curl` da *Connection refused*.
- [ ] `docker ps -a` muestra `Exited (137)` (señal SIGKILL).
- [ ] Levantaste 3 instancias en 8080/8081/8082 asignando puertos **a mano**.
- [ ] (Opcional) Borraste un Pod y Kubernetes lo recreó manteniendo 3 réplicas.
- [ ] Puedes explicar en una frase la diferencia entre Docker y Kubernetes.

---

## ➡️ Siguiente episodio

**Ep 03:** montamos tu primer clúster local sin miedo para dejar de barrer cubiertas y subirte a la torre de control.
