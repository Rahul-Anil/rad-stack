---
name: ship
description: Take finished work to a pull request, and merge it when authorized. Use when the user says "make a PR", "open a PR", "ship it", "merge it" or "through to merge".
---

# Ship

## Where to stop

| The user says | Stop when |
|---|---|
| "Make a PR", "open a PR" | The PR is ready to merge. Never merge or turn on auto-merge. |
| "Ship it", "merge it", "through to merge" | The PR is merged. Do not ask again. |

Merge approval covers only the PRs that the user means. It does not cover a deploy or a release.
If a merge starts a deploy or a release automatically, ask first.

## Steps

1. **Check the work.** Compare it with the issue and the approved mockup. List each gap. Run the checks that the repo uses.
2. **Show it.** For a UI change, start a local version and give the user the link. For "make a PR", wait for the user to try it. For "ship it", continue.
3. **Open the PR.** Update the branch from the base branch. Look for an existing PR. Write the PR with `track-work`.
4. **Review.** Get the reviews that `models` requires. Fix real findings and prove each fix.
5. **Watch.** Use `babysit-pr`. For failed CI, find the cause, fix it and add the PR comment from `track-work`.
6. **Finish.** Stop or merge, as the table says. Use the normal merge method of the repo. Never bypass a required check.
7. **After a merge.** Update the local base branch and the issue. Keep uncommitted work safe.

## Ready to merge

All of these are true for the latest commit:

- The required checks pass.
- The reviews are complete and no serious finding is open.
- No person still requests changes.
- The branch has no conflicts.
- The evidence in the PR matches the final version.

## More than one PR

Combine PRs only if they are related, or if the user asks. Keep one commit for each change, so that each one is easy to undo.
Merge in order of dependency. Check the next PR again after each merge.

## Report

Give the PR link, its state, the proof, and anything that did not merge with the reason.
