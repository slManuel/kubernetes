#!/usr/bin/env bash
set -euo pipefail

# Episodio 14 - Consultas de etiquetas de Kubernetes.
# Ejecutar con: bash selectors.sh
# Este script solo realiza operaciones de lectura.

ns=lab14

# Igualdad simple.
printf '%s\n' 'app=pagos'
kubectl get pods -n "$ns" -l app=pagos -o name

# Objetivo principal del episodio.
printf '\n%s\n' 'app=pagos,version=v2,env=prod'
kubectl get pods -n "$ns" -l 'app=pagos,version=v2,env=prod' -o name

# Igualdad con doble signo igual.
printf '\n%s\n' 'app==pagos'
kubectl get pods -n "$ns" -l app==pagos -o name

# Selección por entorno.
printf '\n%s\n' 'env=prod'
kubectl get pods -n "$ns" -l 'env=prod' -o name

# Varias condiciones simultáneas.
printf '\n%s\n' 'app=pagos,env=prod'
kubectl get pods -n "$ns" -l 'app=pagos,env=prod' -o name

printf '\n%s\n' 'app=pagos,version=v2'
kubectl get pods -n "$ns" -l 'app=pagos,version=v2' -o name

# Desigualdad. También acepta recursos sin la clave env.
printf '\n%s\n' 'env!=dev'
kubectl get pods -n "$ns" -l 'env!=dev' -o name

# Existencia de la clave env.
printf '\n%s\n' 'env'
kubectl get pods -n "$ns" -l env -o name

# Ausencia de la clave env.
printf '\n%s\n' '!env'
kubectl get pods -n "$ns" -l '!env' -o name

# Existencia y desigualdad combinadas.
printf '\n%s\n' 'env,env!=dev'
kubectl get pods -n "$ns" -l 'env,env!=dev' -o name

# Conjunto de versiones permitidas.
printf '\n%s\n' 'version in (v1,v2)'
kubectl get pods -n "$ns" -l 'version in (v1,v2)' -o name

# Conjunto combinado con una condición de igualdad.
printf '\n%s\n' 'app=pagos,version in (v1,v2)'
kubectl get pods -n "$ns" -l 'app=pagos,version in (v1,v2)' -o name

# Exclusión de versiones. También admite la clave ausente.
printf '\n%s\n' 'version notin (v1,v3)'
kubectl get pods -n "$ns" -l 'version notin (v1,v3)' -o name

# Consulta válida sin coincidencias en el inventario original.
printf '\n%s\n' 'version=v3'
kubectl get pods -n "$ns" -l version=v3

# Inventario de referencia para comparar los resultados.
printf '\n%s\n' 'Inventario de etiquetas'
kubectl get pods -n "$ns" -L app,version,env
