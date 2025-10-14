<h1 align="center">
  Assembly Security Practices
</h1>

A collection of Assembly language practice code focused on understanding system calls, memory architecture, and low-level mechanics as a foundation for security analysis. This repository is inspired by *The Art of Exploitation* by Jon Erickson, which emphasizes hands-on learning of low-level programming to uncover vulnerabilities and build secure systems.

## Overview

This repository serves as a practical resource for developers, security researchers, and enthusiasts interested in diving into Assembly language (primarily x86 and x86-64) with a security-oriented perspective. By exploring core concepts like system calls, memory management, and low-level operations, you'll gain insights into how software interacts with hardware and operating systems—essential knowledge for vulnerability analysis, exploit development, and defensive programming.

The code examples are designed to be simple, educational, and progressively challenging. They demonstrate fundamental techniques while highlighting potential security pitfalls, such as buffer overflows, format string vulnerabilities, and shellcode injection.

## Goals

- **Build Foundational Skills**: Master Assembly basics, including registers, instructions, and syntax.
- **Understand System Interactions**: Learn how Assembly code interfaces with the OS via system calls.
- **Explore Security Implications**: Analyze memory layouts, stack/heap dynamics, and common exploitation vectors.
- **Hands-On Practice**: Provide runnable code snippets for experimentation in a safe, controlled environment.
- **Inspire Further Learning**: Encourage users to extend examples for real-world security scenarios, like reverse engineering or penetration testing.

## Features

- **Curated Examples**: Code organized by topics, from basic "Hello World" to advanced topics like custom shellcode.
- **Cross-Platform Focus**: Primarily Linux-based (using NASM assembler).
- **Security Annotations**: Comments in code explaining security-relevant aspects, such as address space layout randomization (ASLR) bypass or return-oriented programming (ROP) basics.
- **Build Scripts**: Simple Makefiles or shell scripts for compiling and running examples.
- **Resources Section**: Links to tools, books, and tutorials for deeper dives.

## Prerequisites

To get the most out of this repository, you'll need:
- **Operating System**: Linux (e.g., Ubuntu) is recommended for native system call support.
- **Assembler**: NASM (Netwide Assembler) – Install via `sudo apt install nasm` on Debian-based systems.
- **Linker**: GNU ld (usually pre-installed on Linux).
- **Debugger**: GDB (GNU Debugger) for stepping through code – Install via `sudo apt install gdb`.
- **Basic Knowledge**: Familiarity with C programming and basic command-line usage is helpful.

## Getting Started

1. **Clone the Repository**:
   ```console
   git clone https://github.com/CyberForgeEx/Assembly-Security-Practices.git
   ```

2. **Navigate to the Project**:
   ```console
   cd Assembly-Security-Practices
   ```

3. **Compile and Run an Example**:
   - Go to a specific example folder.
   - Assemble the code: `nasm -f elf32 example.asm -o example.o` (changed the switch based on architecture)
   - Link: `ld example.o -o example`.
   - Run: `./example`.
   - Debug: `gdb -q ./example`.

4. **Disable Security Features for Learning** (Optional, with Caution):
   - To observe vulnerabilities like buffer overflows, temporarily disable ASLR: `echo 0 | sudo tee /proc/sys/kernel/randomize_va_space`.
   - Remember to re-enable it afterward: `echo 2 | sudo tee /proc/sys/kernel/randomize_va_space`.

**Warning**: These examples are for educational purposes only. Do not run untrusted code on production systems, and always practice in isolated environments like virtual machines.

## Repository Structure

```
Assembly-Security-Practices/
├── basics/
│   ├── hello-world/          # Simple output via system calls
│   ├── registers/            # Manipulating CPU registers
│   └── arithmetic/           # Basic operations and flags
├── memory/
│   ├── stack-basics/         # Pushing/popping data on the stack
│   ├── heap-allocation/      # Dynamic memory with brk/sbrk
│   └── buffer-overflow/      # Demonstrating overflows and exploits
├── system-calls/
│   ├── read-write/           # File I/O operations
│   ├── execve/               # Spawning processes
│   └── socket-basics/        # Network programming in Assembly
├── advanced/
│   ├── shellcode/            # Writing position-independent code
│   ├── format-strings/       # Exploiting format vulnerabilities
│   └── rop-gadgets/          # Introduction to return-oriented programming
└── README.md                 # This file
```

Each subfolder contains:
- `.asm` files: Assembly source code with detailed comments.
- `README.md`: Topic-specific explanations, security notes, and run instructions.

## Inspiration

Main inspiration from *The Art of Exploitation* by Jon Erickson, a seminal book on low-level security. It adapts concepts from the book into standalone Assembly practices, encouraging users to explore exploitation techniques ethically.

## Resources

- **Books**: *The Art of Exploitation* (Jon Erickson), *Hacking: The Art of Exploitation* (same author).
- **Tools**: NASM Documentation, GDB Cheat Sheet, strace for syscall tracing.

## Disclaimer

The code in this repository is for learning only. Misuse for malicious purposes is strictly prohibited and may violate laws. Always conduct security research ethically and legally.

For questions or feedback, open an issue or contact me [mail](vasandilaksan@gmail.com).

Happy coding and stay secure!
