#!/bin/sh
# Try to fetch the health endpoint. If it fails, exit with error 1.
python3 -c "import urllib.request; urllib.request.urlopen('http://localhost:5000/health', timeout=2)" || exit 1
