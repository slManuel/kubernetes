#!/usr/bin/env bash
set -euo pipefail
TAG="${1:-v1}"
docker build -t "manolito-api:${TAG}" .
