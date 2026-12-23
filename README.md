# python-base

Minimal Python project template using uv, ruff, ty and pytest.

## Setup

The only prerequisite is [uv](https://docs.astral.sh/uv/getting-started/installation/), which installs the right Python version itself.

```sh
uv sync
uv run pre-commit install
```

## Usage

```sh
uv run pytest                      # run tests
uv run pre-commit run --all-files  # lint, format and type check
```

CI runs the same commands, and builds and runs the container, on every pull request and push to `main`.

## Container

```sh
docker build -t python-base .
docker run --rm python-base
```

## Starting a new project

1. Change `name`, `description`, `authors` and the `[project.scripts]` entry in `pyproject.toml`, rename `src/python_base` to match the new name (with underscores), update the imports and expected text in `tests/` and the command in the `Dockerfile`'s `CMD`, rewrite this README, and update the copyright holder in `LICENSE` (or replace the license and the `license` field).
2. The `Private :: Do Not Upload` classifier makes PyPI reject the package. Remove it if the project is meant to be published.
3. Follow the setup steps above. `uv sync` updates `uv.lock` with the new name and installs the package in editable mode.
