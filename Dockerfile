FROM ghcr.io/containerbase/base:14.70.1@sha256:474b15bc5de10ab3b88adaad5045a46d910de5912c0a42f43539a88f00ede052

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
