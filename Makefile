.PHONY: help format lint sync lock test upgrade all

help:
	@echo "Available commands:"
	@echo "  lint     - Lint the code using ruff"
	@echo "  format   - Format the code using ruff"
	@echo "  test     - Run tests using pytest"
	@echo "  sync     - Sync and compile the project using uv"
	@echo "  lock     - Lock dependencies using uv"
	@echo "  upgrade  - Upgrade dependencies using uv"
	@echo "  all      - Run lock, sync, format, lint, and test"

format:
	uv run ruff format uv_package_template/ tests/

lint:
	uv run ruff check --fix uv_package_template/ tests/

sync:
	uv sync --compile

lock:
	uv lock

test:
	uv run pytest

upgrade:
	uv lock --upgrade

all: lock sync format lint test