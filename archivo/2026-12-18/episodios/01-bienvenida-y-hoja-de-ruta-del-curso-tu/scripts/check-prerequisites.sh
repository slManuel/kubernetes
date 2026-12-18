#!/usr/bin/env bash

# Script de verificación de pre-requisitos para el curso de Kubernetes (Cero a CKA)

set -euo pipefail

COLOR_RESET="\033[0m"
COLOR_GREEN="\033[32m"
COLOR_YELLOW="\033[33m"
COLOR_RED="\033[31m"
COLOR_CYAN="\033[36m"

echo -e "${COLOR_CYAN}=====================================================${COLOR_RESET}"
echo -e "${COLOR_CYAN}   Verificación de Pre-requisitos - Curso Kubernetes ${COLOR_RESET}"
echo -e "${COLOR_CYAN}=====================================================${COLOR_RESET}\n"

check_tool() {
  local tool_name="$1"
  local check_cmd="$2"
  local install_hint="$3"

  echo -n -e "Verificando ${COLOR_CYAN}${tool_name}${COLOR_RESET}... "
  if command -v "${check_cmd}" &> /dev/null; then
    local version
    version=$(${check_cmd} version 2>&1 | head -n 1 || true)
    echo -e "[${COLOR_GREEN}OK${COLOR_RESET}] Encontrado: ${version}"
  else
    echo -e "[${COLOR_YELLOW}NO INSTALADO${COLOR_RESET}]"
    echo -e "  └─> Sugerencia: ${install_hint}"
  fi
}

echo -e "${COLOR_YELLOW}1. Herramientas del Sistema y CLI:${COLOR_RESET}"
check_tool "Git" "git" "Instala git con el gestor de paquetes de tu OS (ej: apt install git / brew install git)"
check_tool "Curl" "curl" "Instala curl con el gestor de paquetes de tu OS"
check_tool "Docker" "docker" "Requerido para el Módulo 1. Visita https://docs.docker.com/get-docker/"
check_tool "Kubectl" "kubectl" "Lo instalaremos en el Episodio 03 (o instala desde https://kubernetes.io/docs/tasks/tools/)"
check_tool "Minikube" "minikube" "Lo instalaremos en el Episodio 03 (https://minikube.sigs.k8s.io/docs/start/)"

echo -e "\n${COLOR_YELLOW}2. Comprobación de Recursos de Sistema:${COLOR_RESET}"
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
  CPU_CORES=$(nproc)
  TOTAL_RAM_MB=$(free -m | awk '/^Mem:/{print $2}')
  echo -e "  • Cores CPU detectados: ${COLOR_GREEN}${CPU_CORES}${COLOR_RESET}"
  echo -e "  • Memoria RAM total: ${COLOR_GREEN}${TOTAL_RAM_MB} MB${COLOR_RESET}"
elif [[ "$OSTYPE" == "darwin"* ]]; then
  CPU_CORES=$(sysctl -n hw.ncpu)
  TOTAL_RAM_BYTES=$(sysctl -n hw.memsize)
  TOTAL_RAM_MB=$((TOTAL_RAM_BYTES / 1024 / 1024))
  echo -e "  • Cores CPU detectados: ${COLOR_GREEN}${CPU_CORES}${COLOR_RESET}"
  echo -e "  • Memoria RAM total: ${COLOR_GREEN}${TOTAL_RAM_MB} MB${COLOR_RESET}"
else
  echo -e "  • Sistema operativo detectado: ${OSTYPE} (Verifica manualmente contar con 8GB RAM y 2 CPUs)"
fi

echo -e "\n${COLOR_GREEN}¡Verificación completada! Si faltan kubectl o minikube, los instalaremos juntos en los próximos episodios.${COLOR_RESET}\n"
