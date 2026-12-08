# asql, containerized. No binary lives in this repo — the image fetches the same Linux
# release archive install.sh does, so `docker build` works from a clean checkout.
# To build from a local release archive instead (the release workflow's linux-x86_64 artifact):
#   docker build --build-arg ASQL_TARBALL=dist/asql-cli-linux-x86_64.tar.gz -t asql .
FROM debian:trixie-slim AS fetch
ARG ASQL_TARBALL=
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*
COPY ${ASQL_TARBALL:-VERSION} /tmp/local-src
RUN if [ -n "${ASQL_TARBALL}" ]; then tar xzf /tmp/local-src -C /opt; \
    else curl -fsSL --retry 3 --retry-delay 2 https://github.com/cuiqanalytics/asql/releases/latest/download/asql-cli-linux-x86_64.tar.gz \
         | tar xz -C /opt; fi \
    && mv /opt/asql-cli-linux-x86_64 /opt/asql

# The binary is dynamically linked against glibc (static glibc breaks vduckdb's dlopen() of
# libduckdb), so this image's glibc must be >= the release build machine's. Releases are built
# on Ubuntu 22.04 (glibc 2.35) by the release workflow; bump this if that ever moves past trixie.
FROM debian:trixie-slim
# asql finds the libduckdb that sits next to it, so no LIBDUCKDB_DIR is needed.
COPY --from=fetch /opt/asql /usr/local/lib/asql
RUN chmod +x /usr/local/lib/asql/asql
ENV PATH="/usr/local/lib/asql:${PATH}"

# Reports are built against files in the caller's working directory, so the caller
# mounts it here: docker run --rm -v "$PWD:/work" ghcr.io/cuiqanalytics/asql build report.sql
WORKDIR /work
ENTRYPOINT ["asql"]
