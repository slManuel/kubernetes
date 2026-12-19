#!/usr/bin/env bash
set -euo pipefail

# Utiliza siempre la carpeta del episodio como contexto de construcción.
cd "$(dirname "${BASH_SOURCE[0]}")"

# Construye la imagen de la primera versión de la API.
docker build -t manolito-api:v1 .

# Muestra el identificador de la imagen construida.
docker image inspect manolito-api:v1 --format '{{.Id}}'
