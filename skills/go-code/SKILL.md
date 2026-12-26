---
name: go-code
description: Rules for Go code. Use before you write, change or review Go, or set up a Go project.
---

# Go code

Follow the tools and versions of the repo first. Use these defaults if the repo has no rule.

## Types

- Do not use `any` or `interface{}` for data that has a known shape. Use a struct, a small interface or a generic.
- Use a named type for IDs and fixed sets of values.
- Decode external data into a struct and validate it at the edge.
- Use the two-value form of a type assertion: `v, ok := x.(T)`.

## Structure

- Put private packages in `internal/`. Keep `main` small.
- Name a package for what it provides. Do not create `utils` or `common`.
- Define an interface where you use it, not where you implement it. Keep it small. Add one only when you need it.
- Accept interfaces and return concrete types. Pass dependencies in. Do not use global state.

## Errors

- Handle each error once: return it or log it, not both.
- Add context and keep the cause: `fmt.Errorf("load user %s: %w", id, err)`.
- Use `errors.Is` and `errors.As`. Do not compare error text.
- Do not use `panic` for normal failures.

## Concurrency

- Pass `context.Context` as the first parameter to calls that wait. Do not store it in a struct.
- Know how each goroutine stops before you start it. Use `errgroup` for a group that can fail.
- Set timeouts on HTTP clients and servers. Close each response body.
- Protect shared state with a mutex, or give it one owner.

## Tests

- Use table tests with clear case names when the cases share one shape.
- Test behavior through the public API. Use `t.Context()` or `t.Cleanup` for clean-up.
- Run tests with the race detector.

## Before you finish

Use the commands of the repo. If there are none, run:

```sh
gofmt -l .
go vet ./...
golangci-lint run   # if installed
go test -race ./...
go mod tidy
```

Do not add a dependency for something that the standard library does well.
