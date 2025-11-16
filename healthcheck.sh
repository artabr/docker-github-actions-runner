#!/bin/bash

# Simple healthcheck HTTP server on port 8080
# Uses Python's built-in http.server to respond 200 OK
set -e

if command -v python3 >/dev/null 2>&1; then
  # Run in background, ignore output
  nohup python3 -m http.server 8080 >/dev/null 2>&1 &
else
  echo "python3 not found; healthcheck server not started" >&2
fi
