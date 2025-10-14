# Assembly Basic Operations

## Overview
This project contains implementations of basic operations in assembly language, supporting both 32-bit and 64-bit architectures. The code is organized into different directories, each focusing on a specific aspect of assembly programming.

## Project Structure
- **Basic Operations/**
  - **arithmetic/**
    - `arithmetic_32.asm`: 32-bit arithmetic operations.
    - `arithmetic_64.asm`: 64-bit arithmetic operations.
  - **hello_world/**
    - `hello_32.asm`: 32-bit "Hello World" program.
    - `hello_64.asm`: 64-bit "Hello World" program.
  - **registers/**
    - `register_swap_32.asm`: 32-bit register swapping operations.
    - `register_swap_64.asm`: 64-bit register swapping operations.
- **README.md**: This file, providing an overview and instructions.

## Getting Started
1. Ensure you have an assembler (e.g., NASM) and a linker installed.
2. Navigate to the desired directory (e.g., `arithmetic` or `hello_world`).
3. Assemble the `.asm` files using the appropriate command for your assembler (e.g., `nasm -f elf32 arithmetic_32.asm -o arithmetic_32.o` for 32-bit).
4. Link the object files to create an executable (e.g., `ld -m elf_i386 arithmetic_32.o -o arithmetic_32`).
5. Run the executable (e.g., `./arithmetic_32`).

## Usage
- Modify the `.asm` files to experiment with different operations.
- Test both 32-bit and 64-bit versions to compare behavior across architectures.
