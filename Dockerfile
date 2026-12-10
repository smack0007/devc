FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
      bash \
      git \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd -g 1000 devc \
    && useradd -m -u 1000 -g devc -s /bin/bash devc

WORKDIR /workspace
USER devc

CMD ["sleep", "infinity"]
