# Episodio 1: Bienvenida a Kubernetes desde Cero: Hoja de Ruta y Arquitectura Completa

Bienvenido al repositorio oficial del curso **Kubernetes desde Cero** de **ManolitoAprende**.

En este primer episodio no tocamos todavía manifiestos YAML ni comandos complejos de clúster: construimos el mapa completo de nuestro viaje, entendemos qué problema resuelve Kubernetes sin jerga técnica abrumadora y preparamos nuestro espacio de trabajo para montar el laboratorio local gratuito en el **Módulo 1**.

## Objetivos del episodio

- Comprender qué es **Kubernetes** (sistema de código abierto albergado por la **Cloud Native Computing Foundation - CNCF**) para automatizar el despliegue, escalado y gestión de aplicaciones en contenedores.
- Entender la analogía de la **orquesta sinfónica** (contenedores como músicos, Kubernetes como director) y el principio del **modelo declarativo** basado en objetos persistentes en la API.
- Conocer la hoja de ruta completa del curso dividida en **4 módulos**:
  1. **Módulo 1:** Puerta de Entrada a Kubernetes (Sin Jerga)
  2. **Módulo 2:** Pods y `kubectl` (Fundamentos Básicos y Objetos Primarios)
  3. **Módulo 3:** Control Plane y Nodes (Arquitectura Interna)
  4. **Módulo 4:** Redes e Ingress (`Services` e `Ingress`)
- Verificar los recursos básicos de tu equipo antes de instalar el laboratorio local en los próximos episodios.

## Requisitos

- Cero conocimientos previos de Kubernetes.
- Computadora con **Windows**, **macOS** o **Linux**.
- Terminal (Bash, Zsh, Git Bash o WSL2) y `git` instalado para clonar el repositorio.

## Contenido de esta carpeta

- `README.md`: Guía del episodio con objetivos, pasos y verificación.
- `hoja-de-ruta.md`: Diagrama y desglose completo de los 4 módulos del curso y su proyección hacia CKAD/CKA.
- `glosario-sin-jerga.md`: Traducción de la vida cotidiana al vocabulario de Kubernetes vista en el episodio.
- `scripts/verificar-equipo.sh`: Script de lectura para comprobar el sistema operativo, CPU, RAM y herramientas base antes del laboratorio local.

## Pasos y comandos

### 1. Clonar el repositorio y entrar al episodio

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/01-bienvenida-a-kubernetes-desde-cero-hoj
```

### 2. Revisar la hoja de ruta y el glosario inicial

```bash
ls -la
cat hoja-de-ruta.md
cat glosario-sin-jerga.md
```

### 3. Comprobar el estado inicial de tu equipo (opcional)

Si estás en Linux, macOS o Windows con WSL2 / Git Bash, ejecuta el script de verificación previa:

```bash
chmod +x scripts/verificar-equipo.sh
./scripts/verificar-equipo.sh
```

## Verificación esperada

1. Al ejecutar `ls -la` dentro de `episodios/01-bienvenida-a-kubernetes-desde-cero-hoj`, deberías ver `README.md`, `hoja-de-ruta.md`, `glosario-sin-jerga.md` y el directorio `scripts/`.
2. Al ejecutar `./scripts/verificar-equipo.sh`, obtendrás una salida informativa similar a esta:

```text
=== Verificacion previa del entorno (Episodio 1) ===
Sistema operativo: Linux (x86_64)
CPUs logicas: 4
Memoria RAM aproximada: 16 GB

Estado de herramientas:
  [OK] git instalado
  [PENDIENTE] docker (se instalara en el Modulo 1)
  [PENDIENTE] kubectl (se instalara en el Modulo 1)

Listo. Continua con los siguientes episodios del Modulo 1 para montar tu laboratorio local gratuito.
```

> **Nota:** Es completamente normal que `docker` o `kubectl` aparezcan como `[PENDIENTE]` en este Episodio 1. Los instalaremos paso a paso durante el Módulo 1 sin gastar un centavo en la nube.
