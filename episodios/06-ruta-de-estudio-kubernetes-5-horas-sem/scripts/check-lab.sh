#!/usr/bin/env bash
set -euo pipefail

echo "=== 1. Verificando herramientas base (Docker, kubectl, Minikube) ==="
for cmd in docker kubectl minikube; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "[ERROR] No se encontró '$cmd' en el PATH. Instálalo antes de continuar."
    exit 1
  fi
done

docker --version
kubectl version --client
minikube version

echo ""
echo "=== 2. Verificando estado de Minikube ==="
if ! minikube status; then
  echo ""
  echo "[AVISO] El clúster no está corriendo. Ejecuta: minikube start"
  exit 1
fi

echo ""
echo "=== 3. Verificando cluster-info ==="
kubectl cluster-info

echo ""
echo "=== 4. Listando Pods del sistema (kubectl get po -A) ==="
kubectl get po -A

echo ""
echo "[OK] Laboratorio local gratuito listo para estudiar."
