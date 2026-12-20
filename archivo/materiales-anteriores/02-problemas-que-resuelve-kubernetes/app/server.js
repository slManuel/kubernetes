const http = require('http');
const os = require('os');

const PORT = process.env.PORT || 8080;
let healthy = true;

const server = http.createServer((req, res) => {
  if (req.url === '/health') {
    if (!healthy) {
      res.writeHead(500, { 'Content-Type': 'application/json' });
      return res.end(JSON.stringify({ status: 'unhealthy', host: os.hostname() }));
    }
    res.writeHead(200, { 'Content-Type': 'application/json' });
    return res.end(JSON.stringify({ status: 'ok', host: os.hostname() }));
  }

  if (req.url === '/crash') {
    healthy = false;
    res.writeHead(500, { 'Content-Type': 'application/json' });
    res.end(
      JSON.stringify({
        message: 'Simulando caída crítica a las 3:00 AM...',
        host: os.hostname(),
      })
    );
    // Finaliza el proceso para demostrar la auto-recuperación de Kubernetes vs. un contenedor aislado.
    setTimeout(() => process.exit(1), 100);
    return;
  }

  res.writeHead(200, { 'Content-Type': 'application/json' });
  res.end(
    JSON.stringify({
      app: 'ManolitoAprende - Ep. 2',
      message: '¡Aplicación respondiendo correctamente!',
      host: os.hostname(),
      nodeVersion: process.version,
      uptimeSeconds: Math.floor(process.uptime()),
    })
  );
});

server.listen(PORT, () => {
  console.log(`Servidor escuchando en el puerto ${PORT} (host: ${os.hostname()})`);
});
