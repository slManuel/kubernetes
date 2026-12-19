# Kubernetes desde Cero #5 — Montaje del entorno local

**Módulo 1 · Puerta de Entrada a Kubernetes desde Cero**

En este laboratorio instalarás Docker Desktop, kubectl y una herramienta para crear tu primer clúster local de Kubernetes en Windows, macOS o Ubuntu.

## Objetivos

Al terminar podrás demostrar que:

- Docker Desktop puede ejecutar contenedores Linux.
- kubectl está instalado y reconoce tu configuración de acceso.
- Tu clúster local se llama `laboratorio`.
- El nodo de Kubernetes aparece en estado `Ready`.
- `kubectl cluster-info` devuelve la dirección HTTPS del plano de control sin errores de conexión.

## 1. Obtén el material del episodio

Abre el [repositorio del curso](https://github.com/slManuel/kubernetes) desde el enlace de la descripción del episodio.

Si tienes Git instalado, descarga el repositorio y entra en la carpeta del laboratorio:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/05-montaje-de-entorno-local-kubernetes-pa
```

Si ya tienes el repositorio, abre directamente el archivo `README.md` de esta carpeta. También puedes seguir las instrucciones desde GitHub sin instalar Git.

Este ejercicio se realiza mediante comandos de terminal. No necesitas aplicar manifiestos YAML ni crear una cuenta en un proveedor de nube.

## 2. Comprende el laboratorio

| Herramienta | Función |
|---|---|
| Docker Desktop | Proporciona el motor que ejecuta los contenedores. |
| Minikube | Crea y administra el clúster local utilizando el controlador Docker. |
| Kind | Alternativa que crea nodos de Kubernetes dentro de contenedores. |
| kubectl | Envía solicitudes a la API de Kubernetes. |
| kubeconfig | Guarda la configuración de conexión, los contextos y las referencias de autenticación. |

```text
Tu computadora
│
├── Docker Desktop
│   └── Motor Docker
│       └── Contenedor del nodo
│           └── Clúster laboratorio
│               └── API de Kubernetes
│
├── Minikube o Kind ──► Motor Docker
│          │
│          └──────────► kubeconfig
│
└── kubectl ──► kubeconfig ──► API de Kubernetes (HTTPS)
```

Imagina que Docker proporciona el terreno, Minikube o Kind construyen el edificio y kubectl es el teléfono que utilizas para comunicarte con la administración.

### Elige tu recorrido

1. Instala Docker Desktop siguiendo únicamente la sección de tu sistema operativo.
2. Comprueba que Docker funciona.
3. Instala kubectl si todavía no está disponible.
4. Elige **Minikube o Kind**. La ruta principal del episodio utiliza Minikube.
5. Completa la verificación común y la práctica final.

## 3. Requisitos previos

Comprueba que tu equipo dispone de:

- Procesador compatible con la virtualización necesaria.
- Memoria y almacenamiento disponibles para Docker Desktop y Kubernetes.
- Conexión a internet para descargar programas e imágenes.
- Permisos para instalar aplicaciones y configurar los componentes del sistema.
- Un sistema operativo compatible con Docker Desktop.

Consulta los requisitos vigentes y las condiciones de uso en las fuentes oficiales antes de instalar:

- [Docker Desktop para Windows](https://docs.docker.com/desktop/setup/install/windows-install/)
- [Docker Desktop para macOS](https://docs.docker.com/desktop/setup/install/mac-install/)
- [Docker Desktop para Linux](https://docs.docker.com/desktop/setup/install/linux/)
- [Requisitos de Minikube](https://minikube.sigs.k8s.io/docs/start/)
- [Guía oficial de Kind](https://kind.sigs.k8s.io/docs/user/quick-start/)

Las versiones y los requisitos de estas herramientas pueden cambiar. Los números de versión y puertos que aparecen como ejemplos en este documento son ilustrativos.

## 4. Instala Docker Desktop

Sigue únicamente la sección correspondiente a tu sistema operativo.

### 4.1. Windows — PowerShell y WSL 2

#### Paso 1. Comprueba la virtualización

1. Abre el Administrador de tareas.
2. Entra en **Rendimiento → CPU**.
3. Busca el indicador **Virtualización**.
4. Comprueba que aparece como habilitada.

Si está deshabilitada, consulta las instrucciones del fabricante para activarla desde la BIOS o UEFI.

#### Paso 2. Instala WSL 2

Abre PowerShell como administrador y ejecuta:

```powershell
wsl --install
```

Reinicia Windows si se solicita. Abre la distribución instalada y completa la creación del usuario Linux.

Después, ejecuta en PowerShell:

```powershell
wsl --update
wsl --list --verbose
```

Ejemplo de resultado esperado:

```text
  NAME      STATE     VERSION
* Ubuntu    Stopped   2
```

El estado `Stopped` puede ser normal. Comprueba especialmente la columna `VERSION`.

Si tu distribución aparece con la versión 1, conviértela utilizando su nombre exacto. Para una distribución llamada `Ubuntu`:

```powershell
wsl --set-version Ubuntu 2
wsl --list --verbose
```

Consulta la [documentación oficial de WSL](https://learn.microsoft.com/windows/wsl/install) si la instalación requiere pasos adicionales.

#### Paso 3. Instala Docker Desktop

1. Descarga el instalador desde [Docker Desktop para Windows](https://docs.docker.com/desktop/setup/install/windows-install/).
2. Ejecuta el instalador compatible con tu equipo.
3. Selecciona el motor basado en WSL 2 cuando corresponda.
4. Abre Docker Desktop y revisa sus condiciones de uso.
5. Comprueba que utiliza contenedores Linux.
6. Espera a que el motor termine de arrancar.

Continúa en la sección 5 desde una ventana nueva de PowerShell con tu usuario habitual.

### 4.2. macOS — Terminal y Homebrew

#### Paso 1. Identifica tu procesador

Abre Terminal y ejecuta:

```bash
uname -m
```

| Resultado en una sesión nativa | Procesador |
|---|---|
| `arm64` | Apple Silicon |
| `x86_64` | Intel |

Si utilizas Rosetta, confirma el procesador real desde **Menú Apple → Acerca de esta Mac**.

#### Paso 2. Instala Docker Desktop

1. Abre la [guía oficial para macOS](https://docs.docker.com/desktop/setup/install/mac-install/).
2. Descarga el archivo DMG correspondiente a tu procesador.
3. Abre el archivo y arrastra Docker a Aplicaciones.
4. Inicia Docker Desktop.
5. Completa los permisos solicitados y revisa sus condiciones de uso.
6. Espera a que el motor esté funcionando.

#### Paso 3. Comprueba Homebrew

```bash
brew --version
```

Si aparece `command not found`, visita [brew.sh](https://brew.sh/) y ejecuta el instalador oficial publicado allí.

Al finalizar, sigue las instrucciones de `Next steps` para incorporar Homebrew al `PATH`, incluyendo el comando `brew shellenv` que corresponda a tu instalación.

Abre una terminal nueva y verifica:

```bash
brew --version
```

El resultado debe identificar la versión instalada de Homebrew.

Continúa en la sección 5.

### 4.3. Linux — Ubuntu AMD64

Los comandos de esta sección están preparados para Ubuntu de 64 bits con arquitectura AMD64 y entorno de escritorio.

#### Paso 1. Comprueba la arquitectura y KVM

```bash
uname -m
ls -l /dev/kvm
groups
```

Resultados esperados:

- `uname -m` devuelve `x86_64`.
- Existe el dispositivo `/dev/kvm`.
- Tu usuario tiene permisos para utilizarlo.

Docker Desktop para Linux utiliza una máquina virtual y requiere KVM. Si el dispositivo no existe, revisa la virtualización de tu equipo y los [requisitos oficiales de Docker Desktop para Linux](https://docs.docker.com/desktop/setup/install/linux/).

Si tu arquitectura es diferente, consulta las opciones compatibles antes de descargar los binarios AMD64 de este laboratorio.

#### Paso 2. Configura los permisos de KVM

Si `/dev/kvm` pertenece al grupo `kvm` y tu usuario necesita pertenecer a ese grupo para acceder al dispositivo, ejecuta:

```bash
sudo usermod -aG kvm "$USER"
```

Cierra completamente tu sesión de usuario y vuelve a iniciarla.

Comprueba los permisos:

```bash
groups
test -r /dev/kvm && test -w /dev/kvm && echo OK
```

Resultado esperado:

```text
OK
```

Si no aparece `OK`, resuelve los permisos antes de continuar.

#### Paso 3. Prepara el repositorio APT de Docker

Consulta la sección de configuración del repositorio APT en la [guía oficial de Docker para Ubuntu](https://docs.docker.com/engine/install/ubuntu/).

Ejecuta:

```bash
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
ls -ld /etc/apt/keyrings
```

Descarga la clave de firma y permite que APT pueda leerla:

```bash
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
  -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
```

Si alguna descarga falla, detente y revisa el error antes de continuar.

#### Paso 4. Registra la fuente de paquetes

Si ya tienes configurado el repositorio oficial de Docker, revisa su configuración para evitar entradas duplicadas.

Para una instalación nueva, crea el archivo `docker.sources` con el formato de repositorio APT indicado por Docker. Contrasta este bloque con la guía oficial si tu distribución requiere ajustes.

```bash
sudo tee /etc/apt/sources.list.d/docker.sources > /dev/null <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF
```

Actualiza los índices y comprueba que APT reconoce el repositorio:

```bash
sudo apt update
apt-cache policy docker-ce-cli
```

Busca una versión candidata y una entrada procedente de `download.docker.com`.

Si aparece `NO_PUBKEY`, revisa la descarga de la clave, sus permisos y la ruta `Signed-By`.

En este ejercicio solo necesitas preparar el repositorio para instalar Docker Desktop. Puedes continuar directamente con el paquete DEB.

#### Paso 5. Instala Docker Desktop

Descarga el paquete DEB desde la [guía oficial de Docker Desktop para Ubuntu](https://docs.docker.com/desktop/setup/install/linux/ubuntu/).

Si guardaste el archivo en `~/Downloads`, ejecuta:

```bash
cd ~/Downloads
ls docker-desktop-amd64.deb
sudo apt install ./docker-desktop-amd64.deb
```

Si tu carpeta se llama `Descargas`, utiliza `cd ~/Descargas`. Ajusta también el nombre del archivo si tu navegador lo ha cambiado.

El prefijo `./` indica que estás instalando un paquete local.

Inicia Docker Desktop desde el menú de aplicaciones o ejecuta:

```bash
systemctl --user start docker-desktop
```

Abre la aplicación, completa la configuración inicial y revisa las condiciones de uso.

Comprueba el servicio:

```bash
systemctl --user is-active docker-desktop
```

Resultado esperado:

```text
active
```

Continúa en la sección 5.

## 5. Verifica Docker en cualquier sistema operativo

Abre una terminal nueva y utiliza tu usuario habitual.

### Paso 1. Comprueba el cliente y el motor

```bash
docker version
```

La salida debe incluir las dos secciones siguientes, acompañadas de sus versiones:

```text
Client:
  Version: ...

Server: Docker Desktop
  Engine:
    Version: ...
```

El formato exacto puede variar. `Client` identifica el programa que recibe los comandos y `Server` confirma que el motor responde.

Comprueba también el sistema operativo del motor:

```bash
docker info --format '{{.OSType}}'
```

Resultado esperado:

```text
linux
```

### Paso 2. Ejecuta un contenedor de prueba

```bash
docker run --rm hello-world
```

Busca este mensaje:

```text
Hello from Docker!
```

Docker descarga la imagen si todavía no está disponible, ejecuta el contenedor y lo elimina al terminar gracias a `--rm`. La imagen puede permanecer en la caché local.

### Paso 3. Revisa la integración de Kubernetes

Para este laboratorio deja desactivada la integración de Kubernetes incluida en Docker Desktop. Mantén el motor Docker funcionando.

Si ya utilizas otro clúster integrado, evita eliminarlo. Comprueba cuidadosamente el contexto antes de realizar las consultas de este ejercicio.

## 6. Instala kubectl

kubectl es el cliente que utilizaremos para consultar la API de Kubernetes.

### Paso 1. Comprueba si ya está instalado

```bash
kubectl version --client
```

Si aparece `Client Version`, puedes continuar en la sección 7 sin instalar otra copia.

Esta consulta funciona localmente y todavía no demuestra que exista un clúster disponible.

Para identificar el ejecutable utilizado por tu terminal:

**Windows — PowerShell**

```powershell
where.exe kubectl
```

**macOS o Ubuntu**

```bash
command -v kubectl
```

Si el comando no existe, sigue la instalación correspondiente a tu sistema operativo.

### 6.1. Windows

Comprueba que WinGet está disponible:

```powershell
winget --version
```

Instala kubectl:

```powershell
winget install --exact --id Kubernetes.kubectl
```

Si WinGet no está disponible, consulta la [guía oficial de Microsoft](https://learn.microsoft.com/windows/package-manager/winget/) o las [alternativas oficiales de instalación de kubectl para Windows](https://kubernetes.io/docs/tasks/tools/install-kubectl-windows/).

Abre una ventana nueva de PowerShell y ejecuta:

```powershell
kubectl version --client
```

### 6.2. macOS

```bash
brew install kubectl
kubectl version --client
```

Referencia: [Instalación oficial de kubectl para macOS](https://kubernetes.io/docs/tasks/tools/install-kubectl-macos/).

### 6.3. Ubuntu AMD64

Descarga la versión estable publicada por Kubernetes y su suma de comprobación. Utiliza un directorio temporal para evitar confundir los archivos con descargas anteriores.

```bash
KUBECTL_TMP=$(mktemp -d)
cd "$KUBECTL_TMP"
VER=$(curl -fsSL https://dl.k8s.io/release/stable.txt)
echo "$VER"
```

Comprueba que la variable contiene una versión de Kubernetes antes de continuar.

```bash
BASE="https://dl.k8s.io/release/$VER/bin/linux/amd64"
curl -fLO "$BASE/kubectl"
curl -fLO "$BASE/kubectl.sha256"
ls kubectl kubectl.sha256
```

Si alguna descarga falla, detente y repítela antes de instalar el ejecutable.

Verifica la integridad del archivo:

```bash
echo "$(cat kubectl.sha256)  kubectl" | sha256sum --check
```

Resultado esperado, según el idioma de tu sistema:

```text
kubectl: OK
```

**Si aparece `FAILED` o cualquier error de verificación, no instales el archivo.**

Instala el ejecutable únicamente cuando la comprobación sea correcta. El siguiente bloque vuelve a validar la descarga antes de ejecutar `install`:

```bash
echo "$(cat kubectl.sha256)  kubectl" | sha256sum --check && \
  sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
```

Verifica la instalación:

```bash
kubectl version --client
```

Una vez confirmada la instalación, puedes eliminar los archivos temporales de esta descarga desde la misma terminal:

```bash
rm -f "$KUBECTL_TMP/kubectl" "$KUBECTL_TMP/kubectl.sha256"
cd "$HOME"
rmdir "$KUBECTL_TMP"
```

Referencia: [Instalación oficial de kubectl para Linux](https://kubernetes.io/docs/tasks/tools/install-kubectl-linux/).

## 7. Elige cómo crear el clúster

Ahora tienes Docker y kubectl. Falta crear el clúster de Kubernetes.

| Característica | Minikube | Kind |
|---|---|---|
| Ruta del episodio | Principal | Alternativa |
| Motor utilizado | Docker | Docker |
| Nombre del clúster | `laboratorio` | `laboratorio` |
| Contexto esperado | `laboratorio` | `kind-laboratorio` |
| Nodo esperado | `laboratorio` | `laboratorio-control-plane` |

Elige una sola ruta:

- **Minikube:** continúa en la sección 8 y después salta a la sección 10.
- **Kind:** salta directamente a la sección 9 y después continúa en la sección 10.

Antes de crear el clúster, comprueba que Docker Desktop sigue funcionando. Si ya existe un laboratorio con el mismo nombre, revisa su estado antes de modificarlo.

## 8. Ruta A — Minikube con Docker

[Guía oficial de instalación de Minikube](https://minikube.sigs.k8s.io/docs/start/)

### Paso 1. Instala Minikube

#### Windows — PowerShell

```powershell
winget install --exact --id Kubernetes.minikube
```

Abre una ventana nueva de PowerShell.

#### macOS

```bash
brew install minikube
```

#### Ubuntu AMD64

```bash
BASE=https://storage.googleapis.com/minikube/releases
curl -fLO "$BASE/latest/minikube-linux-amd64" && \
  sudo install -m 0755 minikube-linux-amd64 /usr/local/bin/minikube
```

Si utilizas otra arquitectura, selecciona el ejecutable apropiado desde la guía oficial.

### Paso 2. Verifica Minikube

En cualquiera de los tres sistemas:

```bash
minikube version
```

La respuesta debe identificar la versión instalada.

### Paso 3. Crea el clúster

Ejecuta el siguiente comando con tu usuario habitual, sin `sudo`:

```bash
minikube start -p laboratorio --driver=docker
```

Cada parte del comando tiene una función:

| Argumento | Función |
|---|---|
| `start` | Crea o inicia el clúster. |
| `-p laboratorio` | Selecciona el perfil llamado `laboratorio`. |
| `--driver=docker` | Utiliza Docker para ejecutar el nodo. |

Durante el primer arranque, Minikube descargará imágenes, preparará los componentes de Kubernetes y configurará el acceso de kubectl.

Espera a que el proceso termine correctamente. La duración dependerá de tu equipo y de la conexión a internet.

### Paso 4. Comprueba el estado

```bash
minikube status -p laboratorio
```

Ejemplo de salida esperada:

```text
laboratorio
type: Control Plane
host: Running
kubelet: Running
apiserver: Running
kubeconfig: Configured
```

| Campo | Qué comprueba |
|---|---|
| `host` | El entorno que aloja el nodo está funcionando. |
| `kubelet` | El agente del nodo está funcionando. |
| `apiserver` | El servidor de la API está funcionando. |
| `kubeconfig` | La configuración de acceso está preparada. |

Continúa directamente en la sección 10.

## 9. Ruta B — Kind

Kind significa Kubernetes in Docker. En este ejercicio creará un nodo dentro de un contenedor administrado por Docker Desktop.

Consulta la [guía oficial de inicio de Kind](https://kind.sigs.k8s.io/docs/user/quick-start/) y sus [publicaciones oficiales](https://github.com/kubernetes-sigs/kind/releases).

### Paso 1. Instala Kind

#### Windows x64 — PowerShell

Para un equipo Windows x64, descarga el ejecutable oficial `kind-windows-amd64`. Los siguientes comandos lo guardan como `kind.exe` en una carpeta de herramientas de tu usuario:

```powershell
$ToolsDir = Join-Path $HOME 'kubernetes-tools'
New-Item -ItemType Directory -Force -Path $ToolsDir | Out-Null
Invoke-WebRequest -Uri 'https://github.com/kubernetes-sigs/kind/releases/latest/download/kind-windows-amd64' -OutFile (Join-Path $ToolsDir 'kind.exe') -ErrorAction Stop
```

Comprueba la ubicación del archivo:

```powershell
Get-Item (Join-Path $ToolsDir 'kind.exe')
Write-Output $ToolsDir
```

Agrega la carpeta mostrada al `PATH` de usuario:

1. Busca **Editar las variables de entorno de tu cuenta** en Windows.
2. Selecciona la variable de usuario `Path`.
3. Pulsa **Editar → Nuevo**.
4. Pega la ruta completa que mostró `Write-Output $ToolsDir`.
5. Guarda los cambios sin eliminar las entradas existentes.
6. Abre una ventana nueva de PowerShell.

Si tu equipo utiliza otra arquitectura, comprueba en la guía oficial la disponibilidad del ejecutable correspondiente.

#### macOS

```bash
brew install kind
```

#### Ubuntu AMD64

La guía oficial publica los comandos de descarga para cada versión. Puedes utilizar el enlace de la última publicación oficial para obtener el binario AMD64:

```bash
curl -fL -o ./kind https://github.com/kubernetes-sigs/kind/releases/latest/download/kind-linux-amd64
```

Comprueba que la descarga terminó correctamente:

```bash
ls -l ./kind
```

Instala el archivo:

```bash
sudo install -m 0755 ./kind /usr/local/bin/kind
```

### Paso 2. Verifica Kind

En cualquiera de los tres sistemas:

```bash
kind version
```

La salida debe identificar la versión de Kind y la plataforma del ejecutable.

### Paso 3. Crea el clúster

Con Docker Desktop funcionando, ejecuta:

```bash
kind create cluster --name laboratorio
```

Kind descargará la imagen del nodo, preparará el plano de control y registrará el contexto `kind-laboratorio`.

### Paso 4. Comprueba que existe el clúster

```bash
kind get clusters
```

Resultado esperado:

```text
laboratorio
```

Si tienes otros clústeres de Kind, también pueden aparecer en la lista.

Continúa en la sección 10.

## 10. Verificación común — Minikube y Kind

### Paso 1. Identifica el contexto activo

Minikube y Kind preparan la configuración de acceso que utiliza kubectl. Habitualmente se almacena en `~/.kube/config`, dentro del directorio personal del usuario.

El contexto selecciona la conexión que utilizará kubectl. Compruébalo antes de consultar el clúster:

```bash
kubectl config current-context
kubectl config get-contexts
```

En la segunda consulta, el asterisco identifica el contexto activo.

| Herramienta elegida | Contexto esperado |
|---|---|
| Minikube | `laboratorio` |
| Kind | `kind-laboratorio` |

Si aparece otro contexto, selecciona únicamente el que corresponda a tu laboratorio y que figure en la lista.

**Minikube:**

```bash
kubectl config use-context laboratorio
```

**Kind:**

```bash
kubectl config use-context kind-laboratorio
```

Vuelve a comprobar el resultado:

```bash
kubectl config current-context
```

No continúes si el contexto apunta a otro entorno.

### Paso 2. Comprueba que el nodo está preparado

```bash
kubectl get nodes
```

Ejemplo con Minikube:

```text
NAME          STATUS   ROLES           AGE   VERSION
laboratorio   Ready    control-plane   3m    v1.xx.x
```

Ejemplo con Kind:

```text
NAME                        STATUS   ROLES           AGE   VERSION
laboratorio-control-plane   Ready    control-plane   3m    v1.xx.x
```

Busca `Ready` en la columna `STATUS`. Los valores de antigüedad y versión variarán.

Si aparece `NotReady` durante el arranque, observa los cambios:

```bash
kubectl get nodes -w
```

Cuando el nodo aparezca como `Ready`, pulsa `Ctrl+C` para terminar la observación.

### Paso 3. Realiza la verificación final

```bash
kubectl cluster-info
```

Ejemplo de salida:

```text
Kubernetes control plane is running at https://127.0.0.1:54321
CoreDNS is running at https://127.0.0.1:54321/api/v1/namespaces/kube-system/services/kube-dns:dns/proxy
```

La dirección IP y el puerto son ejemplos. Tu instalación puede mostrar otros valores.

Interpreta la respuesta:

- `Kubernetes control plane is running at` identifica la dirección del plano de control.
- `https://` indica que la comunicación con la API utiliza HTTPS.
- `CoreDNS` corresponde al servicio de resolución de nombres del clúster y puede aparecer en la salida.

La comprobación es satisfactoria cuando obtienes la dirección HTTPS del plano de control sin errores y el nodo permanece en `Ready`.

`kubectl cluster-info` confirma el acceso al clúster. La salud de cada componente requiere comprobaciones adicionales.

## 11. Resolución de problemas

Antes de reinstalar herramientas, revisa el motor Docker, el contexto seleccionado y el estado del clúster.

### Problema A. Docker no responde

Síntoma habitual:

```text
Cannot connect to the Docker daemon
```

Ejecuta:

```bash
docker version
docker context ls
```

1. Abre Docker Desktop y espera a que termine de arrancar.
2. Identifica el contexto Docker marcado con un asterisco.
3. Comprueba que corresponde al motor de Docker Desktop.
4. Si existe el contexto `desktop-linux` y corresponde al motor que quieres utilizar, puedes seleccionarlo con el siguiente comando.

```bash
docker context use desktop-linux
```

Repite las pruebas:

```bash
docker version
docker run --rm hello-world
```

Debes obtener las secciones `Client` y `Server`, además del mensaje `Hello from Docker!`.

El contexto de Docker selecciona un motor de contenedores. El contexto de kubectl selecciona una conexión a Kubernetes. Son configuraciones independientes.

### Problema B. kubectl está instalado, pero no encuentra el clúster

Ejemplo de error:

```text
The connection to the server localhost:8080 was refused
```

Comprueba primero:

```bash
kubectl version --client
kubectl config current-context
kubectl config get-contexts
```

Si no existe el contexto esperado, comprueba si la creación del clúster terminó y si estás utilizando el mismo usuario que lo creó.

**Con Minikube:**

```bash
minikube status -p laboratorio
```

Si el perfil está detenido, vuelve a iniciarlo:

```bash
minikube start -p laboratorio --driver=docker
```

**Con Kind:**

```bash
kind get clusters
docker ps -a
```

Busca `laboratorio` en la lista de Kind y revisa el estado del contenedor `laboratorio-control-plane`.

Si el clúster existe pero falta su configuración de acceso, puedes volver a exportarla:

```bash
kind export kubeconfig --name laboratorio
```

Después de resolver el problema, confirma el contexto y repite:

```bash
kubectl config current-context
kubectl get nodes
kubectl cluster-info
```

### Problema C. El nodo permanece en NotReady

Si `kubectl get nodes` devuelve una tabla, la API está respondiendo. Ahora debes investigar el estado del nodo.

```bash
kubectl get nodes
```

Utiliza el nombre real que aparece en `NAME`.

**Ejemplo con Minikube:**

```bash
kubectl describe node laboratorio
```

**Ejemplo con Kind:**

```bash
kubectl describe node laboratorio-control-plane
```

Busca las secciones `Conditions` y `Events`.

Ejemplo de condición que requiere investigación:

```text
Type    Status   Reason
Ready   False    KubeletNotReady
```

Revisa los mensajes asociados para identificar problemas de memoria, almacenamiento, red o componentes que todavía están iniciándose.

Después de corregir la causa:

```bash
kubectl get nodes
kubectl cluster-info
```

### Problema D. La terminal no reconoce un comando

Abre una terminal nueva y revisa la ubicación de los ejecutables instalados.

**Windows:**

```powershell
where.exe docker
where.exe kubectl
```

Para la herramienta elegida:

```powershell
where.exe minikube
```

O bien:

```powershell
where.exe kind
```

**macOS y Ubuntu:**

```bash
command -v docker
command -v kubectl
```

Para la herramienta elegida:

```bash
command -v minikube
```

O bien:

```bash
command -v kind
```

Si falta un ejecutable, comprueba su instalación y que su directorio esté incluido en `PATH`.

### Problema E. Fallan las descargas de imágenes

Comprueba la conexión a internet y repite:

```bash
docker run --rm hello-world
```

Si aparece un error de acceso al registro, revisa el mensaje completo, la configuración de red y el proxy de Docker Desktop cuando corresponda.

Si `hello-world` funciona pero falla la creación del clúster, identifica en la salida de Minikube o Kind qué imagen o registro produjo el error.

## 12. Práctica del episodio

Abre una terminal nueva con Docker Desktop y el clúster funcionando. Intenta completar la práctica sin consultar las salidas de ejemplo.

Ejecuta estos tres comandos, uno por uno y en este orden:

```bash
kubectl config current-context
kubectl get nodes
kubectl cluster-info
```

Comprueba el contexto antes de avanzar al segundo comando. Si apunta a un entorno diferente, corrígelo siguiendo la sección 10.

### Criterios de éxito

| Comprobación | Minikube | Kind |
|---|---|---|
| Contexto activo | `laboratorio` | `kind-laboratorio` |
| Nombre del nodo | `laboratorio` | `laboratorio-control-plane` |
| Estado del nodo | `Ready` | `Ready` |
| Plano de control | Dirección HTTPS accesible | Dirección HTTPS accesible |
| Errores de conexión | Ninguno | Ninguno |

Marca cada objetivo cuando puedas demostrarlo:

- [ ] Docker devuelve una sección `Server` sin errores.
- [ ] El contenedor de prueba imprime `Hello from Docker!`.
- [ ] kubectl muestra su versión de cliente.
- [ ] He creado el clúster `laboratorio` con una sola herramienta.
- [ ] El contexto activo corresponde a mi laboratorio.
- [ ] El nodo aparece en estado `Ready`.
- [ ] `kubectl cluster-info` devuelve la dirección HTTPS del plano de control.
- [ ] Puedo explicar qué demuestra cada una de las tres consultas finales.

### Preguntas de comprobación

1. ¿Qué función desempeña Docker Desktop en este laboratorio?
2. ¿Qué herramienta construyó tu clúster?
3. ¿Por qué puede funcionar `kubectl version --client` aunque el clúster esté detenido?
4. ¿Qué información utiliza kubectl para localizar la API?
5. ¿Qué diferencia existe entre recibir un error de conexión y obtener un nodo en `NotReady`?
6. Si mañana cambia el puerto del plano de control, ¿qué comprobarías para confirmar que sigues utilizando el laboratorio correcto?

Completa la práctica cuando puedas explicar el contexto seleccionado, el estado del nodo y la dirección del plano de control utilizando tus propios resultados.

## 13. Detener, reanudar o eliminar el laboratorio

Elige únicamente las instrucciones correspondientes a la herramienta que utilizaste.

### Minikube — Detener y conservar el perfil

Para detener el laboratorio y continuar otro día:

```bash
minikube stop -p laboratorio
minikube status -p laboratorio
```

El estado debe indicar que el perfil está detenido.

Para reanudarlo, inicia Docker Desktop y ejecuta:

```bash
minikube start -p laboratorio --driver=docker
minikube status -p laboratorio
kubectl config current-context
kubectl get nodes
kubectl cluster-info
```

Comprueba nuevamente el contexto `laboratorio`, el nodo `Ready` y la dirección HTTPS.

### Minikube — Eliminar definitivamente

**Advertencia:** eliminar el perfil puede provocar la pérdida de los recursos y datos locales almacenados en el clúster.

Si deseas eliminar el ejercicio:

```bash
minikube delete -p laboratorio
minikube profile list
```

Comprueba que `laboratorio` ya no aparece entre los perfiles. Si era el único perfil, Minikube puede indicar que no encontró perfiles disponibles.

### Kind — Eliminar definitivamente

**Advertencia:** eliminar el clúster destruye sus contenedores y puede provocar la pérdida de los recursos y datos locales del ejercicio.

```bash
kind delete cluster --name laboratorio
kind get clusters
```

Comprueba que `laboratorio` ya no aparece en la lista.

Para reconstruirlo en otra sesión:

```bash
kind create cluster --name laboratorio
kubectl config current-context
kubectl get nodes
kubectl cluster-info
```

La eliminación del clúster no desinstala Docker Desktop, kubectl, Minikube ni Kind. Las imágenes descargadas pueden permanecer en la caché de Docker.

## 14. Referencias oficiales

- [Docker Desktop](https://docs.docker.com/desktop/)
- [Instalación de WSL](https://learn.microsoft.com/windows/wsl/install)
- [Homebrew](https://brew.sh/)
- [Instalación de herramientas de Kubernetes](https://kubernetes.io/docs/tasks/tools/)
- [Configuración de acceso mediante kubeconfig](https://kubernetes.io/docs/concepts/configuration/organize-cluster-access-kubeconfig/)
- [Referencia de kubectl cluster-info](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_cluster-info/)
- [Minikube](https://minikube.sigs.k8s.io/docs/start/)
- [Controlador Docker de Minikube](https://minikube.sigs.k8s.io/docs/drivers/docker/)
- [Kind](https://kind.sigs.k8s.io/docs/user/quick-start/)

---

**Resultado del episodio:** dispones de un laboratorio local de Kubernetes que puedes crear, consultar, diagnosticar y eliminar. La prueba final consiste en obtener el contexto correcto, un nodo `Ready` y una respuesta satisfactoria de `kubectl cluster-info`.
