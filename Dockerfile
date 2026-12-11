FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
      bash \
      ca-certificates \
      git \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd -g 1000 __devc__ \
    && useradd -m -u 1000 -g __devc__ -s /bin/bash __devc__

WORKDIR /workspace
USER __devc__

CMD ["sleep", "infinity"]
