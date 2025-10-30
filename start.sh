#!/bin/bash

# Get the port from the environment variable, default to 3000 if not set
PORT=${PORT:-3000}

echo "Starting web server on port $PORT..."

# Check if Python 3 is available
if command -v python3 &> /dev/null; then
    echo "Using Python 3 HTTP server"
    python3 -m http.server $PORT
elif command -v python &> /dev/null; then
    echo "Using Python HTTP server"
    python -m http.server $PORT
else
    echo "Error: Python is not installed"
    exit 1
fi
