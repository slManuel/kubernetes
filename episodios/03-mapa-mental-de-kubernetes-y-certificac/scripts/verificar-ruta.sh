#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
test -s docs/guia-certificacion-cka-ckad.md
count=$(grep -Ec '^    M[0-9]+\[' docs/mapa-mental.mmd)
test "$count" = 15
echo "Verificados $count módulos. Consulta la guía para elegir tu práctica de CKAD o CKA."
