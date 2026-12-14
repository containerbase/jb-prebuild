FROM ghcr.io/containerbase/base:15.1.31@sha256:174c85e0356918d32fc5f51628222820254aa31c2c8fe0da55c4d510c2711112

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
