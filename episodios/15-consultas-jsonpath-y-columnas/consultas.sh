#!/usr/bin/env bash
set -euo pipefail
ns="${1:-inventario}"
columnas='NOMBRE:.metadata.name,NODO:.spec.nodeName'
columnas+=',IP:.status.podIP'
columnas+=',IMAGENES:.spec.containers[*].image'
kubectl get pods -n "$ns" -l app=web \
  --sort-by=.metadata.name \
  -o "custom-columns=$columnas"
