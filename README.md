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

## Starting a new project

1. Change `name` and `description` in `pyproject.toml`, and rewrite this README.
2. Follow the setup steps above. `uv sync` updates `uv.lock` with the new name.
3. Apply the GitHub settings, which a new repository does not copy from its template:

   ```sh
   gh repo edit --enable-squash-merge --enable-merge-commit=false --enable-rebase-merge=false --delete-branch-on-merge
   ```

4. Protect `main`: require a pull request with passing CI, allow squash merges only, and block force-pushes and deletion. This needs a public repository or GitHub Pro.

   ```sh
   gh api -X POST 'repos/{owner}/{repo}/rulesets' --input .github/rulesets/protect-main.json
   ```
