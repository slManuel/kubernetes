#!/usr/bin/env bash
set -euo pipefail

COLOR_CYAN='\033[0;36m'
COLOR_YELLOW='\033[0;33m'
COLOR_RED='\033[0;31m'
COLOR_GREEN='\033[0;32m'
COLOR_RESET='\033[0m'

echo -e "${COLOR_CYAN}=== Demostración: Error localhost:8080 vs Conexión Correcta ===${COLOR_RESET}\n"

echo -e "${COLOR_YELLOW}1. Simulando ausencia de archivo KUBECONFIG...${COLOR_RESET}"
echo "Comando: KUBECONFIG=/dev/null kubectl cluster-info"
echo "--------------------------------------------------"

# Capturar el error esperado sin detener el script
set +e
ERROR_OUTPUT=$(KUBECONFIG=/dev/null kubectl cluster-info 2>&1)
set -e

echo -e "${COLOR_RED}${ERROR_OUTPUT}${COLOR_RESET}"
echo "--------------------------------------------------"
echo -e "Explicación: Al no tener kubeconfig válido, kubectl intenta conectar por defecto a http://localhost:8080 y la conexión es rechazada.\n"

echo -e "${COLOR_GREEN}2. Ejecutando comando con la configuración por defecto (~/.kube/config)...${COLOR_RESET}"
echo "Comando: kubectl cluster-info"
echo "--------------------------------------------------"

if kubectl cluster-info; then
    echo "--------------------------------------------------"
    echo -e "${COLOR_GREEN}[✓] ¡Conexión restablecida correctamente!${COLOR_RESET}"
else
    echo -e "${COLOR_RED}[X] Tu clúster no está activo. Ejecuta 'minikube start' para corregirlo.${COLOR_RESET}"
fi
