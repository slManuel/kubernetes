#!/usr/bin/env bash
set -euo pipefail

echo "=== Verificación de requisitos para Kubernetes local (Linux / macOS / WSL2) ==="

OS="$(uname -s)"

# 1. CPU (mínimo 2 núcleos)
if [ "$OS" = "Darwin" ]; then
  CPUS="$(sysctl -n hw.ncpu)"
else
  CPUS="$(nproc)"
fi
echo "[CPU] Núcleos detectados: ${CPUS} (mínimo recomendado: 2)"

# 2. RAM libre (mínimo 2 GB = 2048 MB)
if [ "$OS" = "Darwin" ]; then
  PAGE_SIZE="$(pagesize)"
  FREE_PAGES="$(vm_stat | awk '/Pages free|Pages inactive/ {gsub(/\./, "", $NF); sum += $NF} END {print sum}')"
  FREE_RAM_MB="$(( (FREE_PAGES * PAGE_SIZE) / 1024 / 1024 ))"
else
  FREE_RAM_MB="$(awk '/MemAvailable/ {printf "%d", $2/1024}' /proc/meminfo)"
fi
echo "[RAM] Memoria disponible aprox.: ${FREE_RAM_MB} MB (mínimo requerido: 2048 MB)"

# 3. Espacio en disco libre (mínimo 20 GB)
FREE_DISK_GB="$(df -Pk . | awk 'NR==2 {printf "%d", $4 / 1024 / 1024}')"
echo "[Disco] Espacio libre en el directorio actual: ${FREE_DISK_GB} GB (mínimo requerido: 20 GB)"

# 4. Virtualización
if [ "$OS" = "Darwin" ]; then
  HV="$(sysctl -n kern.hv_support 2>/dev/null || echo 0)"
  echo "[Virtualización] Hypervisor macOS soportado (1=sí, 0=no): ${HV}"
elif grep -qi microsoft /proc/version 2>/dev/null; then
  echo "[Virtualización] Entorno WSL 2 detectado."
else
  VIRT_COUNT="$(grep -Ec '(vmx|svm)' /proc/cpuinfo || true)"
  echo "[Virtualización] Flags vmx/svm detectados en CPU: ${VIRT_COUNT}"
fi

# 5. Herramientas instaladas
echo ""
echo "=== Estado de herramientas ==="
for cmd in docker kubectl minikube kind; do
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "[OK] $cmd -> $(command -v "$cmd")"
  else
    echo "[PENDIENTE] $cmd no encontrado en PATH"
  fi
done
