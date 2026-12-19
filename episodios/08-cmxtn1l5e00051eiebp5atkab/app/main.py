import json
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path != '/':
            self.send_error(404)
            return

        data = {'mensaje': 'Hola desde Manolito', 'version': 'v1'}
        body = json.dumps(data).encode()

        self.send_response(200)
        self.send_header('Content-Type', 'application/json')
        self.end_headers()
        self.wfile.write(body)


if __name__ == '__main__':
    port = int(sys.argv[1])
    server = HTTPServer(('0.0.0.0', port), Handler)
    print(f'API escuchando en {port}', flush=True)
    server.serve_forever()
