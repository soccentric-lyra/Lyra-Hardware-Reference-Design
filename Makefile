# Standard fleet entry point for the hardware reference design.
#
# This repository holds KiCad electrical sources, FreeCAD mechanical sources
# and documentation; it has no automated build step yet.

SHELL := /bin/sh
.DEFAULT_GOAL := help

.PHONY: all build rebuild clean help

all: build

build:
	@echo "Lyra-Hardware-Reference-Design: nothing to build (hardware design sources)."

rebuild: clean
	@"$(MAKE)" --no-print-directory build

clean:
	@echo "Lyra-Hardware-Reference-Design: nothing to clean."

help:
	@echo "Lyra-Hardware-Reference-Design — available targets:"
	@echo "  make build    Print a no-op build message"
	@echo "  make rebuild  Clean, then build (no-op)"
	@echo "  make clean    Print a no-op clean message"
	@echo "  make help     Show this help"

# Standard fleet targets: every repository exposes setup/build/test/lint.
.PHONY: setup
setup:
	@echo "Lyra-Hardware-Reference-Design: not applicable: this repository has no setup step."

.PHONY: test
test:
	@echo "Lyra-Hardware-Reference-Design: not applicable: this repository has no test step."

.PHONY: lint
lint:
	@echo "Lyra-Hardware-Reference-Design: not applicable: this repository has no lint step."

# Standard fleet target: run the same stages as .basecamp.yml locally.
.PHONY: ci
ci: ## Run the Basecamp pipeline stages locally (setup, build, test, lint)
	@./bootstrap.sh
