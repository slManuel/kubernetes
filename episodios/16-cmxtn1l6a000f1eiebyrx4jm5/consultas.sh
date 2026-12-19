#!/usr/bin/env bash
# Kubernetes #16 - Localiza los Pods de la aplicación web en todos los namespaces.
# Consulta de solo lectura.

kubectl get pods -A -l app=web --show-labels
