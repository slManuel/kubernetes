#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EPISODE_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

CIAN="\033[36m"
AMBAR="\033[33m"
VERDE="\033[32m"
RESET="\033[0m"

if [[ ! -t 1 ]]; then
  CIAN=""
  AMBAR=""
  VERDE=""
  RESET=""
fi

echo "============================================================"
echo "  EPISODIO 03: MAPA MENTAL DE KUBERNETES Y CKA / CKAD"
echo "============================================================"

required_files=(
  "README.md"
  "docs/mapa-mental.mmd"
  "docs/guia-certificacion-cka-ckad.md"
)

missing=0
for rel_path in "${required_files[@]}"; do
  if [[ -f "${EPISODE_DIR}/${rel_path}" ]]; then
    echo -e "${VERDE}[OK]${RESET} Archivo encontrado: ${rel_path}"
  else
    echo "[ERROR] Falta el archivo: ${rel_path}"
    missing=1
  fi
done

if [[ "${missing}" -ne 0 ]]; then
  echo "Ejecuta este script dentro de episodios/03-mapa-mental-de-kubernetes-y-certificac."
  exit 1
fi

echo ""
echo -e "${CIAN}--- RAMA CIAN: 4 MODULOS PROGRESIVOS ---${RESET}"
echo "  1. Modulo 1: Puerta de Entrada a Kubernetes (Sin Jerga)"
echo "  2. Modulo 2: Fundamentos Basicos, Pods y CLI"
echo "  3. Modulo 3: Arquitectura Interna del Cluster"
echo "  4. Modulo 4: Redes y Exposicion de Servicios"

echo ""
echo -e "${AMBAR}--- RAMA AMBAR: CERTIFICACION OFICIAL ---${RESET}"
echo "  * Codigos: CKA / CKAD (Linux Foundation + CNCF)"
echo "  * Formato: Practico en Terminal PSI (15-20 Tareas)"
echo "  * Duracion: 2 Horas | Aprobado: 66%"
echo "  * Coste: \$395 USD - \$445 USD | Validez: 3 anos"

echo ""
echo "--- ESTADO DE HERRAMIENTAS PARA PROXIMOS EPISODIOS ---"
for cmd in git docker kubectl; do
  if command -v "${cmd}" >/dev/null 2>&1; then
    echo -e "  * ${cmd} : ${VERDE}instalado${RESET} ($(command -v "${cmd}"))"
  else
    echo "  * ${cmd} : pendiente (se instalara en el laboratorio del Modulo 1)"
  fi
done

echo ""
echo "Verificacion del Episodio 03 completada."
