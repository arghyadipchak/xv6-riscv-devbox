# xv6-riscv devbox

A containerized development environment for xv6-riscv, MIT's teaching operating system. This Docker image provides all the necessary tools and dependencies to build, run, and debug xv6 on RISC-V architecture without the hassle of manual toolchain installation.

## What is xv6?

[xv6](https://pdos.csail.mit.edu/6.1810/2025/xv6.html) is a modern reimplementation of Unix Version 6, redesigned for educational purposes. The RISC-V port (xv6-riscv) is used in operating systems courses at MIT and other universities worldwide.

## Features

- **Pre-configured toolchain**: RISC-V GCC cross-compiler and binutils
- **QEMU emulator**: Ready-to-use RISC-V system emulator
- **Debugger**: GDB with multi-architecture support
- **Minimal footprint**: Based on Ubuntu Noble with only essential tools
- **User permission preservation**: Runs with your host user ID to avoid permission issues

## Prerequisites

- [Docker](https://docs.docker.com/engine/install/) or [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- 1GB free disk space (for image and build artifacts)

## Quick Start

### 1. Clone the xv6-riscv repository

```bash
git clone https://github.com/mit-pdos/xv6-riscv.git
```

### 2. Run the Docker container

```bash
docker run --rm \
  --interactive --tty \
  --name xv6-devbox \
  --hostname xv6 \
  --user $(id -u):$(id -g) \
  --volume /etc/passwd:/etc/passwd:ro \
  --volume /etc/group:/etc/group:ro \
  --volume ./xv6-riscv:/xv6-riscv \
  arghyadipchak/xv6-riscv-devbox:latest
```

**Flag Reference:**

| Flag                       | Description                                                  |
| -------------------------- | ------------------------------------------------------------ |
| `--rm`                     | Automatically remove container when it exits (Recommended)   |
| `--interactive --tty`      | Interactive terminal mode                                    |
| `--name xv6-devbox`        | Set container name for easy reference (Optional)             |
| `--hostname xv6`           | Set hostname to "xv6" (Optional)                             |
| `--user $(id -u):$(id -g)` | Run as your user to preserve file permissions                |
| `--volume`                 | Mount volumes (password files for user mapping, source code) |

### 3. Build and run xv6

Inside the container:

```bash
# Build xv6
make

# Run xv6 in QEMU
make qemu

# Exit QEMU: Press Ctrl-A, then X
```

## Quick Reference

| Action             | Command              | Notes                                |
| ------------------ | -------------------- | ------------------------------------ |
| Build xv6          | `make`               | Compile all kernel and user programs |
| Clean build        | `make clean && make` | Remove all build artifacts first     |
| Run xv6            | `make qemu`          | Start xv6 in QEMU emulator           |
| Run with more CPUs | `make CPUS=4 qemu`   | Default is 3 CPUs                    |
| Exit QEMU          | `Ctrl-A` then `x`    | Two-step key combination             |
| Debug mode         | `make qemu-gdb`      | Starts GDB server on port 26000      |

### Debugging with GDB

You'll need **two terminal windows** (or split panes) for debugging.

**Terminal 1**: Start QEMU with GDB server (inside container):

```bash
make qemu-gdb
```

This starts QEMU in paused mode and listens for GDB connection on port 26000

**Terminal 2**: Connect to the running container and start GDB:

```bash
docker exec -it xv6-devbox gdb-multiarch kernel/kernel
```

> **Note:** If you didn't use `--name xv6-devbox`, find your container name with `docker ps`

Inside GDB:

```gdb
(gdb) target remote localhost:26000
(gdb) break exec
(gdb) continue
(gdb) layout src         # View source code
(gdb) step               # Step into (s)
(gdb) next               # Step over (n)
(gdb) backtrace          # View call stack (bt)
(gdb) print <expr>       # Print variable (p)
(gdb) info registers     # View CPU registers
```

## Building the Docker Image Locally

If you want to build the image yourself or customize it:

```bash
# Step 1: Clone this repository
git clone https://github.com/arghyadipchak/xv6-riscv-devbox.git
cd xv6-riscv-devbox

# Step 2: Build the Docker image
docker build -t xv6-riscv-devbox .

# Step 3: Clone the xv6-riscv source code
git clone https://github.com/mit-pdos/xv6-riscv.git

# Step 4: Use your local image
# Same as Quick Start command, just change image name from
# arghyadipchak/xv6-riscv-devbox:latest to xv6-riscv-devbox
docker run ... xv6-riscv-devbox
```

## Troubleshooting

| Issue                       | Solution                                                                            |
| --------------------------- | ----------------------------------------------------------------------------------- |
| Permission denied           | Use `-u $(id -u):$(id -g)` flag or fix with `chown -R $(id -u):$(id -g) xv6-riscv/` |
| Container exits immediately | Add `-it` flags for interactive mode                                                |
| Make hangs                  | Kill QEMU: `pkill qemu-system-riscv64`                                              |
| GDB connection refused      | Ensure `make qemu-gdb` is running first; check `docker ps` for container name       |
| Changes not reflected       | Clean rebuild: `make clean && make`                                                 |

## Included Tools

- **gcc-riscv64-linux-gnu**: RISC-V cross-compiler
- **binutils-riscv64-linux-gnu**: Binary utilities for RISC-V
- **qemu-system-misc**: QEMU system emulator (includes RISC-V)
- **gdb-multiarch**: Debugger with multi-architecture support
- **build-essential**: Standard build tools (make, etc.)

## Course Information

This Docker environment is designed for **CS236 - Operating Systems Lab** at IIT Bombay (Spring 2026).

## Resources

- [xv6 Book](https://pdos.csail.mit.edu/6.1810/2025/xv6/book-riscv-rev5.pdf)
- [xv6 Source Code](https://github.com/mit-pdos/xv6-riscv)
- [MIT 6.1810 Course](https://pdos.csail.mit.edu/6.1810/2025/)
- [RISC-V Specifications](https://riscv.org/technical/specifications/)

## Contributing

Found an issue or have suggestions? Please open an issue or submit a pull request.

## License

This Docker configuration is provided as-is for educational purposes. xv6 itself is licensed under MIT License.
