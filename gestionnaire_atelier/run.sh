#!/usr/bin/with-contenv bashio
set -e
mkdir -p /config/photos
exec python -m uvicorn main:app --host 0.0.0.0 --port 8000
