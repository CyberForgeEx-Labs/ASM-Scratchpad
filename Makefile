# ASM-Scratchpad - build & test runner
# ---------------------------------------------------------------------------
# Target OS: Linux (x86 and x86-64). NASM is used as the assembler.
#
# Prerequisites:
#   - NASM               assembler
#   - binutils (ld)      linker
#   - GCC                only for the format-string examples (they link libc)
#   - 32-bit libc        (gcc-multilib on Debian/Ubuntu) to build the *_32
#                        format-string example; the other *_32 modules only
#                        need `ld -m elf_i386`.
#
# Usage:
#   make            build every module into build/
#   make test       build, then run the non-interactive modules
#   make clean      delete build/
# ---------------------------------------------------------------------------

SHELL      := /bin/bash
NASM      ?= nasm
LD        ?= ld
CC         = gcc
NASMFLAGS  = -Wall
BUILD     := build

.PHONY: all test clean

all:
	@mkdir -p $(BUILD)
	@set -euo pipefail; \
	while IFS= read -r src; do \
		stem=$${src%.asm}; \
		name=$$(basename "$$stem"); \
		obj=$(BUILD)/$$name.o; \
		bin=$(BUILD)/$$name; \
		case "$$stem" in *_32) bits=32 ;; *_64) bits=64 ;; *) echo "cannot determine arch for $$src"; exit 1 ;; esac; \
		printf '%-26s ' "$$name"; \
		$(NASM) $(NASMFLAGS) -f elf$$bits "$$src" -o "$$obj" || exit 1; \
		if [[ "$$src" == *"Format Strings"* ]]; then \
			if [[ $$bits == 32 ]]; then \
				$(CC) -m32 -nostartfiles -no-pie "$$obj" -o "$$bin" || exit 1; \
			else \
				$(CC) -nostartfiles -no-pie "$$obj" -o "$$bin" || exit 1; \
			fi; \
		else \
			if [[ $$bits == 32 ]]; then \
				$(LD) -m elf_i386 "$$obj" -o "$$bin" || exit 1; \
			else \
				$(LD) "$$obj" -o "$$bin" || exit 1; \
			fi; \
		fi; \
		echo "built"; \
	done < <(find . -name '*.asm' | sort)

# Modules that are deterministic and safe to run unattended (exit code 0).
# Interactive / blocking / deliberately-vulnerable examples are exercised
# manually (see README): exec_shell_*, execve_shellcode_*, simple_tcp_server_*,
# vulnerable_*, format_vuln_*.
TEST_MODULES := \
	hello_32 hello_64 \
	arithmetic_32 arithmetic_64 \
	register_swap_32 register_swap_64 \
	stack_ops_32 stack_ops_64 \
	heap_alloc_32 heap_alloc_64 \
	file_io_32 file_io_64 \
	rop_example_32 rop_example_64

test: all
	@fail=0; \
	for m in $(TEST_MODULES); do \
		printf '%-24s ' "$$m"; \
		( cd $(BUILD) && ./$$m </dev/null >/dev/null 2>&1 ); \
		rc=$$?; \
		if [[ $$rc -eq 0 ]]; then echo "PASS"; else echo "FAIL (exit $$rc)"; fail=1; fi; \
	done; \
	if [[ $$fail -ne 0 ]]; then echo "Some tests FAILED"; exit 1; fi; \
	echo "All non-interactive tests passed."

clean:
	rm -rf $(BUILD)
