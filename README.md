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

CI runs the same commands on every pull request and push to `main`.

## Container

```sh
docker build -t python-base .
docker run --rm python-base
```

## Starting a new project

1. Change `name`, `description`, `authors` and the `[project.scripts]` entry in `pyproject.toml`, rename `src/python_base` to match the new name (with underscores), rewrite this README, and update the copyright holder in `LICENSE` (or replace the license and the `license` field).
2. The `Private :: Do Not Upload` classifier makes PyPI reject the package. Remove it if the project is meant to be published.
3. Follow the setup steps above. `uv sync` updates `uv.lock` with the new name and installs the package in editable mode.
4. Apply the GitHub settings, which a new repository does not copy from its template. These allow squash merges only, and turn on secret scanning with push protection, Dependabot alerts and security updates, private vulnerability reporting (which `SECURITY.md` points to), and CodeQL code scanning:

   ```sh
   gh repo edit --enable-squash-merge --enable-merge-commit=false --enable-rebase-merge=false --delete-branch-on-merge \
     --enable-secret-scanning --enable-secret-scanning-push-protection
   gh api -X PUT 'repos/{owner}/{repo}/vulnerability-alerts'
   gh api -X PUT 'repos/{owner}/{repo}/automated-security-fixes'
   gh api -X PUT 'repos/{owner}/{repo}/private-vulnerability-reporting'
   gh api -X PATCH 'repos/{owner}/{repo}/code-scanning/default-setup' -f state=configured
   ```

5. Protect `main`: require a pull request with passing CI, allow squash merges only, and block force-pushes and deletion. This needs a public repository or GitHub Pro.

   ```sh
   gh api -X POST 'repos/{owner}/{repo}/rulesets' --input .github/rulesets/protect-main.json
   ```
