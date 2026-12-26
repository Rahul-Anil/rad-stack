---
name: python-code
description: Rules for Python code. Use before you write, change or review Python, or set up a Python project.
---

# Python code

Follow the tools and versions of the repo first. Use these defaults if the repo has no rule.

## Types

- Type every function, including `-> None`. The code must pass `mypy` in strict mode.
- Do not use `Any`. Use `object` and narrow it, a `Protocol`, a generic, or a `TypedDict`.
- Do not use bare `dict` or `list` for structured data. Use a frozen `dataclass`, or the validation library of the repo for external data.
- Use `Literal` or an `Enum` for a fixed set of values. Use `NewType` for IDs that are easy to mix up.
- If `# type: ignore` is unavoidable, name the error code and give the reason.

## Structure

- Validate external data at the edge: requests, files, environment variables and model output.
- Keep business logic free of web, database and vendor code. Only a named adapter imports a vendor client.
- Lower layers do not import higher layers, and services do not import each other. Enforce this with `import-linter`.
- Keep a module below 1,000 lines. Split it by responsibility. Do not create an import cycle to do this.

## Behavior

- Catch the specific exception. Never hide one. Use `raise ... from error` to keep the cause.
- Use `with` for files, connections and locks. Set a timeout on each network call.
- Do not block the event loop in `async` code. Keep a reference to each task and handle its failure.
- Do not use mutable default arguments. Use time-zone-aware dates.
- Use `logging`, not `print`, in services. Never log secrets or personal data.

## Tests

- Use `pytest` with strict markers. Mark tests that need a database, browser or live model.
- Test behavior that a user of the code can see. Replace only external systems with fakes.
- Do not use `sleep` in a test. Wait for the condition.

## Before you finish

Use the commands of the repo. If there are none, run:

```sh
uv run ruff format .
uv run ruff check .
uv run mypy .
uv run lint-imports   # if the repo has import contracts
uv run pytest
```

Run the import checks locally, not only in CI. Do not add a dependency for something that the standard library does well.
