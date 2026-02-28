from http.server import HTTPServer, BaseHTTPRequestHandler
from socketserver import ThreadingMixIn
import json
import datetime
import os
import sys

PORT = 3002

# ThreadingMixIn gives each request its own thread
# Without this Python handles one request at a time — unfair comparison
class ThreadedHTTPServer(ThreadingMixIn, HTTPServer):
    daemon_threads = True

class Handler(BaseHTTPRequestHandler):

    def do_GET(self):
        if self.path == '/':
            data = {
                'message':   'Hello from Python',
                'language':  'Python',
                'port':      PORT,
                'timestamp': datetime.datetime.utcnow().isoformat() + 'Z',
                'pid':       os.getpid()
            }
            body = json.dumps(data, indent=2).encode()
            self.send_response(200)
            self.send_header('Content-Type', 'application/json')
            self.send_header('Content-Length', len(body))
            self.end_headers()
            self.wfile.write(body)

        elif self.path == '/health':
            body = b'{"status":"ok"}'
            self.send_response(200)
            self.send_header('Content-Type', 'application/json')
            self.end_headers()
            self.wfile.write(body)

        else:
            body = b'{"error":"not found"}'
            self.send_response(404)
            self.send_header('Content-Type', 'application/json')
            self.end_headers()
            self.wfile.write(body)

    def log_message(self, fmt, *args):
        pass

if __name__ == '__main__':
    srv = ThreadedHTTPServer(('', PORT), Handler)
    print(f'[Python] Threaded server running on port {PORT} | PID: {os.getpid()}')
    sys.stdout.flush()
    srv.serve_forever()
