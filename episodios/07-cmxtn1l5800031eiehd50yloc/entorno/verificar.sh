#!/usr/bin/env bash
# Curso Kubernetes · Episodio 7
# Comprueba el laboratorio local sin modificar el clúster ni su configuración.

set -u
set -o pipefail

CONTEXTO_ESPERADO='minikube'
NODO_ESPERADO='minikube'
TIEMPO_ESPERA='15s'

fallar() {
    local codigo="$1"
    local mensaje="$2"
    printf '\n[ERROR] %s\n' "$mensaje" >&2
    exit "$codigo"
}

printf '%s\n' '========================================'
printf '%s\n' ' Kubernetes · Checkpoint del episodio 7'
printf '%s\n' '========================================'

printf '\n[1/5] Disponibilidad de kubectl\n'
if ! command -v kubectl >/dev/null 2>&1; then
    fallar 1 'No se encontró kubectl. Revisa su instalación y la variable PATH.'
fi
printf '[OK] kubectl encontrado en %s\n' "$(command -v kubectl)"

printf '\n[2/5] Contexto activo\n'
printf '%s\n' '$ kubectl config current-context'
if ! contexto_actual=$(kubectl config current-context); then
    fallar 2 'No se pudo determinar el contexto activo. Revisa tu configuración local.'
fi
printf '%s\n' "$contexto_actual"

if [[ "$contexto_actual" != "$CONTEXTO_ESPERADO" ]]; then
    fallar 2 "Se esperaba el contexto '$CONTEXTO_ESPERADO'. Verifica el destino antes de continuar. No se realizaron consultas remotas."
fi
printf '[OK] Contexto esperado confirmado.\n'

printf '\n[3/5] Versión del cliente local\n'
printf '%s\n' '$ kubectl version --client'
if ! kubectl version --client; then
    fallar 1 'No se pudo obtener la versión del cliente kubectl.'
fi
printf '[OK] El cliente local funciona.\n'

# Fijamos el contexto en todas las consultas remotas para evitar que un
# cambio del contexto activo durante la ejecución redirija las consultas.
kubectl_local=(kubectl --context="$CONTEXTO_ESPERADO" --request-timeout="$TIEMPO_ESPERA")

printf '\n[4/5] Comunicación con la API de Kubernetes\n'
printf '$ kubectl --context=%s --request-timeout=%s cluster-info\n' "$CONTEXTO_ESPERADO" "$TIEMPO_ESPERA"
if ! "${kubectl_local[@]}" cluster-info; then
    fallar 3 'Falló cluster-info. Revisa el error anterior, la conectividad, los permisos y el resultado de minikube status -p minikube.'
fi
printf '[OK] La consulta al plano de control se completó.\n'

printf '\n[5/5] Inventario y disponibilidad de los nodos\n'
printf '$ kubectl --context=%s --request-timeout=%s get nodes\n' "$CONTEXTO_ESPERADO" "$TIEMPO_ESPERA"
if ! "${kubectl_local[@]}" get nodes; then
    fallar 4 'No se pudo consultar la lista de nodos. Revisa la respuesta de la API y tus permisos.'
fi

# Consultamos la condición Ready directamente en la API. Una comparación
# exacta evita aceptar NotReady como si fuera Ready.
formato='{range .items[*]}{.metadata.name}{"|"}{range .status.conditions[?(@.type=="Ready")]}{.status}{end}{"\n"}{end}'

if ! estados=$("${kubectl_local[@]}" get nodes -o "jsonpath=$formato"); then
    fallar 4 'No se pudieron obtener las condiciones de disponibilidad de los nodos.'
fi

if [[ -z "$estados" ]]; then
    fallar 5 'La API no devolvió ningún nodo. No se puede confirmar la disponibilidad del laboratorio.'
fi

nodos_totales=0
nodos_disponibles=0
nodo_esperado_encontrado=0

printf '\nCondición Ready de cada nodo:\n'
while IFS='|' read -r nombre condicion; do
    if [[ -z "$nombre" ]]; then
        continue
    fi

    nodos_totales=$((nodos_totales + 1))

    if [[ "$nombre" == "$NODO_ESPERADO" ]]; then
        nodo_esperado_encontrado=1
    fi

    if [[ "$condicion" == 'True' ]]; then
        nodos_disponibles=$((nodos_disponibles + 1))
        printf '[OK] %s · Ready=True\n' "$nombre"
    else
        printf '[FALLO] %s · Ready=%s\n' "$nombre" "${condicion:-sin condición Ready}" >&2
    fi
done <<< "$estados"

printf '\nNodos disponibles: %s/%s\n' "$nodos_disponibles" "$nodos_totales"

if [[ "$nodo_esperado_encontrado" -ne 1 ]]; then
    fallar 5 "No se encontró el nodo esperado '$NODO_ESPERADO'. Comprueba el inventario del laboratorio."
fi

if [[ "$nodos_disponibles" -ne "$nodos_totales" ]]; then
    fallar 5 'Hay nodos sin Ready=True. Si el perfil acaba de arrancar, espera y repite kubectl get nodes.'
fi

printf '\n%s\n' '========================================'
printf '%s\n' '[OK] Comprobación del laboratorio superada.'
printf 'Contexto: %s\n' "$contexto_actual"
printf 'Nodo esperado: %s\n' "$NODO_ESPERADO"
printf 'Nodos en Ready: %s/%s\n' "$nodos_disponibles" "$nodos_totales"
printf '%s\n' 'Cliente disponible y API accesible.'
printf '%s\n' '========================================'

exit 0
