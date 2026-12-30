#!/usr/bin/env bash
# La carpeta vive durante esta práctica. Pasa la ruta al proceso Bash que la haya creado.
preparar_path() {
  ensayo=$(mktemp -d) || return
  for herramienta in git qemu-system-x86_64 xorriso curl ssh ssh-keygen sha512sum python3 tar; do
    ruta=$(type -P "$herramienta") || {
      printf 'Instala primero %s\n' "$herramienta" >&2
      return 1
    }
    ln -s -- "$ruta" "$ensayo/$herramienta" || return
  done
}
