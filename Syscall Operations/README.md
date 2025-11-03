# Syscall Operations

## Overview
This folder contains implementations of system call operations in assembly language, supporting both 32-bit and 64-bit architectures. The code is organized into different directories, each focusing on a specific aspect of system-level programming and I/O operations in assembly.

## Project Structure
- **Syscall Operations/**
  - **Execve/**
    - `exec_shell_32.asm`: 32-bit shell execution using execve syscall.
    - `exec_shell_64.asm`: 64-bit shell execution using execve syscall.
  - **Read-Write/**
    - `file_io_32.asm`: 32-bit file input/output operations.
    - `file_io_64.asm`: 64-bit file input/output operations.
  - **Socket-Basics/**
    - `simple_tcp_server_32.asm`: 32-bit TCP server implementation.
    - `simple_tcp_server_64.asm`: 64-bit TCP server implementation.
- **README.md**: This file, providing an overview and instructions.

## Getting Started
1. Ensure you have an assembler (e.g., NASM) and a linker installed.
2. Navigate to the desired directory (e.g., `Execve` or `Socket-Basics`).
3. Assemble the `.asm` files using the appropriate command for your assembler (e.g., `nasm -f elf32 exec_shell_32.asm -o exec_shell_32.o` for 32-bit).
4. Link the object files to create an executable (e.g., `ld -m elf_i386 exec_shell_32.o -o exec_shell_32`).
5. Run the executable (e.g., `./exec_shell_32`).

## Usage
- Modify the `.asm` files to experiment with different syscall operations.
- Test both 32-bit and 64-bit versions to compare behavior across architectures.
- **Warning**: The execve examples spawn system shells and should be used carefully in a controlled environment for educational purposes only.

## Topics Covered
- **Execve**: Executing programs and spawning shells using the execve system call
- **File I/O**: Reading from and writing to files using read/write syscalls
- **Socket Programming**: Creating TCP servers, socket operations, and network communication
