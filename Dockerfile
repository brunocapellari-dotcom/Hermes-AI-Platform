FROM python:3.15.2-slim-trixie@sha256:08a4c22c92b79ec821a7ad49768480039ee5b7accac3955228e75366e30abc8e AS runtime
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app
RUN apt-get update \
    && apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/* \
    && addgroup --system hermes \
    && adduser --system --ingroup hermes hermes
COPY pyproject.toml README.md ./
COPY src ./src
RUN pip install --no-cache-dir .
RUN mkdir -p /data && chown -R hermes:hermes /data
USER hermes
EXPOSE 8080
CMD ["uvicorn", "hermes.asgi:app", "--host", "0.0.0.0", "--port", "8080"]
