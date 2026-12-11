import json
import sys
import threading
import unittest
import urllib.request
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
import main  # noqa: E402


class AppTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.server = main.make_server(0)
        cls.port = cls.server.server_address[1]
        threading.Thread(target=cls.server.serve_forever, daemon=True).start()

    @classmethod
    def tearDownClass(cls):
        cls.server.shutdown()

    def get(self, path):
        return urllib.request.urlopen(f"http://127.0.0.1:{self.port}{path}")

    def test_health(self):
        r = self.get("/healthz")
        self.assertEqual(r.status, 200)
        self.assertEqual(json.load(r)["status"], "ok")

    def test_root(self):
        self.assertEqual(json.load(self.get("/"))["app"], "myapp")

    def test_metrics(self):
        self.assertIn("myapp_requests_total", self.get("/metrics").read().decode())


if __name__ == "__main__":
    unittest.main()
