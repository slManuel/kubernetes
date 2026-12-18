# Episodio 3: Mapa Mental del Curso y Desglose Oficial CKA / CKAD

¡Bienvenido al Episodio 3! En este capítulo desglosamos la ruta completa del curso y comparamos las dos certificaciones oficiales más importantes de la **Cloud Native Computing Foundation (CNCF)** y la **Linux Foundation**: **CKAD** (Certified Kubernetes Application Developer) y **CKA** (Certified Kubernetes Administrator).

---

## 📊 Ficha Técnica de las Certificaciones

| Característica | CKAD (Developer) | CKA (Administrator) |
| :--- | :--- | :--- |
| **Enfoque** | Diseño, construcción y despliegue de Apps | Arquitectura, instalación, mantenimiento y troubleshooting de clústeres |
| **Duración** | 2 horas | 2 horas |
| **Puntaje de Aprobación** | **66%** | **66%** |
| **Formato** | 100% Práctico en Terminal Linux (15-20 tareas) | 100% Práctico en Terminal Linux (15-20 tareas) |
| **Costo Base** | ~$395 - $445 USD (Incluye 1 retake gratuito) | ~$395 - $445 USD (Incluye 1 retake gratuito) |
| **Validez** | 2 años | 2 años |

---

## 🗺️ Desglose de Dominios Oficiales

### CKAD (Certified Kubernetes Application Developer)
1. **Application Design and Build (20%)**
2. **Application Deployment (20%)**
3. **Application Observability and Maintenance (15%)**
4. **Application Environment, Configuration and Security (25%)**
5. **Services and Networking (20%)**

### CKA (Certified Kubernetes Administrator)
1. **Storage (10%)**
2. **Troubleshooting (30%)**
3. **Workloads & Scheduling (15%)**
4. **Cluster Architecture, Installation & Configuration (25%)**
5. **Services & Networking (20%)**

---

## 🚀 Archivos Incluidos en este Laboratorio

1. `domains.json`: Estructura JSON con el detalle completo de los temas de evaluación oficial CKA y CKAD.
2. `verify_env.sh`: Script en Bash para validar que tu entorno local (kubectl, minikube/kind, aliases, vimrc) está optimizado para estudiar y simular el examen.
3. `quiz_ckad_cka.py`: Herramienta CLI interactiva en Python para autoevaluar tu conocimiento sobre los parámetros y comandos del examen.

---

## 🧰 Instrucciones de Uso

### 1. Comprobar la Configuración del Entorno de Estudio
Ejecuta el script de verificación para asegurarte de tener las herramientas mínimas y la configuración de velocidad de comandos recomendada para el examen:

```bash
chmod +x verify_env.sh
./verify