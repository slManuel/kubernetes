#!/bin/bash
# Dentro de la VM de prácticas. No modifica la unidad tienda ni acepta compras.
set -euo pipefail
export LC_ALL=C
test "$(hostname)" = tienda-lab
test "$(id -un)" = debian
main=$(systemctl show tienda --property=MainPID --value)
test "$main" -gt 1
test -z "$(ss -H -ltn '( sport = :18080 )')"
base=$(sudo mktemp -d /srv/m04-XXXXXX)
unit="practica-${base##*/}"
cleanup(){
 sudo systemctl stop "$unit.service" >/dev/null 2>&1 || true
 sudo systemctl reset-failed "$unit.service" >/dev/null 2>&1 || true
 sudo rm -f -- "$base/consulta.py"
 sudo rmdir -- "$base"
}
trap cleanup EXIT
sudo chmod 755 "$base"
sudo tee "$base/consulta.py" >/dev/null <<'PY'
from http.server import ThreadingHTTPServer
from runpy import run_path
from pathlib import Path
import signal, threading, sys
API=run_path('/opt/tienda/bin/tienda')['API']
class Consulta(API):
    def do_POST(self): self.send_error(405)
if sys.argv[1] != '18080':sys.exit('Se esperaba el puerto de ensayo 18080')
with ThreadingHTTPServer(('127.0.0.1',18080),Consulta) as server:
    def salir(*args):
        print('SIGTERM recibido. Cerrando la escucha.',flush=True)
        threading.Thread(target=server.shutdown).start()
    signal.signal(signal.SIGTERM,salir)
    server.serve_forever()
print('Escucha cerrada.',flush=True)
PY
sudo chmod 644 "$base/consulta.py"
start(){
 sudo systemd-run --quiet --unit="$unit" --property=User=tienda --property=NoNewPrivileges=yes --property=Type=exec /usr/bin/python3 "$base/consulta.py" "$1"
}
get(){
 curl -fsS --retry 4 --retry-delay 1 --retry-connrefused http://127.0.0.1:18080/api/estado
 echo
}
start 18080
get
systemctl show "$unit.service" -p MainPID -p ActiveState
sudo ss -ltnp '( sport = :18080 )'
sudo systemctl kill --kill-whom=main --signal=SIGTERM "$unit.service"
for n in {1..30}; do if ! systemctl is-active --quiet "$unit.service";then break;fi;sleep .2;done
test -z "$(ss -H -ltn '( sport = :18080 )')"
sudo journalctl --no-pager -u "$unit.service" -n 7 -o cat
start 18081
for n in {1..30}; do if systemctl is-failed --quiet "$unit.service";then break;fi;sleep .2;done
systemctl is-failed "$unit.service"
sudo journalctl --no-pager -u "$unit.service" -n 6 -o cat
sudo systemctl reset-failed "$unit.service"
start 18080
get
sudo systemctl restart "$unit.service"
get
systemctl show "$unit.service" -p MainPID -p ActiveState
test "$main" = "$(systemctl show tienda --property=MainPID --value)"
curl -fsS http://127.0.0.1:8080/api/estado
echo
