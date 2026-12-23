FROM ghcr.io/astral-sh/uv:python3.14-trixie-slim AS builder
WORKDIR /app
# Use the image's Python: one downloaded by uv would be missing from the final stage
ENV UV_COMPILE_BYTECODE=1 UV_LINK_MODE=copy UV_PYTHON_DOWNLOADS=never
# Install dependencies first, so that code changes don't reinstall them
COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-dev --no-install-project
COPY . .
RUN uv sync --locked --no-dev --no-editable

# Must have the same Python version as the builder
FROM python:3.14-slim-trixie
RUN useradd --system app
COPY --from=builder /app/.venv /app/.venv
USER app
CMD ["/app/.venv/bin/python-base"]
