#!/usr/bin/env python3
"""Tiny local web server for the arcade. Serves the arcade folder on this Pi only,
and tells the browser never to cache, so freshly pulled games always show up."""
import functools, http.server, subprocess, sys

class NoCache(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()
    def log_message(self, *args):
        pass
    def do_GET(self):
        if self.path == "/__quit":          # the Q key: close the arcade browser
            self.send_response(200); self.end_headers()
            subprocess.Popen(["pkill", "-f", "arcade-browser"])
            return
        super().do_GET()

folder, port = sys.argv[1], int(sys.argv[2])
handler = functools.partial(NoCache, directory=folder)
http.server.ThreadingHTTPServer(("127.0.0.1", port), handler).serve_forever()
