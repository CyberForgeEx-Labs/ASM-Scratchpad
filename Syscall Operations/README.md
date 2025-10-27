# Memory Operations

## Overview
This project contains implementations of memory-related operations and vulnerabilities in assembly language, supporting both 32-bit and 64-bit architectures. The code is organized into different directories, each focusing on a specific aspect of memory management and security concepts in assembly programming.

## Project Structure
- **Memory Operations/**
  - **Buffer-Overflow/**
    - `vulnerable_32.asm`: 32-bit buffer overflow demonstration.
    - `vulnerable_64.asm`: 64-bit buffer overflow demonstration.
  - **Heap-Allocation/**
    - `heap_alloc_32.asm`: 32-bit heap allocation operations.
    - `heap_alloc_64.asm`: 64-bit heap allocation operations.
  - **Stack-Basics/**
    - `stack_ops_32.asm`: 32-bit stack operations.
    - `stack_ops_64.asm`: 64-bit stack operations.
- **README.md**: This file, providing an overview and instructions.

## Getting Started
1. Ensure you have an assembler (e.g., NASM) and a linker installed.
2. Navigate to the desired directory (e.g., `Buffer-Overflow` or `Heap-Allocation`).
3. Assemble the `.asm` files using the appropriate command for your assembler (e.g., `nasm -f elf32 vulnerable_32.asm -o vulnerable_32.o` for 32-bit).
4. Link the object files to create an executable (e.g., `ld -m elf_i386 vulnerable_32.o -o vulnerable_32`).
5. Run the executable (e.g., `./vulnerable_32`).

## Usage
- Modify the `.asm` files to experiment with different memory operations.
- Test both 32-bit and 64-bit versions to compare behavior across architectures.
- **Warning**: The buffer overflow examples are for educational purposes only. Use them in a controlled environment to understand security vulnerabilities.

## Topics Covered
- **Buffer Overflow**: Understanding stack-based buffer overflow vulnerabilities
- **Heap Allocation**: Dynamic memory allocation and management
- **Stack Operations**: Stack manipulation, push/pop operations, and stack frame management
