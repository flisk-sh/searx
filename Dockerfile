# searx.flisk.si: SearXNG for search.flisk.si, behind a token.
# Pinned by digest so the entrypoint line we rewrite below cannot change under us.
FROM searxng/searxng:2026.12.20-a2522c85b@sha256:28f72cb4c9b3c6d3e9cf597c76ffb73dbb29d17af5bf666a99d8dae41fe06774

COPY settings.yml /etc/searxng/settings.yml
COPY flisk_gate.py /usr/local/searxng/flisk_gate.py
COPY start.sh /usr/local/searxng/start.sh

# Serve the gated app instead of the bare one. The grep fails the build if upstream renames the line.
RUN sed -i 's/granian searx\.webapp:app/granian flisk_gate:app/' /usr/local/searxng/entrypoint.sh \
 && grep -q 'granian flisk_gate:app' /usr/local/searxng/entrypoint.sh \
 && chmod +x /usr/local/searxng/start.sh

ENV PYTHONPATH=/usr/local/searxng
EXPOSE 8080
ENTRYPOINT ["/usr/local/searxng/start.sh"]
