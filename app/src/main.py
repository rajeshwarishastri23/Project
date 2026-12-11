"""Tiny HTTP service: /, /healthz, /readyz, /metrics (Prometheus text format)."""
import json
import os
from http.server import BaseHTTPRequestHandler, HTTPServer

VERSION = os.environ.get("APP_VERSION", "dev")
REQUESTS = {"count": 0}


class Handler(BaseHTTPRequestHandler):
    def _send(self, code, body, ctype="application/json"):
        data = body.encode()
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):  # noqa: N802
        REQUESTS["count"] += 1
        if self.path in ("/healthz", "/readyz"):
            self._send(200, json.dumps({"status": "ok"}))
        elif self.path == "/metrics":
            self._send(
                200,
                f"# TYPE myapp_requests_total counter\nmyapp_requests_total {REQUESTS['count']}\n",
                "text/plain; version=0.0.4",
            )
        elif self.path == "/":
            self._send(200, json.dumps({"app": "myapp", "version": VERSION}))
        else:
            self._send(404, json.dumps({"error": "not found"}))

    def log_message(self, fmt, *args):  # quiet access log
        pass


def make_server(port=8080):
    return HTTPServer(("0.0.0.0", port), Handler)


if __name__ == "__main__":
    make_server(int(os.environ.get("PORT", "8080"))).serve_forever()
