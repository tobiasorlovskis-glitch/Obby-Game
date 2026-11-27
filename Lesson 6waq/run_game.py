"""
Merge Step to Finish Obby - Local Launcher
Run this script to launch the game in your default browser:
    python run_game.py
"""

import http.server
import socketserver
import webbrowser
import os
import sys

PORT = 8000
DIRECTORY = os.path.dirname(os.path.abspath(__file__))

class Handler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)

def main():
    os.chdir(DIRECTORY)
    try:
        with socketserver.TCPServer(("", PORT), Handler) as httpd:
            url = f"http://localhost:{PORT}/index.html"
            print(f"==================================================")
            print(f"🎮 Merge Step to Finish Obby Game Server Running!")
            print(f"🌐 Opening: {url}")
            print(f"👉 Press Ctrl+C in this terminal to stop.")
            print(f"==================================================")
            webbrowser.open(url)
            httpd.serve_forever()
    except OSError:
        # If port 8000 is busy, try another port
        alt_port = 8080
        with socketserver.TCPServer(("", alt_port), Handler) as httpd:
            url = f"http://localhost:{alt_port}/index.html"
            print(f"🎮 Game running on alternate port: {url}")
            webbrowser.open(url)
            httpd.serve_forever()

if __name__ == "__main__":
    main()
