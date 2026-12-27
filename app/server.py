import json
import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

import boto3
import psycopg2


def check_db():
    client = boto3.client("secretsmanager")
    raw = client.get_secret_value(SecretId=os.environ["DB_SECRET_ID"])["SecretString"]
    s = json.loads(raw)
    conn = psycopg2.connect(host=s["host"], port=s["port"], dbname=s["dbname"],
                            user=s["username"], password=s["password"],
                            connect_timeout=3, sslmode="require")
    try:
        with conn.cursor() as cur:
            cur.execute("SELECT 1")
    finally:
        conn.close()


class Handler(BaseHTTPRequestHandler):
    def reply(self, code, body):
        self.send_response(code)
        self.end_headers()
        self.wfile.write((body + "\n").encode())

    def do_GET(self):
        if self.path == "/healthz":
            return self.reply(200, "alive")
        if self.path == "/ready":
            try:
                check_db()
                return self.reply(200, "ready")
            except Exception as e:
                print(f"ready failed: {type(e).__name__}: {e}", flush=True)
                return self.reply(503, "not ready")
        if self.path == "/":
            return self.reply(200, "orders-api")
        return self.reply(404, "not found")


ThreadingHTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
