FROM devkitpro/devkitppc:latest AS builder

ARG LIBOGC_VERSION=3.2.1-1

RUN dkp-pacman -Sy --noconfirm \
    && dkp-pacman -S --noconfirm "libogc=${LIBOGC_VERSION}" \
    && dkp-pacman -Scc --noconfirm

FROM scratch AS sysroot
LABEL org.opencontainers.image.source="https://github.com/qroissant3-elf/cppasmelf"
COPY --from=builder /opt/devkitpro/libogc /opt/devkitpro/libogc
