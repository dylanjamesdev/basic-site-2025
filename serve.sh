#!/bin/bash

WEB_DIR="$(pwd)"

PORT=8420

if [[ ! -f "$WEB_DIR/index.html" ]]; then
    echo "Error: index.html not found in $WEB_DIR"
    exit 1
fi

echo "Serving $WEB_DIR on http://localhost:$PORT"
echo "Press Ctrl+C to stop."

python3 -m http.server "$PORT" --directory "$WEB_DIR"