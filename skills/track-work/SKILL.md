---
name: track-work
description: Write and maintain issues, pull requests and progress updates. Use before you create or edit an issue, open or update a PR, report progress on tracked work, or change a PR after failed CI or human review.
---

# Track work

The tracker must show the true state of the work without the chat history.

## Find the tracker

Use the tracker that the repo already uses and that you are connected to, for example GitHub, GitLab or Linear.
If you cannot tell which one it is, or you have no access, ask. Do not start a second tracker.
Search for an existing issue before you create one.

## Issues

Every issue has these parts:

- **Problem:** what is wrong or missing, who it affects, and why it matters.
- **Spec:** the behavior to build, including edge cases and error states.
- **Out of scope:** what this issue does not cover.
- **Done when:** a checklist that a person can test.
- **Decisions:** choices already made, with the reason.
- **Difficulty:** a score from 1 to 4 with a short reason. See the `models` skill.

A UI feature also needs:

- The approved mockup. If no mockup is approved, attach the options and mark the issue as waiting for a choice.
- The empty, loading and error states, if they apply.

A bug also needs:

- Steps to reproduce, the expected result, the actual result, and the environment.
- A screenshot, or a video if the bug needs more than one step to see.
- For a Playwright failure: the test name, the error, and the failure screenshot and video from the test output.
- For a bug with nothing to see, the log or failing output replaces the screenshot.

If you cannot capture the evidence, say so in the issue and give the reason. Never leave it out silently.

## Keep issues current

Update the issue when one of these events occurs:

- Work starts, or a PR opens.
- The spec, the scope or a decision changes. Edit the spec itself, so that it is always correct.
- Work blocks or unblocks. Name the blocker.
- You find related work. Create an issue and link it.
- Work finishes, or we abandon it. Give the result and close the issue if you have approval to finish the work.

Keep one status comment and edit it. Do not post a new comment for each small step, because each one notifies people.
Do not overwrite text that another person wrote. Add to it or comment.

## Pull requests

Start with the problem in plain words. Then give the full solution:

- **Problem:** what was wrong, with a link to the issue.
- **Solution:** how it works now, the cause of the bug if there was one, and why you chose this approach.
- **What changed:** the behavior and the main parts of the code. Do not list every file.
- **Evidence:** see the table.
- **Verification:** what you ran and the result. State what you did not test.
- **Risks and follow-ups:** only if there are some.

| Change | Evidence |
|---|---|
| New UI | Screenshot of the feature |
| Changed UI | Before and after, same page, data and screen size |
| Flow with more than one step, animation or timing | Video of the full flow |
| No visible change | Test output, or a before and after measurement |

Capture the "before" state before you edit the code.
If later commits change the UI, replace the evidence. It must match the latest commit.

## Changes after the PR opens

After you push a fix for failed CI or a human review, add one comment for that round:

```md
**Changed after:** failed CI | review by <reviewer>
**What failed or was asked:** <summary, with a link to the run or comment>
**Cause:** <root cause, for a CI failure>
**Change:** <what you did> (<commit>)
**Evidence:** <passing check, screenshot or video>
```

- Reply in the review thread too, if the reviewer used one.
- If you disagree with a request, give your reason. Do not ignore it.
- If a rerun passed with no code change, say that and give proof of the infrastructure fault.
- Update the PR description if the solution changed.

## Attach files

On GitHub, use `--attach` with `gh issue create`, `gh issue edit`, `gh issue comment`, `gh pr create`, `gh pr edit` or `gh pr comment`:

```sh
gh pr edit 23 --attach './before.png#Before' --attach './after.png#After'
```

If `--attach` is not available, update `gh`. On another provider, use its own upload. Do not commit evidence files to the repo.
After you upload, make sure that the images and videos open.

Before you attach a file, look at it. Remove secrets, customer data and private details. Use test data for captures.
