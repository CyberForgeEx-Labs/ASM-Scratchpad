<h1 align="center">ASM-Scratchpad</h1>

<p align="center">
  A collection of <strong>x86 / x64 assembly</strong> examples and exercises, organized
  from fundamentals (registers, arithmetic) to advanced exploitation techniques
  (shellcode, format strings, ROP).
</p>

## Overview

ASM-Scratchpad is a hands-on learning repository for low-level programming, system
architecture, and security. Every module is a small, self-contained program written
in **NASM** for **Linux** (both 32-bit `int 0x80` and 64-bit `syscall` ABIs). The goal
is to make three low-level mechanics concrete:

- **System calls** — how a userspace program asks the kernel to do I/O, spawn
  processes, allocate memory, and open sockets.
- **Memory & stack architecture** — push/pop, stack frames, calling conventions,
  the heap (`brk`), and what a buffer overflow actually overwrites.
- **Low-level mechanics** — register manipulation, flags, arithmetic, and how
  position-independent shellcode is assembled byte-by-byte.

## Project Structure

| Category | Topic | Modules |
| :--- | :--- | :--- |
| **Basic Operations** | hello-world, registers, arithmetic | `hello_32/64`, `register_swap_32/64`, `arithmetic_32/64` |
| **Memory Operations** | stack, heap, buffer overflow | `stack_ops_32/64`, `heap_alloc_32/64`, `vulnerable_32/64` |
| **Syscall Operations** | file I/O, execve, sockets | `file_io_32/64`, `exec_shell_32/64`, `simple_tcp_server_32/64` |
| **Advanced Operations** | shellcode, format strings, ROP | `execve_shellcode_32/64`, `format_vuln_32/64`, `rop_example_32/64` |

Each module ships a `_32.asm` (x86, `int 0x80`) and a `_64.asm` (x64, `syscall`)
variant so you can compare the two ABIs side by side.

## Prerequisites

You need a **Linux** environment (native, a VM, or WSL2). On a 64-bit host:

| Tool | Purpose |
| :--- | :--- |
| `nasm` | assembler |
| `ld` (binutils) | linker |
| `gcc` | links the format-string examples against libc |
| `make` | builds/tests everything via the `Makefile` |
| 32-bit multilib (`gcc-multilib`) | only needed for the 32-bit format-string example |

Install commands:

```bash
# Debian / Ubuntu (also inside WSL2)
sudo apt update && sudo apt install -y nasm binutils gcc gcc-multilib make

# Fedora
sudo dnf install -y nasm binutils gcc glibc-devel.i686 make

# Arch Linux (enable multilib first for 32-bit support)
sudo pacman -S nasm binutils gcc make
```

On Windows, the recommended setup is WSL2:

```powershell
wsl --install -d Ubuntu
```

Then run the Debian/Ubuntu command above inside the WSL shell.

## Quick Start

```bash
# 1. Clone the repository
git clone https://github.com/CyberForgeEx-Labs/ASM-Scratchpad.git
cd ASM-Scratchpad

# 2. Build every module into build/
make

# 3. Run one module
./build/hello_64

# 4. Build + run the non-interactive modules and check exit codes
make test

# 5. Clean all build artifacts
make clean
```

To build and run a single module by hand:

```bash
# 64-bit
nasm -f elf64 "Basic Operations/hello_world/hello_64.asm" -o hello_64.o
ld hello_64.o -o hello_64
./hello_64

# 32-bit
nasm -f elf32 "Basic Operations/hello_world/hello_32.asm" -o hello_32.o
ld -m elf_i386 hello_32.o -o hello_32
./hello_32
```

## Module Reference

Run commands assume the modules were built with `make` (binaries live in `build/`).

| Module | Topic / concept | Arch | Run command |
| :--- | :--- | :---: | :--- |
| `Basic Operations/hello_world/hello_32.asm` | Hello world via `write`/`exit` (`int 0x80`) | x86 | `./build/hello_32` |
| `Basic Operations/hello_world/hello_64.asm` | Hello world via `write`/`exit` (`syscall`) | x64 | `./build/hello_64` |
| `Basic Operations/registers/register_swap_32.asm` | XOR register swap (no temp) | x86 | `./build/register_swap_32` |
| `Basic Operations/registers/register_swap_64.asm` | XOR register swap (no temp) | x64 | `./build/register_swap_64` |
| `Basic Operations/arithmetic/arithmetic_32.asm` | add/sub/imul/div + flags | x86 | `./build/arithmetic_32` |
| `Basic Operations/arithmetic/arithmetic_64.asm` | add/sub/imul/div + flags | x64 | `./build/arithmetic_64` |
| `Memory Operations/Stack-Basics/stack_ops_32.asm` | push/pop + stack frame | x86 | `./build/stack_ops_32` |
| `Memory Operations/Stack-Basics/stack_ops_64.asm` | push/pop + stack frame | x64 | `./build/stack_ops_64` |
| `Memory Operations/Heap-Allocation/heap_alloc_32.asm` | dynamic memory via `brk` | x86 | `./build/heap_alloc_32` |
| `Memory Operations/Heap-Allocation/heap_alloc_64.asm` | dynamic memory via `brk` | x64 | `./build/heap_alloc_64` |
| `Memory Operations/Buffer-Overflow/vulnerable_32.asm` | stack buffer overflow demo | x86 | `./build/vulnerable_32` |
| `Memory Operations/Buffer-Overflow/vulnerable_64.asm` | stack buffer overflow demo | x64 | `./build/vulnerable_64` |
| `Syscall Operations/Read-Write/file_io_32.asm` | `open`/`write`/`close` | x86 | `./build/file_io_32` |
| `Syscall Operations/Read-Write/file_io_64.asm` | `open`/`write`/`close` | x64 | `./build/file_io_64` |
| `Syscall Operations/Execve/exec_shell_32.asm` | `execve("/bin/sh")` | x86 | `./build/exec_shell_32` |
| `Syscall Operations/Execve/exec_shell_64.asm` | `execve("/bin/sh")` | x64 | `./build/exec_shell_64` |
| `Syscall Operations/Socket Basics/simple_tcp_server_32.asm` | socket/bind/listen/accept | x86 | `./build/simple_tcp_server_32` |
| `Syscall Operations/Socket Basics/simple_tcp_server_64.asm` | socket/bind/listen/accept | x64 | `./build/simple_tcp_server_64` |
| `Advanced Operations/Shellcode/execve_shellcode_32.asm` | null-free execve shellcode | x86 | `./build/execve_shellcode_32` |
| `Advanced Operations/Shellcode/execve_shellcode_64.asm` | null-free execve shellcode | x64 | `./build/execve_shellcode_64` |
| `Advanced Operations/Format Strings/format_vuln_32.asm` | format-string vulnerability (`printf`) | x86 | `./build/format_vuln_32` |
| `Advanced Operations/Format Strings/format_vuln_64.asm` | format-string vulnerability (`printf`) | x64 | `./build/format_vuln_64` |
| `Advanced Operations/ROP Gadgets/rop_example_32.asm` | ROP chain setup (overflow + gadgets) | x86 | `./build/rop_example_32` |
| `Advanced Operations/ROP Gadgets/rop_example_64.asm` | ROP chain setup (overflow + gadgets) | x64 | `./build/rop_example_64` |

Notes:

- `exec_shell_*` and `execve_shellcode_*` spawn an interactive shell — run them
  manually, not via `make test`.
- `simple_tcp_server_*` bind to `0.0.0.0:4444` and block on `accept()` — connect
  with `nc 127.0.0.1 4444` and stop it with `Ctrl-C`.
- `vulnerable_*`, `format_vuln_*`, and `rop_example_*` are **intentionally
  vulnerable** demonstrations. Run them only in a controlled environment.

## Debugging Tips

```bash
# Step through a module under GDB
gdb ./build/hello_64
(gdb) break _start
(gdb) run
(gdb) info registers          # dump registers
(gdb) x/16xb $rsp             # inspect the stack
(gdb) x/s $rsi                # inspect the string in RSI
(gdb) stepi                   # single-step one instruction

# Trace the syscalls a module makes
strace ./build/exec_shell_64
strace -e write ./build/hello_64

# Disassemble a built binary (Intel syntax)
objdump -d -M intel ./build/hello_64

# Generate an assembly listing with machine-code bytes
nasm -f elf64 -l hello_64.lst "Basic Operations/hello_world/hello_64.asm" -o hello_64.o
```

For 32-bit binaries on a 64-bit host, install `gdb-multiarch` (or the 32-bit gdb
package for your distro) and use `set architecture i386` / `set disassembly-flavor intel`.

## Learning Path

1. **Basics** — hello-world, registers, arithmetic (syscall and register fundamentals).
2. **Memory** — stack operations first, then heap, then the buffer-overflow demos.
3. **System calls** — file I/O, then `execve`, then sockets.
4. **Advanced** — shellcode, format strings, and ROP (only after the above).

## Disclaimer

This repository contains educational material about security vulnerabilities and
exploitation techniques. All examples are provided **for educational purposes only**.

- Only use these techniques in controlled, authorized environments.
- Never attempt exploitation on systems you don't own or have explicit permission to test.
- Understand and comply with applicable laws and regulations.

## License

Released under the [MIT License](LICENSE). Copyright (c) 2025 Vasan Dilaksan.
