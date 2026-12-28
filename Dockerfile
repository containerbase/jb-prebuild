FROM ghcr.io/containerbase/base:15.1.64@sha256:a9de2e1fe9c5f42f1b16b1a2ba8079ac5ccc1a3cd26d6c6f3f86221dbb6ff9ca

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
