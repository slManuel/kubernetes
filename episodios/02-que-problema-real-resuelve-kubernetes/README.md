# Episodio 2 · ¿Qué problema real resuelve Kubernetes?

**Módulo 1 — Puerta de Entrada a Kubernetes desde Cero**

En este laboratorio acompañaremos a una tienda en línea durante una avería de madrugada. Descubriremos cómo Kubernetes puede recuperar una réplica perdida mediante la reconciliación del estado deseado.

## Objetivos

Al terminar podrás:

- Explicar por qué una aplicación puede funcionar en desarrollo y fallar en producción.
- Diferenciar una imagen, un contenedor, un Pod y un nodo.
- Identificar las responsabilidades de un Deployment y un Service.
- Comprobar cómo se recuperan tres réplicas después de perder una.
- Reconocer los límites de la recuperación automática y del escalado.

**Meta observable:** eliminar `tienda-b`, observar el descenso de `3/3` a `2/3`, comprobar la aparición de `tienda-d` y recuperar `3/3` con una solicitud de prueba que devuelva `200 OK`.

## Requisitos

Para la práctica principal solamente necesitas un navegador web con JavaScript habilitado. Puedes realizarla sin instalar Docker, Kubernetes, Python ni kubectl.

La simulación funciona localmente y sin conexión después de descargar los archivos. Las solicitudes HTTP y los estados de Kubernetes que muestra son simulados.

## 1. Obtener los archivos

Abre el [repositorio del curso](https://github.com/slManuel/kubernetes) desde el enlace de la descripción del episodio.

Si todavía no utilizas Git, descarga el repositorio mediante **Code → Download ZIP**, extrae el archivo y abre la carpeta `episodios/02-que-problema-real-resuelve-kubernetes`.

Si ya tienes Git instalado, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/02-que-problema-real-resuelve-kubernetes
```

En esta carpeta encontrarás los siguientes archivos:

| Archivo | Contenido |
|---|---|
| `README.md` | Guía del episodio y criterios de éxito |
| `simulador.html` | Simulación interactiva de la tienda |

## 2. Comprender el problema

Imagina que nuestra tienda utiliza Python y Flask para recibir pedidos. En desarrollo funciona correctamente, pero al ejecutar el mismo código en producción aparece este mensaje:

```text
$ python app.py
Traceback (most recent call last):
  File "/app/app.py", line 1, in <module>
    from flask import Flask
ModuleNotFoundError: No module named 'flask'
```

El servidor carece de una dependencia necesaria. Una imagen como `tienda:v1` permite empaquetar la aplicación, Python y Flask para reducir las diferencias entre entornos. También debemos comprobar la configuración externa.

Cuando ejecutamos la imagen obtenemos un contenedor. Si el servidor completo deja de responder, necesitamos otra máquina disponible para ejecutar una copia de la aplicación.

### La arquitectura de nuestra tienda

```text
                  Cliente
                     │ HTTPS
                     ▼
              Entrada pública
                     │ HTTP
                     ▼
               Service tienda
                ┌────┼────┐
                ▼    ▼    ▼
             Pod A  Pod B  Pod C
                │    │    │
             Nodo A Nodo B Nodo C

       Deployment tienda · 3 réplicas
       Imagen de aplicación · tienda:v1
```

| Concepto | Analogía | Responsabilidad |
|---|---|---|
| Imagen | Receta e ingredientes empaquetados | Contener la aplicación y sus dependencias |
| Contenedor | Cocina en funcionamiento | Ejecutar la aplicación |
| Pod | Puesto de cocina | Alojar uno o más contenedores |
| Nodo | Sucursal | Proporcionar recursos de ejecución |
| Clúster | Conjunto de sucursales | Agrupar recursos bajo una administración común |
| Deployment | Instrucción de mantener tres puestos | Gestionar las réplicas mediante un ReplicaSet |
| Service | Mostrador | Ofrecer una dirección estable hacia las réplicas disponibles |

En este ejemplo cada Pod contiene un único contenedor de la tienda.

## 3. Abrir el simulador

Haz doble clic en `simulador.html` o utiliza el comando correspondiente a tu sistema operativo desde la carpeta del episodio.

**Windows — PowerShell**

```powershell
Start-Process .\simulador.html
```

**macOS**

```bash
open simulador.html
```

**Linux con entorno gráfico**

```bash
xdg-open simulador.html
```

Comprueba el estado inicial:

- Tres nodos saludables con capacidad disponible.
- Tres Pods llamados `tienda-a`, `tienda-b` y `tienda-c`.
- Tres réplicas deseadas y tres disponibles.
- Un Service con tres destinos preparados.

Pulsa **Enviar GET /**. Debes recibir `200 OK` desde una de las réplicas disponibles.

## 4. Práctica principal — Son las 03:00

### Paso 1. Provocar la pérdida de una réplica

Pulsa **Eliminar tienda-b**.

El simulador se detendrá para que puedas hacer tu predicción. Comprueba que `tienda-b` ha desaparecido y que el objetivo sigue siendo tres.

```text
Deseadas:    3
Disponibles: 2
READY:       2/3
```

Antes de continuar, responde:

1. ¿Debe cambiar el número de réplicas deseadas?
2. ¿Qué debería hacer Kubernetes para eliminar la diferencia?
3. ¿Puede el Service seguir atendiendo solicitudes mediante las otras dos réplicas?

Pulsa **Enviar GET /** para comprobar el tercer punto.

### Paso 2. Observar la reconciliación

Pulsa **Continuar recuperación** y observa el registro de eventos.

El simulador representa las siguientes acciones:

1. Los controladores detectan que falta una réplica.
2. Se crea un Pod con una identidad nueva, `tienda-d`.
3. El Pod comienza en estado `Pending`.
4. El planificador encuentra un nodo compatible y le asigna el Pod.
5. El contenedor arranca y el Pod alcanza `Running`.
6. La primera comprobación `GET /ready` devuelve `503`.
7. La siguiente comprobación devuelve `200`.
8. El Pod queda preparado y se incorpora a los destinos disponibles del Service.

Los intervalos del simulador son didácticos. Un clúster real puede tardar más o menos y mostrar estados intermedios diferentes.

### Paso 3. Verificar la recuperación

Cuando aparezca `3/3`, pulsa **Enviar GET /**.

El ejercicio se completa cuando se cumplen todas estas condiciones:

- [ ] El Deployment mantiene tres réplicas deseadas.
- [ ] Hay tres réplicas disponibles.
- [ ] `tienda-b` permanece ausente.
- [ ] `tienda-d` aparece con `Ready true`.
- [ ] El Service vuelve a tener tres destinos disponibles.
- [ ] La solicitud posterior a la recuperación devuelve `200 OK`.

El simulador mostrará **Práctica completada** al cumplir los criterios.

## 5. Práctica adicional — ¿Qué ocurre sin capacidad?

Pulsa **Restablecer** y después **Perder nodo A sin capacidad libre**.

Observa que los nodos B y C continúan atendiendo solicitudes, mientras el reemplazo queda pendiente.

```text
Deseadas:    3
Disponibles: 2
Pod:         tienda-d
Estado:      Pending
Motivo:      Insufficient cpu
```

Pulsa **Enviar GET /**. La tienda todavía puede responder mediante B o C en este escenario.

Ahora pulsa **Añadir capacidad**. Comprueba que el mismo Pod pendiente consigue una ubicación, arranca y supera su comprobación de disponibilidad.

**Criterio de éxito:** recuperar tres réplicas disponibles sobre dos nodos activos, mantener el nodo A averiado y obtener `200 OK`.

En un clúster real, la detección de la pérdida de un nodo y la gestión de los Pods afectados están sujetas a tiempos de espera y políticas de Kubernetes. El simulador comprime ese proceso.

## 6. Interpretar la demostración de terminal

El episodio muestra un clúster de demostración que ya contiene un Deployment llamado `tienda`. Estos comandos son una referencia para cuando tengas tu entorno preparado. Puedes completar este episodio sin ejecutarlos.

Para consultar el estado una vez:

```bash
kubectl get deployment tienda
```

Para mantener la observación activa:

```bash
kubectl get deployment tienda -w
```

Una salida ilustrativa durante la recuperación sería:

```text
NAME     READY   UP-TO-DATE   AVAILABLE   AGE
tienda   3/3     3            3           10m
tienda   2/3     2            2           11m
tienda   2/3     3            2           11m
tienda   3/3     3            3           11m
```

| Columna | Interpretación |
|---|---|
| `READY` | Réplicas listas frente a las deseadas |
| `UP-TO-DATE` | Réplicas que utilizan la plantilla actual |
| `AVAILABLE` | Réplicas consideradas disponibles por el Deployment |
| `AGE` | Antigüedad del Deployment |

Puedes detener la observación con `Ctrl+C`. Esto deja de observar el recurso sin eliminarlo.

Una réplica puede estar ejecutándose y todavía no estar preparada para atender solicitudes. Además, `READY` y `AVAILABLE` pueden diferir si el Deployment exige un tiempo mínimo de disponibilidad. En nuestra simulación ambos valores coinciden.

## 7. Los límites de la orquestación

| Situación | Qué puede hacer Kubernetes | Qué necesita el equipo |
|---|---|---|
| Desaparece un Pod gestionado | Crear una réplica de reemplazo | Mantener una configuración válida |
| Se pierde un nodo | Gestionar reemplazos en otros nodos | Capacidad y reglas de ubicación compatibles |
| Aumenta la demanda | Ajustar réplicas con escalado configurado | Métricas, políticas y recursos suficientes |
| Disminuye la demanda | Reducir réplicas según las reglas configuradas | Evaluar también el escalado de infraestructura |
| La aplicación contiene un error | Reiniciar contenedores según su política | Diagnosticar y corregir el código o recuperar una versión funcional |
| Se pierde un archivo local del contenedor | Reemplazar el Pod | Almacenamiento persistente y una estrategia de recuperación |

Reducir cinco Pods a tres libera recursos del clúster. Si las máquinas contratadas continúan activas, la factura puede permanecer igual. Consulta las condiciones de facturación de tu proveedor para conocer el efecto económico real.

Una aplicación pequeña con pocos cambios puede funcionar bien con una solución más sencilla. Kubernetes aporta valor cuando necesitamos coordinar múltiples cargas, gestionar cambios frecuentes y automatizar determinadas recuperaciones.

## 8. Preguntas de comprobación

Intenta responder antes de desplegar las respuestas.

<details>
<summary>1. La aplicación funciona en tu computadora y falla en producción. ¿Qué revisarías primero?</summary>

Compararía los registros de error, las dependencias instaladas, la versión del lenguaje, la imagen utilizada y las variables de configuración. En nuestro ejemplo falta Flask.

</details>

<details>
<summary>2. Si necesitas tres réplicas y desaparece una, ¿qué debería hacer Kubernetes?</summary>

Los controladores deberían gestionar la creación de una nueva réplica. Con recursos suficientes, el nuevo Pod podrá arrancar, quedar preparado y devolver el conjunto a tres réplicas disponibles.

</details>

<details>
<summary>3. Si baja el tráfico y sigues pagando los mismos servidores, ¿qué ajustarías?</summary>

Revisaría el aprovisionamiento y el escalado de los nodos, la utilización de los recursos y las condiciones de contratación del proveedor. Reducir únicamente el número de Pods puede dejar máquinas encendidas con poca utilización.

</details>

## 9. Limpieza

Pulsa **Restablecer** para recuperar el estado inicial y cancelar cualquier transición pendiente. Después, cierra la pestaña del navegador.

La simulación utiliza únicamente la memoria de la página. No crea contenedores, recursos de Kubernetes, servidores ni servicios de nube. Tampoco requiere ejecutar comandos de eliminación.

## Documentación oficial

- [¿Qué es Kubernetes?](https://kubernetes.io/docs/concepts/overview/)
- [Pods](https://kubernetes.io/docs/concepts/workloads/pods/)
- [Deployments](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/)
- [Services](https://kubernetes.io/docs/concepts/services-networking/service/)
- [Comprobaciones de disponibilidad](https://kubernetes.io/docs/concepts/configuration/liveness-readiness-startup-probes/)
- [Referencia de kubectl get](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_get/)

## Próximo episodio

En el episodio 3 recorreremos el mapa de los 15 módulos y 147 episodios del curso y conoceremos las diferencias entre las certificaciones CKAD y CKA.
