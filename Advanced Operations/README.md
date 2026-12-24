# Advanced Operations

## Overview
This project contains implementations of advanced exploitation techniques and security-related concepts in assembly language. It provides examples for both 32-bit and 64-bit architectures, designed for educational purposes to explore vulnerabilities and mitigation-bypass methods.

## Project Structure
- **Advanced Operations/**
  - **Format Strings/**
    - `format_vuln_32.asm`: 32-bit format string vulnerability demonstration.
    - `format_vuln_64.asm`: 64-bit format string vulnerability demonstration.
  - **ROP Gadgets/**
    - `rop_example_32.asm`: 32-bit Return-Oriented Programming (ROP) chain example.
    - `rop_example_64.asm`: 64-bit Return-Oriented Programming (ROP) chain example.
  - **Shellcode/**
    - `execve_shellcode_32.asm`: 32-bit `execve` shellcode implementation.
    - `execve_shellcode_64.asm`: 64-bit `execve` shellcode implementation.
- **README.md**: This file, providing an overview and instructions.

## Getting Started
1. Ensure you have an assembler (e.g., NASM) and a linker (e.g., ld) installed.
2. Navigate to the desired directory (e.g., `ROP Gadgets` or `Shellcode`).
3. Assemble the `.asm` files using the appropriate command (e.g., `nasm -f elf64 execve_shellcode_64.asm -o execve_shellcode_64.o` for 64-bit).
4. Link the object files to create an executable (e.g., `ld execve_shellcode_64.o -o execve_shellcode_64`).
5. Run the executable (e.g., `./execve_shellcode_64`). Note: Some examples may require being piped into a vulnerable program to test.

## Usage
- Modify the `.asm` files to experiment with different payloads and techniques.
- Test both 32-bit and 64-bit versions to understand architectural differences in exploitation.
- **Warning**: The examples in this repository are for educational and ethical research purposes only. Do not use them for malicious activities. Always test in a controlled, isolated environment.

## Topics Covered
- **Format String Vulnerabilities**: Understanding and exploiting vulnerabilities in functions like `printf`.
- **Return-Oriented Programming (ROP)**: Bypassing security measures like non-executable memory by chaining together existing code snippets (gadgets).
- **Shellcode**: Crafting compact, position-independent code used as a payload in exploitation.
