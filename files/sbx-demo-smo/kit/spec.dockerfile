# syntax=docker/dockerfile:1
FROM debian:trixie-slim AS build
# openssl is needed by get-helm-3 to verify the Helm download checksum.
RUN apt-get update && apt-get install -y --no-install-recommends \
      curl ca-certificates openssl \
    && rm -rf /var/lib/apt/lists/*

# kubectl 1.29 (Go 1.22) — avoids strict ASN.1 x509 parsing issues present in
# Go 1.23+ that can conflict with Docker Desktop certificates. Detects arch so
# the same kit works on amd64 and arm64 hosts.
RUN mkdir -p /out/usr/local/bin \
    && ARCH=$(dpkg --print-architecture) \
    && curl -fsSL -o /out/usr/local/bin/kubectl \
        "https://dl.k8s.io/release/v1.29.15/bin/linux/${ARCH}/kubectl" \
    && chmod 0755 /out/usr/local/bin/kubectl

# Helm 3 — latest stable. get-helm-3's own post-install check shells out to
# `command -v helm`, which only finds the binary if HELM_INSTALL_DIR is also
# on $PATH — without this it reports "helm not found" and fails the build
# even though the binary was installed correctly.
RUN curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 \
        -o /tmp/get-helm-3 \
    && chmod +x /tmp/get-helm-3 \
    && HELM_INSTALL_DIR=/out/usr/local/bin USE_SUDO=false PATH="/out/usr/local/bin:${PATH}" /tmp/get-helm-3

FROM scratch
COPY --from=build /out/ /
