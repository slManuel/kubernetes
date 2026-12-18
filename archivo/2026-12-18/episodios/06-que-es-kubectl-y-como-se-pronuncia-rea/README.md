# Episodio 06: ¿Qué es kubectl y cómo se pronuncia realmente?

¡Bienvenido al Episodio 06! En esta lección aprenderás qué es `kubectl`, la herramienta esencial de línea de comandos para interactuar con la API de Kubernetes, cómo se pronuncia en entornos profesionales y cómo resolver los errores de conexión más habituales.

---

## 🎯 Objetivos de la Práctica

1. Comprender el rol de `kubectl` como el "mando a distancia" del clúster.
2. Conocer las pronunciaciones aceptadas (`kube-control`, `kube-cuddle`, `kube-c-t-l`).
3. Ejecutar comandos de verificación de la API (`kubectl version --client`, `kubectl cluster-info`).
4. Diagnosticar y resolver el error clásico: `The connection to the server localhost:8080 was refused`.

---

## 📋 Requisitos Previos

- Tener `kubectl` instalado en tu sistema.
- Tener `minikube` u otro clúster de Kubernetes local instalado (revisa el Episodio 05).

---

## 🔊 ¿Cómo se pronuncia `kubectl`?

La documentación oficial de Kubernetes y la comunidad aceptan principalmente dos variantes:

- **kube-control** (`/kuːb-kənˈtroʊl/`): La forma preferida por muchos fundadores y mantenedores core.
- **kube-cuddle** (`/kuːb-kʌd.əl/`): Muy popular en la comunidad angloparlante (literalmente "abrazar a kube").
- **kube-c-t-l**: Deletrear las letras de forma literal.

> **Nota:** Ninguna pronunciación suspenderá tu examen CKA/CKAD. Lo realmente importante es saber cómo interactúa con el API Server.

---

## 🚀 Paso a Paso

### Paso 1: Verificar la versión del cliente `kubectl`

Ejecuta el siguiente comando para comprobar que `kubectl` está instalado y disponible en tu `PATH`:

```bash
kubectl version --client
```

*Salida esperada (ejemplo):*
```text
Client Version: v1.30.0
Kustomize Version: v5.0.4...
```

---

### Paso 2: Consultar la información del clúster

Asegúrate de que tu clúster de Minikube esté encendido (`minikube start`) y ejecuta:

```bash
kubectl cluster-info
```

*Salida esperada cuando el clúster está activo:*
```text
Kubernetes control plane is running at https://192.168.49.2:8443
CoreDNS is running at https://192.168.49.2:8443/api/v1/namespaces/kube-system/services/kube-dns:dns/proxy

To further debug and diagnose cluster problems, use 'kubectl cluster-info dump'.
```

---

### Paso 3: Entender y simular el error `localhost:8080`

Un error sumamente común en principiantes es:

```text
The connection to the server localhost:8080 was refused - did you specify the right host or port?
```

#### ¿Por qué ocurre esto?
Si `kubectl` no encuentra un archivo de configuración válido en `~/.kube/config` o el clúster está detenido, por defecto intenta conectar a `http://localhost:8080`. Como no hay ningún API Server en ese puerto local, la conexión es rechazada.

#### ¿Cómo solucionarlo?
1. Verifica si el clúster local está encendido:
   ```bash
   minikube status
   ```
2. Si está detenido, inícialo:
   ```bash
   minikube start
   ```
3. Asegúrate de que el contexto activo apunte a Minikube:
   ```bash
   kubectl config current-context
   ```
   *(Debe responder `minikube`)*.

---

## 🧪 Scripts de Verificación Incluidos

Este directorio incluye dos scripts auxiliares para verificar tu entorno:

1. `scripts/verify-connection.sh`: Comprueba el estado de `kubectl` y la conexión al clúster.
2. `scripts/simulated-troubleshooting.sh`: Muestra la diferencia entre una configuración nula/fallida y una funcional.

Para ejecutarlos:

```bash
chmod +x scripts/*.sh
./scripts/verify-connection.sh
./scripts/simulated-troubleshooting.sh
```
