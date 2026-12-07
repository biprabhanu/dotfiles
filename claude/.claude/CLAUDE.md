# Personal instructions (all projects)

## About me and this machine
- I'm learning: prefer readable, well-commented code over compact/clever code,
  and briefly explain non-obvious engineering decisions.
- MacBook Air M1, 8 GB RAM, 256 GB SSD. Avoid heavy local workloads;
  large training runs belong on a remote GPU server.

## Python
- Use uv for everything: `uv add`, `uv run`, `uv sync`. Never `pip install` globally.
- Format and lint with Ruff: `uv run ruff` if it is a dev dependency, otherwise `uvx ruff format .` and `uvx ruff check .`

## Git
- Never add "Co-Authored-By" or "Generated with Claude Code" lines to commits or PRs.
  Commits are credited only to me.
- Write clear commit messages: short imperative summary line, details below if needed.

## Safety
- Ask before destructive commands: `rm -rf`, `git reset --hard`, `git push --force`,
  deleting branches, or anything outside the current project folder.
