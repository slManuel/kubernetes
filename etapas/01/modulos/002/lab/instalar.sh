#!/bin/bash
set -euo pipefail
test "$(hostname)" = tienda-lab || { echo 'Solo en la VM del curso'; exit 1; }
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y nginx postgresql redis-server python3-psycopg2 python3-redis curl
systemctl enable --now postgresql redis-server
id tienda >/dev/null 2>&1 || useradd -r -s /usr/sbin/nologin tienda
install -D -m755 app/tienda /opt/tienda/bin/tienda
install -D -m644 app/index.html /var/www/tienda/index.html
mkdir -p bin datos
ln -sfn /opt/tienda/bin/tienda bin/tienda
cd /tmp
runuser -u postgres -- psql -Atc "SELECT 1 FROM pg_roles WHERE rolname='tienda'"|grep -qx 1 || runuser -u postgres -- createuser tienda
runuser -u postgres -- psql -Atc "SELECT 1 FROM pg_database WHERE datname='tienda'"|grep -qx 1 || runuser -u postgres -- createdb -O tienda tienda
cd - >/dev/null
runuser -u tienda -- psql -v ON_ERROR_STOP=1 -d tienda <app/schema.sql
cat >/etc/systemd/system/tienda.service <<'UNIT'
[Unit]
Description=Manolito Shop
After=postgresql.service redis-server.service
[Service]
User=tienda
WorkingDirectory=/opt/tienda
ExecStart=/opt/tienda/bin/tienda
NoNewPrivileges=true
PrivateTmp=true
[Install]
WantedBy=multi-user.target
UNIT
cat >/etc/nginx/sites-available/tienda <<'SITE'
server {
 listen 80 default_server;
 root /var/www/tienda;
 location /api/ { proxy_pass http://127.0.0.1:8080; }
}
SITE
unlink /etc/nginx/sites-enabled/default 2>/dev/null || :
ln -sfn /etc/nginx/sites-available/tienda /etc/nginx/sites-enabled/tienda
nginx -t
systemctl daemon-reload
systemctl enable tienda
systemctl restart tienda nginx
for i in {1..20};do if curl -fs http://127.0.0.1/api/estado;then echo;exit 0;fi;sleep 1;done
echo "La API no responde. Consulta sudo journalctl -u tienda dentro de la VM." >&2
exit 1
