# Libreta de estudio — Laboratorio local de Kubernetes

**ManolitoAprende · Episodio 6**

Utiliza esta libreta para conservar las evidencias de cada sesión. Duplica la plantilla de registro cuando necesites una nueva entrada.

## 1. Pregunta de la semana

> ¿Cómo puedo comprobar que mi laboratorio local de Kubernetes funciona?

## 2. Registro de sesión

- Fecha: ________________________________________________
- Día de estudio: ________________________________________
- Duración real: _________________________________________
- Sistema operativo: _____________________________________
- Herramientas utilizadas: _______________________________
- Perfil de Minikube utilizado: __________________________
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

### Confirmación de apagado

- [ ] Ejecuté la detención del laboratorio.
- [ ] Comprobé que el host aparece detenido.

Salida observada:

```text

```

## 3. Evidencias del laboratorio

Completa la columna de resultados con tus propias observaciones. Los valores esperados sirven como referencia.

| Comprobación | Comando | Resultado esperado | Resultado observado |
|---|---|---|---|
| Estado inicial | `minikube status` | Estado actual del perfil | |
| Arranque, si corresponde | `minikube start` | Arranque finalizado correctamente | |
| Estado del host | `minikube status` | `host: Running` | |
| Estado del kubelet | `minikube status` | `kubelet: Running` | |
| Estado de la API | `minikube status` | `apiserver: Running` | |
| Comunicación con Kubernetes | `kubectl cluster-info --context=minikube` | Dirección HTTPS del plano de control | |
| Detención | `minikube stop` | Operación finalizada correctamente | |
| Verificación final | `minikube status` | `host: Stopped` | |

Si el laboratorio ya estaba activo al comenzar, registra el arranque como no aplicable en esa sesión. En el reto final, comienza con el laboratorio detenido para demostrar el ciclo completo.

## 4. Registro de errores

Completa este apartado únicamente si encuentras un problema. Conserva el mensaje exacto en tu registro privado y elimina datos sensibles antes de compartirlo.

- Fecha y hora: __________________________________________
- Paso del README: _______________________________________
- Acción que estaba realizando: __________________________
- Estado de Docker: ______________________________________
- Estado observado en Minikube: __________________________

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
- [ ] Consulté el estado de Minikube.
- [ ] Inicié el laboratorio si estaba detenido.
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
| Acción | `kubectl cluster-info --context=minikube` |
| Resultado | API accesible. La terminal mostró la dirección HTTPS del plano de control. |
| Pendiente | Repetir el ejercicio sin consultar el README. |
| Apagado | Confirmado mediante `host: Stopped`. |

### Ejemplo de evidencia de comunicación

```text
Kubernetes control plane is running at https://127.0.0.1:32769
```

La dirección y el puerto pueden variar según el entorno.

### Ejemplo de evidencia de apagado

```text
minikube
type: Control Plane
host: Stopped
```

## 6. Explicación con mis propias palabras

### ¿Qué función cumple Docker en este laboratorio?

____________________________________________________________

### ¿Qué administra Minikube?

____________________________________________________________

### ¿Qué demuestra el comando `minikube status`?

____________________________________________________________

### ¿Qué demuestra una respuesta satisfactoria de `kubectl cluster-info --context=minikube`?

____________________________________________________________

### ¿Por qué utilizo `--context=minikube`?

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
| Iniciar Minikube | [ ] | [ ] | [ ] |
| Reconocer los componentes activos | [ ] | [ ] | [ ] |
| Consultar la API local | [ ] | [ ] | [ ] |
| Interpretar la respuesta | [ ] | [ ] | [ ] |
| Detener el laboratorio | [ ] | [ ] | [ ] |
| Confirmar el apagado | [ ] | [ ] | [ ] |
| Registrar resultados | [ ] | [ ] | [ ] |

**Resultado de la semana:**

- [ ] Completé el ciclo sin consultar la guía.
- [ ] Puedo explicar cada comprobación a otra persona.
- [ ] Dejé el laboratorio detenido y documentado.
- [ ] No creé infraestructura en la nube.

**Lo más importante que aprendí:**

____________________________________________________________

**Primera acción de mi próxima sesión:**

____________________________________________________________
