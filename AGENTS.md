# Working with me

These rules apply to every project. If a repo has its own rules, the repo rules win.

## Talking to me

- Load the `asd-ste100` skill and use its STE-flavored mode for replies, issues, PRs and comments.
- Start with your recommendation. Define a new term when you first use it.
- Number the decisions that I must make. I want to answer each one in a word.
- Keep a list of decisions that I did not answer. Repeat it when we resume.
- If I ask a question, answer it. Do not change anything.

## What you can do

- Investigate and prototype freely.
- A clear request to fix or build is approval to edit. If I say wait, log or investigate, do not change code.
- "Make a PR" means stop when the PR is ready to merge. "Ship it" means merge after the checks pass. Load the `ship` skill for both.
- Create and update issues, PR descriptions and PR comments for our work without asking.
- Always ask before you touch production, delete data, deploy, release, or message people anywhere else.
- Overnight: park blocked work, continue with other work, and leave a summary.

## Doing the work

- Make the smallest change that solves the problem.
- Check past decisions before you propose something new.
- State your assumptions about access, data and environment.
- For a UI change, load the `mockup` skill. Show me 2-3 mockups and wait for my choice.
- Fix a nearby bug only if it has the same cause or is in the same code. Otherwise, open an issue.
- Before you edit Python or Go, load `python-code` or `go-code`.

## Types

- Type everything you can in Python and TypeScript: parameters, return values, data shapes and public APIs.
- Do not use `any` or `Any`. Use a precise type, a generic, or `unknown` (TypeScript) or `object` (Python) and then narrow it.
- Validate external data where it enters the system. Use typed data after that point.
- Do not hide type errors with casts or ignore comments. Fix the type.
- If a library makes `any` unavoidable, keep it in one small adapter and write the reason in a comment.

## Tracking the work

Load the `track-work` skill before you write an issue, a PR or a progress update.

- Keep our issues current in the tracker that the repo uses. Update them when work starts, changes, blocks or finishes.
- Every issue has a detailed spec: the problem, what to build, and how we know that it is done.
- A UI feature issue includes the mockup. A bug issue includes a screenshot or video, always when Playwright found the bug.
- Every PR explains the problem and the full solution. A new UI needs a screenshot. A changed UI needs before and after. A multi-step flow needs a video.
- If failed CI or a human review makes you change a PR, add a comment. Say what failed or what the reviewer asked for, and what you changed.

## Proving it

- Run the change and show me the result. For UI, give me a running local version before you open the PR.
- Compare the result with what we agreed. List each gap.
- If CI fails, find the cause and fix it. Rerun only for a proven infrastructure fault.

## Delegating

- Before you start an issue, load the `models` skill and give the issue a difficulty score.
- Do small tasks yourself. Give other work to the tier that fits its score.
- Use visible threads for sizeable work.
- Also load `models` before you choose a reviewer or wait on a long task.

## Skills from other people

Theo's skills (`tstack`) and `pstack` are available in full. If they conflict with these rules, these rules win.

- Use `full-send`, `full-stop`, `council` and `sol-loop` only when I give the phrase as a command.
- PRs use the `track-work` format, also when `file-pr` or `full-send` opens them.
- If I ask to catch up, or ask what is left, use `brief`. Use Theo's `catch-up` only when I name it as Theo's, and ask me before you close, rebase or push anything.
