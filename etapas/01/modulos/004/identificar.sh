#!/bin/sh
set -eu
hostname
id -nu
systemctl is-active tienda
systemctl show tienda -p MainPID -p User -p WorkingDirectory -p ExecStart
pid=$(systemctl show tienda -p MainPID --value)
test "$pid" -gt 1
ps -p "$pid" -o pid,user,comm,args
sudo ss -ltnp '( sport = :8080 )'
curl -i -sS http://127.0.0.1:8080/api/estado
printf '\n'
systemctl cat tienda
