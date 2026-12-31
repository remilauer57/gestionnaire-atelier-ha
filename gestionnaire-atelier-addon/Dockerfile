ARG BUILD_FROM
FROM ${BUILD_FROM}

WORKDIR /app
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r /app/requirements.txt
COPY main.py /app/main.py
COPY run.sh /app/run.sh
RUN chmod a+x /app/run.sh

ENV DATA_DIR=/config
CMD [ "/app/run.sh" ]
