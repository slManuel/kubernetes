#!/usr/bin/env bash

# Script de verificación de herramientas locales para Kubernetes
# ManolitoAprende - Curso de Kubernetes

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "=================================================="
echo "  Verificación de Entorno - Kubernetes desde Cero "
echo "=================================================="
echo ""

check_tool() {
  local tool_name=$1
  local command_check=$2

  if command -v "$command_check" &> /dev/null; then
    echo -e "[${GREEN}OK${NC}] $tool_name está instalado: $($command_check --version 2>&1 | head -n 1)"
    return 0
  else
    echo -e "[${RED}FALTA${NC}] $tool_name NO está instalado."
    return 1
  fi
}

# 1. Docker
check_tool "Docker CLI" "docker"

# 2. kubectl
check_tool "kubectl" "kubectl"

# 3. Minikube o Kind
if command -v minikube &> /dev/null; then
  echo -e "[${GREEN}OK${NC}] Minikube detectado: $(minikube version --short 2>&1)"
elif command -v kind &> /dev/null; then
  echo -e "[${GREEN}OK${NC}] Kind detectado: $(kind --version 2>&1)"
else
  echo -e "[${YELLOW}INFO${NC}] No se detectó Minikube ni Kind. Necesitarás uno de ellos o Docker Desktop Kubernetes para los siguientes episodios."
fi

echo ""
echo "=================================================="
echo "Verificación completada. ¡Nos vemos en el Episodio 2!"
echo "=================================================="
