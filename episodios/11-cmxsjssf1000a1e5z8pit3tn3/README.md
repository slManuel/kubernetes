# Episodio 11 · ¿Qué es realmente un Pod en Kubernetes?

**Módulo 2 · Contenedores, kubectl, Namespaces y Ciclo de Vida de los Pods**

## Objetivo

Al finalizar esta píldora podrás distinguir un Pod de un contenedor, explicar cómo comparten la red y calcular cuántos Pods, contenedores y direcciones IPv4 necesitas para desplegar varias réplicas independientes.

## Requisitos

- Un navegador web.
- Git, si quieres clonar el repositorio.
- Conocimientos básicos sobre contenedores.

Esta práctica es conceptual e interactiva. No necesitas instalar Kubernetes, Docker ni kubectl. La creación del primer Pod corresponde al episodio 12.

## 1. Descarga el material

Abre el [repositorio del curso enlazado en la descripción](https://github.com/slManuel/kubernetes) o ejecuta los siguientes comandos en tu terminal.

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/11-cmxsjssf1000a1e5z8pit3tn3
```

Si ya tienes el repositorio clonado, entra en la carpeta del episodio desde la raíz del repositorio.

```bash
cd episodios/11-cmxsjssf1000a1e5z8pit3tn3
```

Encontrarás dos archivos.

| Archivo | Contenido |
|---|---|
| `README.md` | Explicación y pasos de la práctica |
| `simulador.html` | Diagrama interactivo y ejercicio de comprobación |

## 2. Entiende la analogía de los guisantes

Imagina una vaina de guisantes.

| Analogía | Kubernetes | Función |
|---|---|---|
| Guisante | Contenedor | Ejecuta una aplicación o un proceso auxiliar |
| Vaina | Pod | Agrupa uno o varios contenedores que deben funcionar juntos |
| Lugar donde se coloca la vaina | Nodo | Máquina donde se ejecuta el Pod |

Un Pod es la unidad mínima de despliegue de Kubernetes. Cuando Kubernetes selecciona un nodo para ejecutar un Pod, todos sus contenedores se ejecutan en ese mismo nodo.

### Ejemplo A · Un Pod con un contenedor

```text
Nodo 1
└── Pod web · 10.244.0.5
    └── Contenedor web · TCP 80
```

La aplicación web se ejecuta dentro del contenedor. Kubernetes administra su ejecución mediante el Pod.

**Resultado esperado:** 1 Pod, 1 contenedor y 1 dirección IPv4 de Pod.

### Ejemplo B · Un Pod con dos contenedores

Ahora definimos una configuración que incluye una web y un monitor auxiliar.

```text
Nodo 1
└── Pod web · 10.244.0.5
    ├── Contenedor web · TCP 80
    └── Contenedor monitor
        └── GET http://localhost:80/health
```

Los dos contenedores comparten el espacio de nombres de red del Pod, incluida su dirección IP y sus puertos. El monitor puede comunicarse con la web utilizando `localhost`.

El intercambio HTTP del ejemplo es el siguiente.

```http
GET /health HTTP/1.1
Host: localhost:80
```

La web responde satisfactoriamente.

```http
HTTP/1.1 200 OK
```

**Resultado esperado:** 1 Pod, 2 contenedores y 1 dirección IPv4 de Pod.

La ruta `/health` pertenece a la aplicación de ejemplo. Kubernetes no crea automáticamente ese endpoint.

Los ejemplos A y B representan dos configuraciones distintas. No estamos agregando un contenedor ordinario a un Pod que ya se encuentra en ejecución.

## 3. Comprende cómo crear réplicas independientes

Si necesitas tres copias independientes de la web, utiliza tres Pods.

```text
Kubernetes
├── Nodo 1
│   ├── Pod web-1 · 10.244.0.5
│   │   ├── web · TCP 80
│   │   └── monitor
│   └── Pod web-2 · 10.244.0.6
│       ├── web · TCP 80
│       └── monitor
└── Nodo 2
    └── Pod web-3 · 10.244.1.4
        ├── web · TCP 80
        └── monitor
```

Cada Pod dispone de su propia dirección IPv4 en este ejemplo y puede utilizar el puerto TCP 80 independientemente.

Los Pods pueden compartir nodo. Kubernetes puede asignarlos por separado sin exigir una máquina distinta para cada réplica.

### ¿Qué ocurre si colocamos tres webs en el mismo Pod?

Si las tres aplicaciones intentan escuchar simultáneamente en `0.0.0.0:80` mediante TCP, con la configuración habitual y sin mecanismos especiales de reutilización del puerto, se produce un conflicto. Comparten el mismo espacio de red.

Además, las tres aplicaciones quedarían agrupadas en una única unidad de despliegue.

## 4. Abre el simulador interactivo

Desde la carpeta de este episodio, ejecuta el comando correspondiente a tu sistema operativo. También puedes abrir `simulador.html` haciendo doble clic sobre el archivo.

### Windows · PowerShell

```powershell
Start-Process .\simulador.html
```

### macOS

```bash
open simulador.html
```

### Linux con entorno gráfico

```bash
xdg-open simulador.html
```

El simulador funciona directamente en el navegador, sin servidor web ni dependencias externas. Representa el comportamiento explicado en el episodio mediante un modelo didáctico. No ejecuta contenedores ni realiza peticiones HTTP reales.

## 5. Realiza la práctica

1. Selecciona **Una web**. Identifica el límite del Pod y el contenedor que contiene.
2. Selecciona **Web y monitor**. Comprueba que ambos contenedores están dentro del mismo Pod y tienen una sola IPv4 compartida.
3. Pulsa **Simular GET /health**. Observa la petición a `http://localhost:80/health` y la respuesta `200 OK`.
4. Selecciona **Tres webs juntas**. Identifica el conflicto del puerto TCP 80.
5. Selecciona **Tres réplicas**. Comprueba que cada web dispone de su propio Pod y puede escuchar en el puerto 80.
6. Selecciona **Reto del episodio**. Cuenta los contenedores, los Pods y las direcciones IPv4 antes de comprobar tu respuesta.

## 6. Verifica tus resultados

| Escenario | Pods | Contenedores definidos | IPv4 de Pod | Resultado |
|---|---:|---:|---:|---|
| Una web | 1 | 1 | 1 | Web en el puerto 80 |
| Web y monitor | 1 | 2 | 1 | Comunicación mediante localhost |
| Tres webs juntas | 1 | 3 | 1 | Conflicto de puerto |
| Tres réplicas | 3 | 3 | 3 | Tres webs independientes |
| Tres réplicas con monitor | 3 | 6 | 3 | Cada monitor comprueba su propia web |

Las direcciones `10.244.0.5`, `10.244.0.6` y `10.244.1.4` son ilustrativas. En un clúster real, las direcciones dependen de la configuración de red. Para este ejercicio suponemos una red IPv4 de una sola familia y Pods con red propia.

### Criterio de éxito

La práctica está superada cuando el simulador acepta tus tres respuestas y puedes explicar por qué seis contenedores distribuidos en tres Pods necesitan tres direcciones IPv4 de Pod.

## 7. Responde en los comentarios

1. ¿Por qué Kubernetes agrupa los contenedores dentro de un Pod?
2. ¿Cuántas direcciones IPv4 de Pod necesitan dos contenedores que comparten un mismo Pod en el escenario estudiado?
3. ¿Cómo desplegarías tres réplicas independientes de tu aplicación?

<details>
<summary>Consultar respuestas razonadas</summary>

1. El Pod permite asignar conjuntamente los contenedores a un nodo y compartir recursos como la red. Es útil cuando los procesos necesitan funcionar estrechamente coordinados.
2. Una dirección IPv4 de Pod. Ambos contenedores comparten la red y pueden comunicarse mediante `localhost`.
3. Utilizaría tres Pods independientes. Cada uno contendría una web y, si la aplicación lo necesita, su propio monitor auxiliar.

</details>

## 8. Limpieza

Pulsa **Reiniciar** para volver al escenario inicial y cierra la pestaña del navegador.

El simulador no guarda datos, no crea recursos en Kubernetes y no deja procesos en segundo plano. Puedes conservar la carpeta del repositorio para continuar el curso.

## Documentación oficial

- [Pods en Kubernetes](https://kubernetes.io/docs/concepts/workloads/pods/)
- [Red y comunicación entre Pods](https://kubernetes.io/docs/concepts/cluster-administration/networking/)
- [Nodos de Kubernetes](https://kubernetes.io/docs/concepts/architecture/nodes/)

## Siguiente episodio

En el episodio 12 pasaremos del diagrama a la terminal y crearemos nuestro primer Pod mediante `kubectl run`.

En el episodio 8 usamos un Pod como prueba de la imagen. Aquí lo estudiamos como unidad de ejecución antes de construirlo paso a paso en el 12.
