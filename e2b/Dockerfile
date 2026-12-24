# The same SearXNG and gate as ../Dockerfile, on Debian: E2B templates cannot use SearXNG's own image (Void Linux).
# Built from the repo root: e2b template create flisk-searx -p . -d e2b/Dockerfile (see e2b/README.md).
FROM python:3.15-slim-bookworm@sha256:d774b04182cb28e408cc2857045ca7de23fcd4e813e901ea7c7038c0f43c8017

# The SearXNG commit of the image tag in ../Dockerfile (2026.11.28-d96f0ec9b). Change both together.
ARG SEARXNG_COMMIT=d96f0ec9bbb8555bd379334a4adcbd1dc06575d5

RUN apt-get update \
 && apt-get install -y --no-install-recommends git ca-certificates wget \
 && git clone --filter=blob:none https://github.com/searxng/searxng /usr/local/searxng \
 && git -C /usr/local/searxng checkout -q "$SEARXNG_COMMIT" \
 && pip install --no-cache-dir -r /usr/local/searxng/requirements.txt -r /usr/local/searxng/requirements-server.txt \
 && rm -rf /usr/local/searxng/.git /var/lib/apt/lists/*

COPY settings.yml /etc/searxng/settings.yml
COPY flisk_gate.py /usr/local/searxng/flisk_gate.py
COPY e2b/start.sh /usr/local/searxng/e2b-start.sh

ENV PYTHONPATH=/usr/local/searxng \
    SEARXNG_SETTINGS_PATH=/etc/searxng/settings.yml \
    FLISK_SEARX_TOKEN_FILE=/tmp/.searx-token
RUN chmod +x /usr/local/searxng/e2b-start.sh
EXPOSE 8080
CMD ["/usr/local/searxng/e2b-start.sh"]
