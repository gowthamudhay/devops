FROM python:3.12-slim

WORKDIR /app

COPY application/ .

RUN pip install --no-cache-dir . gunicorn

COPY entrypoint.sh /entrypoint.sh

RUN sed -i 's/\r$//' /entrypoint.sh

RUN useradd --create-home appuser && \
    mkdir -p /app/instance && \
    chown  -R appuser:appuser /app

USER appuser

EXPOSE 5000

ENTRYPOINT [ "sh", "/entrypoint.sh" ]