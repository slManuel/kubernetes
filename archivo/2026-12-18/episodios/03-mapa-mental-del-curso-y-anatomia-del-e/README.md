# Episodio 03: Mapa Mental del Clúster y Anatomía del Examen CKA

¡Bienvenido al Episodio 3 del Curso de Kubernetes! En esta lección combinamos la visión arquitectónica de un clúster con los requisitos del examen oficial **CKA (Certified Kubernetes Administrator)** de la CNCF.

---

## 🎯 Objetivos de la Lección
1. Comprender la división entre **Control Plane** (cerebro) y **Worker Nodes** (fuerza de trabajo).
2. Conocer la ficha técnica del examen oficial **CKA** (duración, puntaje de aprobación, formato y dominios).
3. Practicar comandos iniciales de inspección (`kubectl get nodes`, `kubectl get pods -n kube-system`) para verificar la salud del clúster.
4. Desplegar cargas de trabajo simuladas (`api-pagos` y `frontend-web`) y observar su distribución en los nodos.

---

## 📋 Ficha Técnica del Examen CKA

| Parámetro | Detalle Oficial |
| :--- | :--- |
| **Código del Examen** | CKA (Certified Kubernetes Administrator) |
| **Organización** | Cloud Native Computing Foundation (CNCF) & Linux Foundation |
| **Formato** | 100% Práctico (sin opción múltiple), 17-20 tareas en consola Linux real |
| **Duración**