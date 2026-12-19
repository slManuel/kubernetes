# Episodio 9 — Domina kubeconfig y los contextos

**Curso Kubernetes · Módulo 2 · ManolitoAprende**

Aprende a identificar el destino que utilizaría `kubectl`, detectar un contexto equivocado y recuperar la configuración correcta antes de ejecutar operaciones sobre un clúster.

[Repositorio oficial del curso](https://github.com/slManuel/kubernetes) · [Carpeta del episodio 9](https://github.com/slManuel/kubernetes/tree/HEAD/episodios/09-cmxtn1l5h00071eieb07sbihd)

## Objetivos

Al finalizar podrás:

- Identificar las relaciones entre `clusters`, `users`, `contexts` y `current-context`.
- Consultar y cambiar el contexto activo.
- Verificar el servidor, el usuario configurado y el Namespace seleccionado.
- Utilizar un contexto para una sola ejecución.
- Combinar dos archivos mediante `KUBECONFIG` y comprobar cómo influye su orden.
- Recuperar el contexto `desarrollo` sin modificar tu configuración personal.

**Meta observable:** terminar con `desarrollo` como contexto activo, `lab-dev` como clúster, `alumno-dev` como usuario configurado, `https://dev.example.invalid:6443` como servidor y `pruebas` todavía disponible.

## Requisitos

- Bash en Linux, macOS o WSL.
- `kubectl` instalado y disponible en el PATH.
- Git para clonar el repositorio, si todavía no lo tienes.
- Utilidades habituales de terminal como `mktemp`, `cp`, `ls`, `rm` y `rmdir`.

Puedes consultar las [instrucciones oficiales de instalación de kubectl](https://kubernetes.io/docs/tasks/tools/).

La práctica funciona sin Docker, kind, un clúster activo ni credenciales. Una vez descargados los archivos y disponible el cliente, todos los comandos del laboratorio se ejecutan localmente.

## Seguridad del laboratorio

El archivo `kubeconfig.example` contiene dos servidores ficticios con dominios `.invalid` y dos entradas de usuario vacías. Trabajaremos exclusivamente con copias temporales.

- No reemplaces `~/.kube/config`.
- No introduzcas credenciales reales en el ejemplo.
- No ejecutes operaciones sobre recursos como `apply`, `delete` o `get pods` durante el laboratorio.
- Evita compartir configuraciones reales mediante `kubectl config view --raw`.
- Carga únicamente archivos kubeconfig de confianza. Pueden incluir mecanismos de autenticación que ejecutan programas externos.

## 1. Obtén los archivos del episodio

Abre el enlace de la descripción del video y localiza este README. Si todavía no tienes el repositorio, ejecuta:

```bash
git clone https://github.com/slManuel/kubernetes.git
cd kubernetes/episodios/09-cmxtn1l5h00071eieb07sbihd
```

Si ya tienes el repositorio, ejecuta desde su raíz:

```bash
cd episodios/09-cmxtn1l5h00071eieb07sbihd
```

Comprueba que el ejemplo existe y que el cliente está disponible:

```bash
ls kubeconfig.example
kubectl version --client
```

Debes encontrar `kubeconfig.example` y recibir la versión instalada del cliente. Si alguno de los comandos falla, corrige el problema antes de continuar.

## 2. Comprende el mapa de conexiones

Abre únicamente el ejemplo incluido en esta carpeta:

```bash
cat kubeconfig.example
```

Un kubeconfig relaciona cuatro piezas principales.

| Campo | Función |
|---|---|
| `clusters` | Define los servidores de la API y puede incluir información para verificar sus certificados. |
| `users` | Define mecanismos de autenticación identificados mediante nombres locales. |
| `contexts` | Relaciona un clúster, un usuario y, opcionalmente, un Namespace. |
| `current-context` | Guarda el nombre del contexto seleccionado de manera predeterminada. |

El ejemplo incluye estos dos recorridos:

| Contexto | Clúster | Usuario | Namespace | Servidor |
|---|---|---|---|---|
| `desarrollo` | `lab-dev` | `alumno-dev` | `default` | `https://dev.example.invalid:6443` |
| `pruebas` | `lab-test` | `alumno-test` | `default` | `https://test.example.invalid:6443` |

La selección inicial sigue este recorrido:

```text
current-context: desarrollo
        |
        +-- context: desarrollo
                |
                +-- cluster: lab-dev
                |       +-- server: https://dev.example.invalid:6443
                |
                +-- user: alumno-dev
                |       +-- user: {}
                |
                +-- namespace: default
```

Comprueba que cada referencia coincide exactamente con un nombre definido en su lista correspondiente. Por ejemplo, `lab-dve` sería una referencia incorrecta aunque el YAML siguiera siendo sintácticamente válido.

Ambos contextos utilizan `default`. Por eso, conocer únicamente el Namespace resulta insuficiente para identificar el clúster.

Las entradas `user: {}` están vacías intencionalmente. El nombre `alumno-dev` identifica una configuración local y no demuestra qué identidad aceptaría un servidor real.

### ¿Cómo elige kubectl el archivo?

El orden de selección es el siguiente:

1. `--kubeconfig=archivo` indica un archivo específico y evita combinarlo con otros.
2. `KUBECONFIG` permite indicar uno o varios archivos cuando se omite la opción anterior.
3. `~/.kube/config` es la ubicación habitual cuando no se proporciona una configuración explícita mediante las alternativas anteriores.

Utilizaremos las dos primeras opciones para mantener aislado el ejercicio.

## 3. Prepara una sesión temporal de Bash

Inicia una shell hija desde la carpeta del episodio:

```bash
bash --noprofile --norc
```

Ejecuta los siguientes pasos dentro de esa nueva sesión. Mantén abierta la misma terminal hasta completar la limpieza.

Crea un directorio temporal:

```bash
LAB=$(mktemp -d)
printf '%s\n' "$LAB"
test -n "$LAB" && test -d "$LAB" && echo 'Directorio temporal creado'
```

La ruta será diferente en cada equipo. Debes recibir el mensaje `Directorio temporal creado`. Si falla la creación o la ruta está vacía, detente.

Copia el archivo original:

```bash
cp kubeconfig.example "${LAB:?}/base.yaml"
ls "$LAB"
```

Resultado esperado:

```text
base.yaml
```

Selecciona la copia como configuración de esta sesión:

```bash
export KUBECONFIG="${LAB:?}/base.yaml"
printf '%s\n' "$KUBECONFIG"
test -r "$KUBECONFIG" && echo 'Archivo legible'
```

La ruta debe terminar en `/base.yaml` dentro del directorio temporal recién creado. Debes ver `Archivo legible`.

**Detente si la ruta es incorrecta o el archivo no es legible.** Los siguientes comandos dependen de esta configuración aislada.

## 4. Identifica el contexto activo

Lista todos los contextos disponibles:

```bash
kubectl config get-contexts
```

Salida esperada, con posibles diferencias de espaciado:

```text
CURRENT   NAME         CLUSTER    AUTHINFO      NAMESPACE
*         desarrollo   lab-dev    alumno-dev    default
          pruebas      lab-test   alumno-test   default
```

Interpreta las columnas:

| Columna | Significado |
|---|---|
| `CURRENT` | El asterisco indica el contexto activo. |
| `NAME` | Nombre del contexto. |
| `CLUSTER` | Referencia a una entrada de `clusters`. |
| `AUTHINFO` | Referencia a una entrada de `users`. |
| `NAMESPACE` | Namespace predeterminado del contexto. |

Consulta únicamente la selección activa:

```bash
kubectl config current-context
```

Resultado esperado:

```text
desarrollo
```

Si aparecen nombres ajenos al laboratorio, detente y revisa la ruta de `KUBECONFIG` antes de realizar cualquier cambio.

## 5. Comprueba el servidor y el usuario

El nombre del contexto puede resultar engañoso. Inspecciona las referencias que realmente utiliza:

```bash
kubectl config view --minify
```

La opción `--minify` limita la salida a la configuración utilizada por el contexto seleccionado. Las demás entradas permanecen guardadas en el archivo.

Busca los siguientes valores en el resultado:

```yaml
clusters:
- cluster:
    server: https://dev.example.invalid:6443
  name: lab-dev
contexts:
- context:
    cluster: lab-dev
    namespace: default
    user: alumno-dev
  name: desarrollo
current-context: desarrollo
users:
- name: alumno-dev
  user: {}
```

Este fragmento muestra los campos relevantes. El orden y los campos adicionales pueden variar según la versión del cliente.

Comprueba las cinco coincidencias:

- Contexto activo `desarrollo`.
- Clúster `lab-dev`.
- Servidor `https://dev.example.invalid:6443`.
- Usuario configurado `alumno-dev`.
- Namespace `default`.

**Alcance de la comprobación:** has verificado la configuración local. La conectividad, la autenticación y la autorización requieren comprobaciones independientes contra un servidor real.

## 6. Provoca una selección equivocada

Imagina que necesitas trabajar en desarrollo, pero ayer utilizaste el entorno de pruebas.

Selecciona deliberadamente el contexto incorrecto:

```bash
kubectl config use-context pruebas
kubectl config current-context
kubectl config get-contexts
```

Salida esperada:

```text
Switched to context "pruebas".
pruebas
CURRENT   NAME         CLUSTER    AUTHINFO      NAMESPACE
          desarrollo   lab-dev    alumno-dev    default
*         pruebas      lab-test   alumno-test   default
```

El asterisco cambia de fila. Las asociaciones entre clústeres y usuarios permanecen intactas.

`use-context` guarda la selección en la copia temporal `base.yaml`. Si dos terminales utilizan el mismo archivo, una modificación realizada desde una de ellas puede afectar a la siguiente ejecución de `kubectl` en la otra.

## 7. Diagnostica y recupera desarrollo

Antes de corregir la selección, reúne evidencias:

```bash
kubectl config current-context
kubectl config view --minify
```

Debes encontrar los siguientes valores:

| Campo | Valor observado |
|---|---|
| Contexto | `pruebas` |
| Clúster | `lab-test` |
| Servidor | `https://test.example.invalid:6443` |
| Usuario | `alumno-test` |

El diagnóstico es que `current-context` selecciona `pruebas`, cuyo clúster asociado es `lab-test`.

Recupera desarrollo:

```bash
kubectl config use-context desarrollo
kubectl config current-context
kubectl config view --minify
```

Debes recibir la confirmación del cambio y volver a encontrar `desarrollo`, `lab-dev`, `alumno-dev` y `https://dev.example.invalid:6443`.

Si el contexto se llama `desarrollo` pero el servidor es inesperado, detente. Revisa la referencia `context.cluster`, la entrada correspondiente de `clusters` y los archivos que está leyendo `kubectl`.

## 8. Prueba un nombre de contexto inexistente

El siguiente comando contiene un error intencional. A `desarollo` le falta una erre.

```bash
kubectl config use-context desarollo
```

El comando debe fallar con un mensaje similar a este:

```text
error: no context exists with the name: "desarollo"
```

Recupera los nombres correctos y comprueba la selección anterior:

```bash
kubectl config get-contexts -o name
kubectl config current-context
```

Resultado esperado:

```text
desarrollo
pruebas
desarrollo
```

Las primeras dos líneas corresponden a los contextos disponibles. La última confirma que el intento fallido conservó la selección anterior.

## 9. Utiliza otro contexto para una sola ejecución

Inspecciona pruebas sin modificar la selección guardada:

```bash
kubectl --context=pruebas config view --minify
kubectl config current-context
```

La primera ejecución debe mostrar `lab-test`, `alumno-test` y `https://test.example.invalid:6443`. La segunda debe devolver:

```text
desarrollo
```

La opción global `--context` afecta únicamente a esa ejecución. En cambio, `kubectl config use-context` modifica la selección persistente del archivo.

### Ejemplo conceptual para un clúster real

En un entorno operativo autorizado, una consulta puntual podría escribirse como `kubectl --context=desarrollo get pods`.

**No ejecutes esa consulta durante este laboratorio.** Los servidores del ejemplo son ficticios. En automatizaciones reales, utiliza una configuración controlada, indica el contexto explícitamente y valida el servidor esperado antes de permitir cambios sobre recursos.

## 10. Genera dos configuraciones independientes

Comprueba que todavía estás utilizando la copia original del laboratorio:

```bash
printf '%s\n' "$KUBECONFIG"
test "$KUBECONFIG" = "${LAB:?}/base.yaml" && echo 'Copia base seleccionada'
```

Continúa únicamente si aparece `Copia base seleccionada`.

### Archivo de desarrollo

Extrae exclusivamente el contexto de desarrollo y sus referencias:

```bash
kubectl --context=desarrollo config view --minify \
  > "$LAB/dev.yaml"
```

Inspecciona el archivo generado mediante una ruta explícita:

```bash
kubectl --kubeconfig="$LAB/dev.yaml" config get-contexts -o name
kubectl --kubeconfig="$LAB/dev.yaml" config current-context
```

Resultado esperado:

```text
desarrollo
desarrollo
```

### Archivo de pruebas

Repite el procedimiento para pruebas:

```bash
kubectl --context=pruebas config view --minify \
  > "$LAB/test.yaml"
```

Comprueba el resultado:

```bash
kubectl --kubeconfig="$LAB/test.yaml" config get-contexts -o name
kubectl --kubeconfig="$LAB/test.yaml" config current-context
```

Resultado esperado:

```text
pruebas
pruebas
```

Confirma que los tres archivos existen:

```bash
ls "$LAB"
```

```text
base.yaml  dev.yaml  test.yaml
```

Cada archivo nuevo contiene un único contexto, su clúster, su usuario y su selección predeterminada. La redirección escribe en archivos diferentes de la fuente.

Este procedimiento está diseñado para el ejemplo sin credenciales. La salida habitual de `config view` puede ocultar datos sensibles de configuraciones reales.

## 11. Combina los archivos con KUBECONFIG

En Bash sobre Linux, macOS o WSL se utiliza `:` como separador de rutas. En Windows nativo, el separador es `;`.

Coloca primero el archivo de desarrollo:

```bash
export KUBECONFIG="${LAB:?}/dev.yaml:$LAB/test.yaml"
printf '%s\n' "$KUBECONFIG"
kubectl config get-contexts
kubectl config current-context
```

Resultado esperado para la tabla y la selección:

```text
CURRENT   NAME         CLUSTER    AUTHINFO      NAMESPACE
*         desarrollo   lab-dev    alumno-dev    default
          pruebas      lab-test   alumno-test   default
desarrollo
```

`kubectl` construye una vista combinada en memoria. Ambos contextos aparecen porque sus nombres son diferentes.

Los dos archivos definen `current-context`. El primer valor definido tiene prioridad, por lo que la selección efectiva es `desarrollo`.

La opción `--kubeconfig` sigue permitiendo consultar un archivo individual aunque `KUBECONFIG` contenga varias rutas:

```bash
kubectl --kubeconfig="$LAB/test.yaml" config get-contexts -o name
```

La salida debe contener únicamente `pruebas`.

## 12. Invierte el orden y observa el problema

Cambia el orden de los archivos sin ejecutar `use-context`:

```bash
export KUBECONFIG="${LAB:?}/test.yaml:$LAB/dev.yaml"
printf '%s\n' "$KUBECONFIG"
kubectl config current-context
kubectl config get-contexts -o name
kubectl config view --minify
```

Comprueba que:

- `current-context` devuelve `pruebas`.
- Los nombres `desarrollo` y `pruebas` siguen disponibles.
- El servidor seleccionado es `https://test.example.invalid:6443`.
- El usuario configurado es `alumno-test`.

La selección efectiva cambió debido al orden de lectura. Los archivos individuales conservan sus valores originales.

| Orden de lectura | Contexto efectivo |
|---|---|
| `dev.yaml:test.yaml` | `desarrollo` |
| `test.yaml:dev.yaml` | `pruebas` |

### ¿Qué sucede con nombres duplicados?

Si ambos archivos definieran un contexto llamado `desarrollo`, prevalecería la primera entrada con ese nombre. Los campos de la segunda entrada homónima no completarían la primera.

Utiliza nombres distinguibles, por ejemplo `equipo-a-dev` y `equipo-b-dev`, y comprueba siempre el servidor asociado.

## 13. Práctica de recuperación

Partes de una configuración donde `test.yaml` aparece primero y el contexto activo es `pruebas`.

### Reto

Recupera `desarrollo` modificando exclusivamente el orden de `KUBECONFIG`.

Durante el reto:

1. Conserva los dos archivos en la lista.
2. Evita utilizar `use-context`.
3. Comprueba los nombres disponibles.
4. Identifica la selección activa.
5. Demuestra qué servidor, clúster y usuario utilizaría el cliente.

Intenta resolverlo antes de consultar la solución.

<details>
<summary>Consultar solución</summary>

```bash
export KUBECONFIG="${LAB:?}/dev.yaml:$LAB/test.yaml"
kubectl config get-contexts -o name
kubectl config current-context
kubectl config view --minify
```

La primera consulta debe listar `desarrollo` y `pruebas`. La segunda debe devolver `desarrollo`. La vista reducida debe mostrar el servidor de desarrollo y sus referencias.

</details>

### Criterio de éxito

Marca cada evidencia después de comprobarla en la terminal:

- [ ] `desarrollo` aparece entre los contextos disponibles.
- [ ] `pruebas` continúa disponible.
- [ ] `kubectl config current-context` devuelve `desarrollo`.
- [ ] El contexto referencia `lab-dev`.
- [ ] El servidor es `https://dev.example.invalid:6443`.
- [ ] El usuario configurado es `alumno-dev`.
- [ ] El Namespace es `default`.
- [ ] La recuperación se realizó cambiando el orden de los archivos.

## 14. Solución de problemas

| Síntoma | Qué revisar |
|---|---|
| `kubectl: command not found` | Instalación del cliente y variable PATH. |
| El archivo no es legible | Comprueba `LAB`, la copia `base.yaml` y la ruta exportada. |
| Aparecen contextos personales | Detente y comprueba que sigues en la shell temporal y que `KUBECONFIG` apunta exclusivamente al laboratorio. |
| `current-context is not set` | Inspecciona el campo `current-context` del archivo de laboratorio seleccionado. |
| El contexto solicitado no existe | Consulta `kubectl config get-contexts -o name` y revisa la escritura exacta. |
| Solo aparece un contexto al combinar archivos | Verifica ambas rutas, el separador y que no estés utilizando `--kubeconfig` para esa consulta. |
| Cada archivo generado contiene dos contextos | Repite la extracción desde `base.yaml` utilizando `--minify` y el contexto correspondiente. |
| Aparece `pruebas` cuando esperabas `desarrollo` | Comprueba el orden de las rutas en `KUBECONFIG`. |
| El nombre es correcto pero el servidor es inesperado | Revisa las referencias del contexto, el nombre del clúster y posibles entradas duplicadas. |

## 15. Limpia el laboratorio

Realiza la limpieza dentro de la misma shell temporal que creaste al inicio.

Primero comprueba la ruta y el contenido del directorio:

```bash
printf '%s\n' "${LAB:?}"
ls "${LAB:?}"
```

Debes reconocer el directorio temporal creado anteriormente y encontrar estos archivos:

```text
base.yaml  dev.yaml  test.yaml
```

Una vez confirmada la ruta, elimina exclusivamente los tres archivos generados:

```bash
rm -- "${LAB:?}/base.yaml" \
  "$LAB/dev.yaml" "$LAB/test.yaml"
rmdir "${LAB:?}"
```

La expresión `${LAB:?}` protege frente a una variable vacía o sin definir. `rmdir` únicamente elimina el directorio si está vacío.

Si interrumpiste el laboratorio antes de generar los tres archivos, elimina únicamente los archivos temporales que sí creaste. Si el directorio contiene elementos inesperados, inspecciónalos antes de continuar.

Comprueba la limpieza y la conservación del ejemplo:

```bash
test ! -d "${LAB:?}" && echo 'Directorio temporal eliminado'
test -r kubeconfig.example && echo 'Ejemplo original disponible'
```

Resultado esperado:

```text
Directorio temporal eliminado
Ejemplo original disponible
```

Finalmente, cierra la shell hija:

```bash
exit
```

Volverás a la sesión original con sus variables anteriores. El archivo `kubeconfig.example` y tu configuración habitual permanecerán intactos.

## Referencia rápida

| Comando | Utilidad |
|---|---|
| `kubectl config get-contexts` | Lista los contextos y marca el activo. |
| `kubectl config get-contexts -o name` | Muestra únicamente los nombres disponibles. |
| `kubectl config current-context` | Consulta la selección predeterminada. |
| `kubectl config use-context desarrollo` | Guarda una nueva selección predeterminada. |
| `kubectl config view --minify` | Inspecciona las referencias de la selección efectiva. |
| `kubectl --context=pruebas config view --minify` | Inspecciona otro contexto para una sola ejecución. |
| `kubectl --kubeconfig=archivo config get-contexts` | Consulta exclusivamente el archivo indicado. |

## Preguntas de repaso

1. ¿Qué comprobarías si el contexto se llama `desarrollo`, pero su servidor apunta a producción?
2. ¿Qué ocurriría si dos archivos de `KUBECONFIG` definieran un contexto con el mismo nombre?
3. ¿Cómo inspeccionarías `pruebas` sin cambiar el contexto activo guardado?

## Documentación oficial

- [Organización del acceso a clústeres mediante kubeconfig](https://kubernetes.io/docs/concepts/configuration/organize-cluster-access-kubeconfig/)
- [Configuración del acceso a múltiples clústeres](https://kubernetes.io/docs/tasks/access-application-cluster/configure-access-multiple-clusters/)
- [Referencia de kubectl config](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_config/)
- [Referencia de kubectl config view](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_config/kubectl_config_view/)

En el siguiente episodio aprenderás a separar entornos mediante Namespaces.

## Vuelta al laboratorio

Tras cerrar la shell hija confirma el contexto original con `kubectl config current-context`. Espera laboratorio para Minikube o kind-laboratorio para kind. No uses los destinos ficticios para el siguiente episodio.
