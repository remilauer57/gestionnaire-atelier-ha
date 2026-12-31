FROM ghcr.io/home-assistant/base-python:3.13-alpine3.23

ARG BUILD_VERSION=1.0.0
ARG BUILD_ARCH=amd64
LABEL io.hass.version="${BUILD_VERSION}" \
      io.hass.type="app" \
      io.hass.arch="${BUILD_ARCH}"

WORKDIR /app
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r /app/requirements.txt

COPY main.py.gz.b64 /tmp/main.py.gz.b64
RUN python -c "import base64,gzip,pathlib; p=pathlib.Path('/tmp/main.py.gz.b64'); pathlib.Path('/app/main.py').write_bytes(gzip.decompress(base64.b64decode(p.read_bytes()))); p.unlink()"

COPY run.sh /app/run.sh
RUN chmod a+x /app/run.sh

ENV DATA_DIR=/config
CMD [ "/app/run.sh" ]
