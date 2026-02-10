FROM ubuntu:noble

LABEL org.opencontainers.image.title="xv6-riscv-devbox"
LABEL org.opencontainers.image.description="Development environment for xv6-riscv with QEMU, GDB, and RISC-V GNU toolchain"
LABEL org.opencontainers.image.authors="Arghyadip Chakraborty"
LABEL org.opencontainers.image.url="https://github.com/arghyadipchak/xv6-riscv-devbox"
LABEL org.opencontainers.image.source="https://github.com/arghyadipchak/xv6-riscv-devbox"
LABEL org.opencontainers.image.documentation="https://github.com/arghyadipchak/xv6-riscv-devbox#readme"
LABEL org.opencontainers.image.version="1.0"

RUN apt-get update && \
  apt-get install -y --no-install-recommends \
  bc \
  binutils-riscv64-linux-gnu \
  build-essential \
  gcc-riscv64-linux-gnu \
  gdb-multiarch \
  qemu-system-misc \
  && \
  apt-get clean && \
  rm -rf /var/lib/apt/lists/*

WORKDIR /xv6-riscv
