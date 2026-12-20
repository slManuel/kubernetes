#!/usr/bin/env bash
# Script auxiliar para automatizar el inicio y apagado de laboratorios locales $0.

set -e

ACTION="${1:-help}"
CLUSTER_NAME="estudio-k8s"
PROFILE_NAME="dev"

case "$ACTION" in
  start-kind)
    echo "[+] Creando clúster multi-nodo local con Kind..."
    kind create cluster --config kind-config.yaml --name "$CLUSTER_NAME"
    kubectl get nodes -o wide
    ;;
  stop-kind)
    echo "[-] Eliminando clúster Kind '$CLUSTER_NAME'..."
    kind delete cluster --name "$CLUSTER_NAME"
    ;;
  start-minikube)
    echo "[+] Iniciando perfil '$PROFILE_NAME' en Minikube..."
    minikube start -p "$PROFILE_NAME" --memory=2048 --cpus=2
    minikube profile list
    ;;
  stop-minikube)
    echo "[-] Deteniendo perfil '$PROFILE_NAME' de Minikube..."
    minikube stop -p "$PROFILE_NAME"
    ;;
  status)
    echo "=== Estado de Minikube ==="
    minikube profile list || echo "Minikube no está configurado."
    echo ""
    echo "=== Estado de Kind ==="
    kind get clusters || echo "No hay clústeres de Kind activos."
    ;;
  stop-all)
    echo "[!] Limpiando todos los recursos locales..."
    kind delete cluster --name "$CLUSTER_NAME" 2>/dev/null || true
    minikube stop -p "$PROFILE_NAME" 2>/dev/null || true
    echo "[✔] Todos los clústeres locales han sido detenidos. RAM liberada."
    ;;
  *)
    echo "Uso: $0 {start-kind|stop-kind|start-minikube|stop-minikube|status|stop-all}"
    exit 1
    ;;
esac
