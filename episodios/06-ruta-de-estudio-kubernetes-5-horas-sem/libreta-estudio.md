# Libreta de estudio — Laboratorio local de Kubernetes

**ManolitoAprende · Episodio 6**

[Elige tu ruta en la guía](README.md). Comprueba el contexto antes de consultar la API. Con Minikube se espera `laboratorio` y con kind se espera `kind-laboratorio`. Si no coincide, detente. En Minikube puedes pausar el perfil laboratorio y reanudarlo después. En kind conserva el clúster laboratorio para la siguiente sesión.

Utiliza esta libreta para conservar las evidencias de cada sesión. Duplica la plantilla de registro cuando necesites una nueva entrada.

## 1. Pregunta de la semana

> ¿Cómo puedo comprobar que mi laboratorio local de Kubernetes funciona?

## 2. Registro de sesión

- Fecha: ________________________________________________
- Día de estudio: ________________________________________
- Duración real: _________________________________________
- Sistema operativo: _____________________________________
- Herramientas utilizadas: _______________________________
- Herramienta y nombre del laboratorio __________________
- Contexto de kubectl utilizado: _________________________

### Objetivo

¿Qué quería conseguir al comenzar esta sesión?

____________________________________________________________

____________________________________________________________

### Acción

¿Qué comandos ejecuté y en qué orden?

```text

```

### Resultado

¿Qué ocurrió realmente? Copia las líneas relevantes de la terminal.

```text

```

### Pendiente

¿Qué necesito investigar, corregir o repetir durante la siguiente sesión?

____________________________________________________________

____________________________________________________________

### Cierre de sesión

- [ ] He registrado el contexto verificado.
- [ ] He anotado si el entorno está activo o pausado.

Salida observada:

```text

```

## 3. Evidencias del laboratorio

Completa la columna de resultados con tus propias observaciones. Los valores esperados sirven como referencia.

| Comprobación | Comando | Resultado esperado | Resultado observado |
|---|---|---|---|
| Minikube | `minikube status -p laboratorio` | Perfil laboratorio | |
| Solo si está detenido | `minikube start -p laboratorio` | Perfil activo | |
| kind | `kind get clusters` | Incluye laboratorio | |
| Contexto | `kubectl config current-context` | laboratorio o kind-laboratorio según la ruta | |
| API | `kubectl cluster-info` | Dirección del plano de control | |
| Nodos | `kubectl get nodes` | Todos Ready | |
| Pausa opcional solo en Minikube | `minikube stop -p laboratorio` | Perfil detenido | |
| Continuación en kind | `kind get clusters` | Conserva laboratorio | |

Completa solo tu ruta y las filas comunes. Si necesitas el laboratorio en la siguiente práctica, comprueba su disponibilidad antes de continuar.

## 4. Registro de errores

Completa este apartado únicamente si encuentras un problema. Conserva el mensaje exacto en tu registro privado y elimina datos sensibles antes de compartirlo.

- Fecha y hora: __________________________________________
- Paso del README: _______________________________________
- Acción que estaba realizando: __________________________
- Estado de Docker: ______________________________________
- Estado del laboratorio __________________________

### Comando que produjo el error

```text

```

### Mensaje completo de error

```text

```

### Resultado que esperaba

____________________________________________________________

### Comprobaciones realizadas

- [ ] Revisé que Docker estuviera funcionando.
- [ ] Consulté el estado de mi ruta.
- [ ] Comprobé el contexto esperado.
- [ ] Esperé a que los componentes estuvieran activos.
- [ ] Repetí la consulta al contexto local.
- [ ] Registré el resultado del nuevo intento.

### Causa identificada, si pude confirmarla

____________________________________________________________

### Solución aplicada

____________________________________________________________

### Evidencia posterior a la solución

```text

```

### Estado de la incidencia

- [ ] Resuelta y verificada.
- [ ] Pendiente de investigación.

**Próximo paso concreto:**

____________________________________________________________

## 5. Ejemplo de registro satisfactorio

Este ejemplo es ilustrativo. Sustitúyelo por tus propios resultados en la plantilla anterior.

| Campo | Ejemplo |
|---|---|
| Objetivo | Comprobar el laboratorio local. |
| Acción | `kubectl cluster-info` tras comprobar el contexto |
| Resultado | API accesible. La terminal mostró la dirección HTTPS del plano de control. |
| Pendiente | Repetir el ejercicio sin consultar el README. |
| Cierre | Laboratorio conservado para otra sesión. |

### Ejemplo de evidencia de comunicación

```text
Kubernetes control plane is running at https://127.0.0.1:32769
```

La dirección y el puerto pueden variar según el entorno.

## 6. Explicación con mis propias palabras

### ¿Qué función cumple Docker en este laboratorio?

____________________________________________________________

### ¿Qué administra mi herramienta local?

____________________________________________________________

### ¿Qué comprueba el comando de estado de mi ruta?

____________________________________________________________

### ¿Qué demuestra una respuesta satisfactoria de `kubectl cluster-info`?

____________________________________________________________

### ¿Qué contexto espero y cómo evito operar en otro entorno?

____________________________________________________________

### ¿Qué comprobaría si aparece `connection refused`?

____________________________________________________________

### ¿Qué recursos de mi computadora utiliza el laboratorio?

____________________________________________________________

### ¿Por qué esta práctica evita gastos de infraestructura cloud?

____________________________________________________________

## 7. Evaluación del reto semanal

| Habilidad | Con guía | Sin guía | Pendiente |
|---|:---:|:---:|:---:|
| Preparar Docker | [ ] | [ ] | [ ] |
| Consultar el estado inicial | [ ] | [ ] | [ ] |
| Verificar el contexto | [ ] | [ ] | [ ] |
| Reconocer los componentes activos | [ ] | [ ] | [ ] |
| Consultar la API local | [ ] | [ ] | [ ] |
| Interpretar la respuesta | [ ] | [ ] | [ ] |
| Registrar el estado final | [ ] | [ ] | [ ] |
| Explicar cómo retomar la práctica | [ ] | [ ] | [ ] |
| Registrar resultados | [ ] | [ ] | [ ] |

**Resultado de la semana:**

- [ ] Completé el ciclo sin consultar la guía.
- [ ] Puedo explicar cada comprobación a otra persona.
- [ ] Conservé el entorno y documenté el resultado.
- [ ] No creé infraestructura en la nube.

**Lo más importante que aprendí:**

____________________________________________________________

**Primera acción de mi próxima sesión:**

____________________________________________________________
