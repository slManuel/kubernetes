# Episodio 5: Montaje de Entorno Local Kubernetes Paso a Paso (Windows, macOS y Linux)

Laboratorio práctico del curso **Kubernetes** ([slManuel/kubernetes](https://github.com/slManuel/kubernetes)) — **Módulo 1: Puerta de Entrada a Kubernetes (Sin Jerga)**.

## Objetivos

- Comprender las 4 capas de un entorno local de Kubernetes sin depender de servidores en la nube ni tarjetas de crédito.
- Validar los requisitos mínimos de hardware y virtualización antes de instalar.
- Instalar desde cero **Docker Desktop**, **kubectl** y un gestor de clúster local (**Minikube** o **Kind**) en **Windows**, **macOS** o **Linux**.
- Levantar tu primer clúster local y comprobar que el plano de control responde con `kubectl cluster-info`.

---

## Mapa general del entorno local

El laboratorio se apoya en cuatro capas conectadas de abajo hacia arriba:

1. **Hardware y Sistema Operativo** (Windows, macOS o Linux).
2. **Docker Desktop** (motor de contenedores: usa WSL 2 en Windows, una VM ligera optimizada en macOS y comunicación directa con el kernel en Linux).
3. **Gestor de clúster local**: **Minikube** o **Kind** (Kubernetes in Docker).
4. **kubectl**: el control remoto oficial para comunicarte con tu clúster y validarlo con `kubectl cluster-info`.

---

## Requisitos mínimos (cimientos del laboratorio)

Antes de instalar nada, verifica que tu máquina cumple los requisitos mínimos oficiales de Minikube:

- **CPU:** Al menos **2 núcleos** disponibles.
- **Memoria RAM libre:** Al menos **2 GB**.
- **Espacio libre en disco:** Al menos **20 GB**.
- **Virtualización:** Activada en BIOS/UEFI.

Este repositorio incluye scripts opcionales para comprobar estos requisitos automáticamente:

- **Windows (PowerShell):**
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\scripts\verify-prereqs.ps1
  ```
- **Linux / macOS / WSL 2 (Bash):**
  ```bash
  chmod +x ./scripts/verify-prereqs.sh
  ./scripts/verify-prereqs.sh
  ```

---

## Nota sobre la licencia de Docker Desktop

Según la documentación oficial de Docker, **Docker Desktop es gratuito** para:
- Uso personal y aprendizaje.
- Uso educativo.
- Proyectos de código abierto.
- Pequeñas empresas con menos de 250 empleados y menos de 10 millones de dólares de ingresos anuales.

Organizaciones grandes con fines comerciales requieren una suscripción pagada (Pro, Team o Business).

---

## Paso 1: Instalar Docker Desktop

### Windows

1. Abre **PowerShell como Administrador** y asegúrate de tener WSL 2 listo:
   ```powershell
   wsl --install
   ```
2. Instala Docker Desktop con `winget` (o descárgalo desde la web oficial de Docker):
   ```powershell
   winget install Docker.DockerDesktop
   ```
3. Durante el asistente, deja marcada la opción de usar el backend de **WSL 2** y reinicia tu equipo si te lo pide.
4. Abre **Docker Desktop** y espera a que el ícono de la ballena quede estable (sin parpadear).

### macOS

Con Homebrew:
```bash
brew install --cask docker
```
*(O descarga el instalador `.dmg` para Apple Silicon / Intel desde la web oficial de Docker).* Abre **Docker Desktop** desde Aplicaciones y espera a que el motor quede en ejecución.

### Linux

Sigue la guía oficial para tu distribución (Ubuntu/Debian/Fedora/Arch) desde Docker Docs o asegúrate de tener el motor de Docker instalado y activo:
```bash
docker --version
docker info
```

---

## Paso 2: Instalar kubectl

### Windows (PowerShell)
```powershell
winget install Kubernetes.kubectl
```

### macOS (Homebrew)
```bash
brew install kubectl
```

### Linux (x86_64)
```bash
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
rm kubectl
```

Verifica la instalación del cliente:
```bash
kubectl version --client
```

---

## Paso 3: Instalar e iniciar tu clúster local (elige Minikube o Kind)

### Opción A: Minikube

- **Windows:**
  ```powershell
  winget install Kubernetes.minikube
  ```
- **macOS:**
  ```bash
  brew install minikube
  ```
- **Linux (x86_64):**
  ```bash
  curl -LO https://github.com/kubernetes/minikube/releases/latest/download/minikube-linux-amd64
  sudo install minikube-linux-amd64 /usr/local/bin/minikube && rm minikube-linux-amd64
  ```

Inicia el clúster usando Docker como driver:
```bash
minikube start --driver=docker
```

### Opción B: Kind (Kubernetes in Docker)

- **Windows:**
  ```powershell
  winget install Kubernetes.kind
  ```
- **macOS:**
  ```bash
  brew install kind
  ```
- **Linux (x86_64):**
  ```bash
  curl -Lo ./kind https://kind.sigs.k8s.io/dl/latest/kind-linux-amd64
  chmod +x ./kind
  sudo mv ./kind /usr/local/bin/kind
  ```

Inicia el clúster usando el archivo de configuración incluido en este episodio:
```bash
kind create cluster --config kind/cluster-config.yaml
```

---

## Paso 4: Verificación final

Ejecuta el comando oficial de verificación:

```bash
kubectl cluster-info
```

### Salida esperada

Con **Minikube** o **Kind** funcionando correctamente, verás una respuesta similar a:

```text
Kubernetes control plane is running at https://127.0.0.1:xxxxx
CoreDNS is running at https://127.0.0.1:xxxxx/api/v1/namespaces/kube-system/services/kube-dns:dns/proxy

To further debug and diagnose cluster problems, use 'kubectl cluster-info dump'.
```

También puedes comprobar que tu nodo principal está en estado `Ready`:

```bash
kubectl get nodes
```

---

## Limpieza cuando termines de practicar

- **Si usaste Minikube:**
  ```bash
  minikube stop
  # O para eliminar el clúster por completo:
  minikube delete
  ```
- **Si usaste Kind:**
  ```bash
  kind delete cluster --name manolito-local
  ```
