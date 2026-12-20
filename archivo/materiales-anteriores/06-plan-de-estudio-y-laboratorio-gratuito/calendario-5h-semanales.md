# Calendario de Estudio (5 Horas/Semana) y Escudo Free Tier

En lugar de intentar estudiar 6 horas seguidas un domingo y abandonar por agotamiento, distribuye **5 horas semanales** en bloques cortos y consistentes.

---

## 🗓️ Distribución Recomendada (5 Horas/Semana)

| Día | Duración | Actividad | Comandos clave |
| :--- | :--- | :--- | :--- |
| **Lunes** | 1 hora | Ver episodio / teoría y notas técnicas | `minikube start` |
| **Miércoles** | 1.5 horas | Práctica guiada en clúster local | `minikube status`, `kubectl get po -A` |
| **Viernes** | 1.5 horas | Experimentos libres y depuración | `kubectl cluster-info`, `minikube stop` |
| **Sábado** | 1 hora | Repaso semanal, limpieza y registro de avances | `minikube delete` (si hace falta reiniciar limpio) |

> **Regla de oro:** Al finalizar cada bloque, ejecuta siempre `minikube stop` para liberar tu CPU y RAM.

---

## 🛡️ Escudo Anti-Facturas (Reglas Free Tier & $0 USD)

1. **Prioridad local por defecto**: El 100% de tus fundamentos (Pods, Deployments, Services, ConfigMaps, troubleshooting básico) se practican en Minikube a **$0 USD**.
2. **Cero clústeres olvidados**: Si llegas a probar un servicio administrado en la nube en módulos avanzados, nunca dejes nodos encendidos al cerrar tu sesión.
3. **Separación de presupuesto**: No gastes en servidores diarios; reserva tu presupuesto para tu meta de certificación oficial (**CKA / CKAD**).
4. **Checklist de cierre de sesión**:
   - [ ] Guardé mis cambios y notas del episodio.
   - [ ] Ejecuté `minikube stop` (o `minikube delete` si rompí el entorno de pruebas).
   - [ ] Confirmé con `minikube status` que `host` y `kubelet` están detenidos (`Stopped`).
