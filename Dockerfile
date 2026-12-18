FROM ghcr.io/astral-sh/uv:python3.14-trixie-slim
WORKDIR /app
ENV UV_COMPILE_BYTECODE=1 UV_LINK_MODE=copy
COPY . .
RUN uv sync --locked --no-dev --no-editable
CMD ["/app/.venv/bin/python-base"]
