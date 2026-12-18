#!/usr/bin/env bash
set -e

echo "=================================================="
echo " 🚢 Verificación del Glosario Visual de Kubernetes"
echo "=================================================="

echo -e "
[1/5] Verificando Nodos del Cluster (Cluster & Nodes)..."
kubectl get nodes

echo -e "
[2/5] Verificando Pods individuales (Pod & Container)..."
kubectl get pods -l episodio=04

echo -e "
[3/5] Verificando Deployment y ReplicaSet (Deployment & ReplicaSet)..."
kubectl get deployment nginx-deployment-visual
kubectl get replicaset -l app=nginx-visual

echo -e "
[4/5] Verificando Service y asignación de endpoints (Service & Kube-Proxy)..."
kubectl get service nginx-service
kubectl get endpoints nginx-service

echo -e "
[5/5] Comprobando salud de los contenedores mediante Kubelet..."
READY_PODS=$(kubectl get deployment nginx-deployment-visual -o jsonpath='{.status.readyReplicas}')
DESIRED_PODS=$(kubectl get deployment nginx-deployment-visual -o jsonpath='{.spec.replicas}')

if [ "$READY_PODS" -eq "$DESIRED_PODS" ]; then
  echo -e "
✅ ¡ÉXITO! Las $READY_PODS réplicas deseadas están activas y saludables."
else
  echo -e "
⚠️ ATENCIÓN: Se esperaban $DESIRED_PODS réplicas pero hay $READY_PODS activas."
  exit 1
fi

echo -e "
🎉 Glosario visual validado correctamente en el cluster."
