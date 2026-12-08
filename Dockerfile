FROM scratch

LABEL org.opencontainers.image.title="strelton"
LABEL org.opencontainers.image.description="Placeholder image reserving the strelton namespace on Docker Hub."
LABEL org.opencontainers.image.url="https://strelton.com"
LABEL org.opencontainers.image.source="https://github.com/strelton/core"
LABEL org.opencontainers.image.licenses="MIT"
LABEL org.opencontainers.image.version="0.0.1"

COPY LICENSE /LICENSE
