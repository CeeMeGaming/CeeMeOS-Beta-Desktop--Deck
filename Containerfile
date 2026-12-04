ARG BASE_IMAGE=ghcr.io/ublue-os/bazzite-gnome:stable

# Allow build scripts to be referenced without being copied into the final image
FROM scratch AS ctx
COPY build_files /
COPY system_files /system_files

# Base image (overridden per variant by the build workflow)
FROM ${BASE_IMAGE}

ARG VARIANT=desktop

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    set -eu; \
    for d in common "${VARIANT}"; do \
        if [ -d "/ctx/system_files/${d}" ]; then \
            cp -r --no-preserve=ownership,timestamps "/ctx/system_files/${d}/." /; \
        fi; \
    done; \
    rm -f /.gitkeep; \
    bash /ctx/common.sh; \
    bash "/ctx/${VARIANT}.sh"

### LINTING
RUN bootc container lint
