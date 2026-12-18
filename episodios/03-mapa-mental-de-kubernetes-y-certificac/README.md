# Episodio 3 · Mapa del curso y certificaciones

**Objetivo.** Ubica tu meta en los 15 módulos y 147 episodios. Para esta actividad solo necesitas el navegador y una libreta.

1. Abre el [temario](../../README.md) y localiza el módulo 7, dedicado a la administración de clústeres.
2. Compara un fallo de configuración de una aplicación con un nodo que deja de responder. ¿Qué comprobarías primero en cada caso?
3. Consulta la [guía CKAD y CKA](./docs/guia-certificacion-cka-ckad.md) y elige una práctica para cada perfil.
4. Guarda dos evidencias en tu libreta. Para la aplicación, describe qué evento o registro consultarías. Para el nodo, explica cómo verificarías su estado.

**Comprobación opcional.** Desde esta carpeta ejecuta `bash scripts/verificar-ruta.sh` en una terminal con Bash. Debe reconocer los 15 módulos. No modifica el clúster ni requiere una cuenta de nube.

## Mapa de aprendizaje

```mermaid
flowchart TD
    M1["1. Puerta de Entrada a Kubernetes desde Cero"]
    M2["2. Contenedores, kubectl, Namespaces y Ciclo de Vida de los Pods"]
    M1 --> M2
    M3["3. Arquitectura Interna, Reconciliación y Scheduling"]
    M2 --> M3
    M4["4. Workloads, Configuración, Recursos y Despliegues Seguros"]
    M3 --> M4
    M5["5. Redes de Kubernetes, Services, Gateway API, DNS y HTTPS"]
    M4 --> M5
    M6["6. Almacenamiento Persistente, StatefulSets y Recuperación de Datos"]
    M5 --> M6
    M7["7. Administración Profesional de Clústeres con kubeadm, Alta Disponibilidad y etcd"]
    M6 --> M7
    M8["8. Kustomize, Helm, GitOps, CI/CD y Desarrollo de Operadores"]
    M7 --> M8
    M9["9. Observabilidad, Rendimiento, Autoscaling y Diagnóstico de Producción"]
    M8 --> M9
    M10["10. Seguridad de Kubernetes, Zero Trust, Secretos y Políticas de Admisión"]
    M9 --> M10
    M11["11. Kubernetes Gestionado con Terraform, AWS EKS y Google GKE"]
    M10 --> M11
    M12["12. FinOps, Karpenter, Service Mesh y Entrega Progresiva con Istio"]
    M11 --> M12
    M13["13. Disaster Recovery, Alta Disponibilidad Multiclúster y Gobierno de Flotas"]
    M12 --> M13
    M14["14. Proyecto Integrador Profesional de Portfolio y Operación SRE"]
    M13 --> M14
    M15["15. Preparación Oficial CKAD y CKA, Simulacros Independientes y Cierre Profesional"]
    M14 --> M15
    M15 --> CKAD["CKAD · Desarrollo de aplicaciones"]
    M15 --> CKA["CKA · Administración de clústeres"]
```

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
