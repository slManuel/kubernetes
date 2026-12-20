#!/usr/bin/env bash
set -e

CYAN='\033[0;36m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m'

echo -e "${CYAN}=====================================================${NC}"
echo -e "${YELLOW}   Glosario Visual K8s - Inspección en Terminal     ${NC}"
echo -e "${CYAN}=====================================================${NC}"

echo -e "\n${GREEN}[1/7] Inspeccionando Namespace (Zona delimitada)${NC}"
kubectl get ns puerto-app

echo -e "\n${GREEN}[2/7] Inspeccionando Nodes (Muelles / Infraestructura)${NC}"
kubectl get nodes -o wide

echo -e "\n${GREEN}[3/7] Inspeccionando ConfigMap & Secret (Configuración y Seguridad)${NC}"
kubectl get configmap app-config -n puerto-app
kubectl get secret app-secret -n puerto-app

echo -e "\n${GREEN}[4/7] Inspeccionando Deployment & ReplicaSet (Jefe de operaciones y Supervisor)${NC}"
kubectl get deployment -n puerto-app
kubectl get replicaset -n puerto-app

echo -e "\n${GREEN}[5/7] Inspeccionando Pods (Unidad Mínima / Grúa con Contenedor)${NC}"
kubectl get pods -n puerto-app -o wide

echo -e "\n${GREEN}[6/7] Inspeccionando Service (Ventanilla única de red)${NC}"
kubectl get svc api-puerto-svc -n puerto-app

echo -e "\n${GREEN}[7/7] Inspeccionando Ingress, PVC y ServiceAccount${NC}"
kubectl get ingress -n puerto-app
kubectl get pvc -n puerto-app
kubectl get sa operario-sa -n puerto-app

echo -e "\n${CYAN}=====================================================${NC}"
echo -e "${YELLOW}¡Inspección completa! Los 15 términos están validados.${NC}"
echo -e "${CYAN}=====================================================${NC}"
