ARG BUILD_FROM=ghcr.io/home-assistant/amd64-base-python:3.13-alpine3.21
FROM ${BUILD_FROM}
WORKDIR /app
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r /app/requirements.txt
COPY main.py.gz.b64 /tmp/main.py.gz.b64
RUN base64 -d /tmp/main.py.gz.b64 | gzip -d > /app/main.py && rm /tmp/main.py.gz.b64
COPY run.sh /app/run.sh
RUN chmod a+x /app/run.sh
ENV DATA_DIR=/config
CMD [ "/app/run.sh" ]
