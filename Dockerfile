# Imagen del servidor FiveM.
# Descarga el artefacto (Linux/proot) indicado por FX_ARTIFACT_URL en build-time.
FROM debian:bookworm-slim

# La URL se pasa desde docker-compose (que la lee de .env)
ARG FX_ARTIFACT_URL

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        xz-utils \
        tar \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/cfx-server

# Descarga y extrae el artefacto del servidor
RUN if [ -z "$FX_ARTIFACT_URL" ]; then \
        echo "ERROR: define FX_ARTIFACT_URL en tu .env (link del artefacto Linux de FiveM)"; exit 1; \
    fi \
    && echo "Descargando artefacto FiveM..." \
    && curl -fSL "$FX_ARTIFACT_URL" -o /tmp/fx.tar.xz \
    && tar xJf /tmp/fx.tar.xz -C /opt/cfx-server \
    && rm /tmp/fx.tar.xz \
    && chmod +x /opt/cfx-server/run.sh

# txAdmin (panel web) y conexiones del juego
EXPOSE 30120/tcp
EXPOSE 30120/udp
EXPOSE 40120/tcp

# Los datos del servidor (server.cfg + resources) se montan como volumen
WORKDIR /opt/cfx-server

# Arranca con txAdmin (gestiona server.cfg y permite instalar Qbox vía recipe)
ENTRYPOINT ["./run.sh"]
