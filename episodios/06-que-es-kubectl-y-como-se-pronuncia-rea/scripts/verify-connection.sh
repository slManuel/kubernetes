#!/usr/bin/env bash
set -euo pipefail

COLOR_CYAN='\033[0;36m'
COLOR_GREEN='\033[0;32m'
COLOR_RED='\033[0;31m'
COLOR_YELLOW='\033[0;33m'
COLOR_RESET='\033[0m'

echo -e "${COLOR_CYAN}=== Verificación de kubectl y Conexión al Clúster ===${COLOR_RESET}\n"

# 1. Comprobar binario de kubectl
if ! command -v kubectl &> /dev/null; then
    echo -e "${COLOR_RED}[X] Error: 'kubectl' no está instalado en el PATH.${COLOR_RESET}"
    echo -e "    Instálalo siguiendo la documentación oficial de Kubernetes."
    exit 1
fi

echo -e "${COLOR_GREEN}[✓] kubectl detectado:${COLOR_RESET}"
kubectl version --client --short 2>/dev/null || kubectl version --client

echo -e "\n${COLOR_CYAN}--- Verificando conexión con el API Server ---${COLOR_RESET}"

# 2. Intentar cluster-info
if kubectl cluster-info &> /dev/null; then
    echo -e "${COLOR_GREEN}[✓] Conexión exitosa con el clúster.${COLOR_RESET}"
    echo ""
    kubectl cluster-info
else
    echo -e "${COLOR_RED}[X] No se pudo conectar al clúster.${COLOR_RESET}"
    echo -e "${COLOR_YELLOW}Diagnóstico rápido:${COLOR_RESET}"
    echo -e "  1. ¿Está ejecutándose Minikube? Prueba: 'minikube status'"
    echo -e "  2. Si está apagado, enciéndelo con: 'minikube start'"
    echo -e "  3. Revisa tu archivo ~/.kube/config"
    exit 1
fi

echo -e "\n${COLOR_GREEN}¡Verificación completada con éxito!${COLOR_RESET}"
