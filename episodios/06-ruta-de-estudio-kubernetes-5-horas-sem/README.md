# Episodio 6: Ruta de Estudio Kubernetes (5 Horas/Semana y Clúster Local a $0 USD)

Material oficial del **Módulo 1 · Episodio 6** del curso de Kubernetes en [slManuel/kubernetes](https://github.com/slManuel/kubernetes).

Carpeta del episodio: `episodios/06-ruta-de-estudio-kubernetes-5-horas-sem`

---

## 🎯 Objetivos

Diseñar un sistema sostenible para dominar Kubernetes dedicando **5 horas semanales** con **$0 USD en infraestructura en la nube**, combinando:

1. **Estrategia financiera $0**: Practicar en entorno local gratuito y reservar el presupuesto real únicamente para la certificación oficial.
2. **Motor local (Minikube)**: Levantar y verificar un clúster real de Kubernetes de un solo nodo sobre Docker.
3. **Calendario de 5 horas/semana**: Evitar el agotamiento de sesiones maratónicas de fin de semana.
4. **Ruta progresiva por módulos**: Seguir el repositorio oficial paso a paso.
5. **Escudo anti-facturas (Free Tier)**: Apagar recursos al terminar cada sesión y evitar gastos inesperados en la nube.

---

## 💰 Estrategia $0 vs. Certificación Oficial

Entrenar en la nube pagando servidores diarios equivale a rentar un avión real cada tarde en lugar de usar un simulador gratuito.

- **Laboratorio diario**: `$0 USD/hora` usando Docker + Minikube en tu equipo.
- **Certificación oficial (CKA / CKAD)**:
  - [Consulta la tarifa y las condiciones vigentes de CKA y CKAD](https://docs.linuxfoundation.org/tc-docs/certification/faq-cka-ckad-cks)
  - Incluye **1 reintento gratuito (1 Free Retake)** válido por **12 meses**
  - Vigencia de la certificación: **2 años**

---

## 💻 Requisitos del Motor Local (Minikube)

Antes de comenzar, debes tener instalado **Docker Desktop** y **`kubectl`** (del episodio anterior) funcionando correctamente.

Requisitos mínimos oficiales para un clúster Minikube de un solo nodo:

| Recurso | Mínimo requerido |
| :--- | :--- |
| **CPU** | 2 CPUs |
| **Memoria RAM libre** | 2 GB |
| **Espacio en disco** | 20 GB |
| **Driver** | Docker (Docker Desktop / Docker Engine) |

Verifica las herramientas instaladas:

```bash
docker --version
kubectl version --client
minikube version
```

---

## 🚀 Paso a Paso en Terminal

### 1. Encender tu clúster local

Inicia tu sesión de estudio creando/arrancando tu clúster de un solo nodo:

```bash
minikube start
```

### 2. Verificar el estado del clúster

Confirma que el plano de control (`control-plane`) y `kubelet` estén corriendo:

```bash
minikube status
```

Salida esperada:

```text
minikube
type: Control Plane
host: Running
kubelet: Running
apiserver: Running
kubeconfig: Configured
```

### 3. Comprobar Pods del sistema e información del clúster

Lista todos los Pods en todos los namespaces y verifica la conexión de `kubectl`:

```bash
kubectl get po -A
kubectl cluster-info
```

**Verificación esperada:**
- En `kubectl get po -A`, los Pods del sistema (en el namespace `kube-system`, como `coredns`, `etcd-minikube`, `kube-apiserver-minikube`, `kube-controller-manager-minikube`, `kube-proxy`, `kube-scheduler-minikube`, `storage-provisioner`) deben aparecer con estado `Running`.
- En `kubectl cluster-info`, debe mostrarse que `Kubernetes control plane is running at https://...`.

### 4. Terminar tu sesión: `stop` vs. `delete`

Nunca dejes el clúster consumiendo CPU y RAM cuando termines de estudiar:

- **Estacionar y apagar el motor (`minikube stop`)**: Detiene el clúster, libera CPU y RAM, pero conserva tu configuración y estado para la siguiente sesión.

```bash
minikube stop
```

- **Reciclar el vehículo (`minikube delete`)**: Elimina por completo el clúster y libera todo el espacio en disco. Úsalo cuando algún experimento rompa tu laboratorio o quieras empezar con un entorno limpio.

```bash
minikube delete
```

---

## 🛠️ Script auxiliar de verificación

En este directorio cuentas con [scripts/check-lab.sh](scripts/check-lab.sh) para automatizar el chequeo rápido de requisitos y estado del clúster:

```bash
chmod +x scripts/check-lab.sh
./scripts/check-lab.sh
```

---

## 📅 Plantilla de Calendario y Escudo Free Tier

Consulta el archivo [calendario-5h-semanales.md](calendario-5h-semanales.md) para organizar tus 5 horas de estudio semanales y aplicar las reglas del escudo anti-facturas.


## Plan semanal para los quince módulos

Abre [el calendario semanal](./calendario-5h-semanales.md). Reparte cinco horas en sesiones cortas, elige una práctica de la tabla y anota la prueba que demuestra que la resolviste. En el episodio 7 comprobarás la conexión con el clúster antes de iniciar el módulo 2.

| Módulo | Episodios | Evidencia de aprendizaje |
|---|---|---|
| 1. Puerta de Entrada a Kubernetes desde Cero | 1–7 | Verifica que tu nodo local esté listo. |
| 2. Contenedores, kubectl, Namespaces y Ciclo de Vida de los Pods | 8–20 | Identifica qué contenedor falló y consulta sus registros. |
| 3. Arquitectura Interna, Reconciliación y Scheduling | 21–28 | Explica por qué un Pod no se asigna a un nodo. |
| 4. Workloads, Configuración, Recursos y Despliegues Seguros | 29–40 | Despliega una nueva versión y practica un rollback. |
| 5. Redes de Kubernetes, Services, Gateway API, DNS y HTTPS | 41–51 | Prueba el acceso a dos servicios mediante HTTPS. |
| 6. Almacenamiento Persistente, StatefulSets y Recuperación de Datos | 52–60 | Reemplaza un Pod y verifica que conserve los datos. |
| 7. Administración Profesional de Clústeres con kubeadm, Alta Disponibilidad y etcd | 61–72 | Ensaya la restauración de etcd en un clúster de laboratorio. |
| 8. Kustomize, Helm, GitOps, CI/CD y Desarrollo de Operadores | 73–82 | Reproduce una entrega con GitOps y comprueba el estado real. |
| 9. Observabilidad, Rendimiento, Autoscaling y Diagnóstico de Producción | 83–96 | Relaciona la latencia de la tienda con métricas y trazas. |
| 10. Seguridad de Kubernetes, Zero Trust, Secretos y Políticas de Admisión | 97–107 | Prueba un acceso permitido y otro denegado. |
| 11. Kubernetes Gestionado con Terraform, AWS EKS y Google GKE | 108–113 | Compara EKS y GKE y elimina los recursos de prueba. |
| 12. FinOps, Karpenter, Service Mesh y Entrega Progresiva con Istio | 114–123 | Mide el consumo y comprueba la distribución del tráfico. |
| 13. Disaster Recovery, Alta Disponibilidad Multiclúster y Gobierno de Flotas | 124–132 | Mide el tiempo de recuperación de una copia aislada. |
| 14. Proyecto Integrador Profesional de Portfolio y Operación SRE | 133–139 | Documenta un incidente de la tienda y su solución. |
| 15. Preparación Oficial CKAD y CKA, Simulacros Independientes y Cierre Profesional | 140–147 | Resuelve por separado los simulacros de desarrollo y administración. |
