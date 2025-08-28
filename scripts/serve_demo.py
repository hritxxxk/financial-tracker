#!/usr/bin/env python3
"""
Simple HTTP Server for WealthStats Demo
"""

import http.server
import socketserver
import os
import webbrowser
import threading
import time

PORT = 8000
DIRECTORY = "."

class Handler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)

def open_browser():
    """Open the browser after a short delay"""
    time.sleep(2)
    webbrowser.open(f"http://localhost:{PORT}")

def main():
    # Change to the script's directory
    os.chdir(os.path.dirname(os.path.abspath(__file__)))
    
    # Start browser opener in a separate thread
    browser_thread = threading.Thread(target=open_browser)
    browser_thread.daemon = True
    browser_thread.start()
    
    # Start the server
    with socketserver.TCPServer(("", PORT), Handler) as httpd:
        print(f"🚀 WealthStats Demo Server started at http://localhost:{PORT}")
        print("📁 Serving files from:", os.getcwd())
        print("💡 Browser will open automatically...")
        print("🛑 Press Ctrl+C to stop the server")
        
        try:
            httpd.serve_forever()
        except KeyboardInterrupt:
            print("\n🛑 Server stopped by user")
        except Exception as e:
            print(f"❌ Error: {e}")

if __name__ == "__main__":
    main()