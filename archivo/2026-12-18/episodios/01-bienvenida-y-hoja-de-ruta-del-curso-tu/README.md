# Episodio 01: Bienvenida y Hoja de Ruta del Curso: Tu Camino de Cero a CKA

¡Bienvenido al **Curso Práctico de Kubernetes: De Cero a CKA** en ManolitoAprende!

Este repositorio contiene la estructura inicial, la hoja de ruta detallada del curso y el script de verificación de requisitos previos para poner a punto tu entorno de trabajo antes de iniciar con los laboratorios técnicos.

---

## 🎯 Objetivos del Episodio

1. Comprender la necesidad de un orquestador de contenedores como Kubernetes.
2. Conocer la analogía fundamental del **Puerto Marítimo de Mercancías** vs. **Control Plane**.
3. Revisar la hoja de ruta completa diseñada para prepararte tanto para entornos de producción reales como para la certificación **CKA (Certified Kubernetes Administrator)**.
4. Comprobar las herramientas requeridas en tu sistema local.

---

## 📋 Requisitos del Sistema

Para completar los laboratorios prácticos de este curso, recomendamos contar con:

- **Sistema Operativo:** Linux (Ubuntu 22.04+), macOS (macOS 12+), o Windows 11 con WSL2 (Ubuntu).
- **CPU:** Mínimo 2 núcleos (4 recomendados).
- **Memoria RAM:** Mínimo 8 GB (16 GB recomendados).
- **Espacio en Disco:** Mínimo 20 GB libres.
- **Conexión a Internet** estable para descarga de imágenes de contenedores.

---

## 🚀 Verificación de Entorno Local

Antes de avanzar al Módulo 1 (instalación de Minikube y primeras herramientas), ejecuta nuestro script de verificación para validar la presencia de las CLI esenciales en tu sistema:

```bash
chmod +x scripts/check-prerequisites.sh
./scripts/check-prerequisites.sh
```

Si alguna herramienta aún no está instalada, no te preocupes: en el **Episodio 02** las instalaremos paso a paso.

---

## 📁 Estructura de Archivos del Episodio

```text
.
├── README.md                          # Este archivo de bienvenida e instrucciones
├── ROADMAP.md                         # Hoja de ruta completa del curso y desglose CKA
└── scripts/
    └── check-prerequisites.sh         # Script Bash para verificar herramientas necesarias
```

---

## 💬 Participación en la Comunidad

Responde a estas 3 preguntas en la sección de comentarios del video o en el foro del repositorio:
1. ¿Cuál es tu experiencia actual con Docker y contenedores?
2. ¿Cuál es tu objetivo principal con Kubernetes (trabajo actual, migración, búsqueda de empleo)?
3. ¿Tienes planeado presentar el examen de certificación CKA a corto/medio plazo?

¡Nos vemos en el próximo episodio!