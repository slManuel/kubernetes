const http = require('http');
const port = process.env.PORT || 3000;
const hostname = process.env.HOSTNAME || 'pod-desconocido';

const server = http.createServer((req, res) => {
  if (req.url === '/crash') {
    console.error(`[🚨 ALERTA 3 AM] Simulación de colapso en el Pod: ${hostname}`);
    res.writeHead(500, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({
      status: 'CRITICAL_ERROR',
      message: 'Servidor colapsado a las 3 AM. Forzando cierre de proceso...'
    }));
    setTimeout(() => process.exit(1), 500);
    return;
  }

  if (req.url === '/healthz') {
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({ status: 'HEALTHY' }));
    return;
  }

  res.writeHead(200, { 'Content-Type': 'application/json' });
  res.end(JSON.stringify({
    message: '¡Hola desde ManolitoAprende! Entorno estandarizado.',
    pod: hostname,
    uptime: `${Math.floor(process.uptime())} segundos`,
    timestamp: new Date().toISOString()
  }));
});

server.listen(port, () => {
  console.log(`🚀 Aplicación lista en el puerto ${port} (Pod: ${hostname})`);
});
