#!/usr/bin/env bash
set -euo pipefail

echo "=== Verificacion previa del entorno (Episodio 1) ==="
echo "Sistema operativo: $(uname -s) ($(uname -m))"

if command -v nproc >/dev/null 2>&1; then
  echo "CPUs logicas: $(nproc)"
elif command -v sysctl >/dev/null 2>&1; then
  echo "CPUs logicas: $(sysctl -n hw.ncpu 2>/dev/null || echo 'desconocido')"
fi

if [ -r /proc/meminfo ]; then
  mem_kb=$(awk '/MemTotal/ {print $2}' /proc/meminfo)
  mem_gb=$((mem_kb / 1024 / 1024))
  echo "Memoria RAM aproximada: ${mem_gb} GB"
elif command -v sysctl >/dev/null 2>&1; then
  mem_bytes=$(sysctl -n hw.memsize 2>/dev/null || echo 0)
  if [ "$mem_bytes" -gt 0 ]; then
    mem_gb=$((mem_bytes / 1024 / 1024 / 1024))
    echo "Memoria RAM aproximada: ${mem_gb} GB"
  fi
fi

echo ""
echo "Estado de herramientas:"
for tool in git docker kubectl; do
  if command -v "$tool" >/dev/null 2>&1; then
    echo "  [OK] $tool instalado"
  else
    if [ "$tool" = "git" ]; then
      echo "  [FALTA] git (necesario para clonar el repositorio)"
    else
      echo "  [PENDIENTE] $tool (se instalara en el Modulo 1)"
    fi
  fi
done

echo ""
echo "Listo. Continua con los siguientes episodios del Modulo 1 para montar tu laboratorio local gratuito."
