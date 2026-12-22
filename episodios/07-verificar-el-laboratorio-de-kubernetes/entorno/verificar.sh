#!/usr/bin/env bash
# Consultas de lectura, sin cambiar el contexto activo.
set -eu
set -o pipefail
fail(){ printf 'ERROR: %s\n' "$2" >&2; exit "$1"; }
command -v kubectl >/dev/null || fail 1 'Instala kubectl.'
actual=$(kubectl config current-context) || fail 2 'No hay contexto activo.'
expected=${1:-$actual}
case "$expected" in
  laboratorio|kind-laboratorio) ;;
  *) fail 2 'Elige laboratorio (Minikube) o kind-laboratorio (kind) y comprueba el contexto.' ;;
esac
[[ "$actual" == "$expected" ]] || fail 2 "Contexto inesperado: $actual. No se consultó la API."
printf 'Contexto local: %s\n' "$expected"
kubectl version --client || fail 1 'El cliente no responde.'
k=(kubectl --context="$expected" --request-timeout=15s)
"${k[@]}" cluster-info || fail 3 'La API no responde. Revisa el destino y Docker.'
"${k[@]}" get nodes || fail 4 'No se pueden consultar los nodos.'
nodes=$("${k[@]}" get nodes -o name) || fail 4 'No se pudo listar los nodos.'
[[ -n "$nodes" ]] || fail 5 'No hay nodos.'
"${k[@]}" wait --for=condition=Ready nodes --all --timeout=12s || fail 5 'Hay nodos que no están Ready.'
printf '%s\n' 'OK · API accesible y todos los nodos devueltos están Ready.'
