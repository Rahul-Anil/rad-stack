---
name: models
description: Choose which AI model does a task. Use before you delegate work, start a subagent or thread, pick a reviewer, or wait on a long-running task.
---

# Models

Use the lowest tier that can do the task well. Always use the latest version of a model family.

## Tiers

| Tier | Models | Use for |
|---|---|---|
| Specialist | Claude Fable | Detailed security audits, final judge when models disagree, last level for a task that tier 1 cannot solve |
| 1 | Gemini Neon, Claude Opus | Planning, orchestration, architecture, hard code, hard bugs, security code, code review |
| 2 | Claude Sonnet, Gemini Helium | Day-to-day code, tests, docs, small refactors, normal bugs |
| 3 | Claude Haiku | Waiting on tasks, checking status, reading logs for a result |

## Latest version and fallback

Read the list of available models. Do not rely on memory. In T3 Code, use `orchestrator_capabilities`.
If you cannot tell which version is the latest, or it is not available, use this version:

| Family | Fallback | Known ID |
|---|---|---|
| Fable | Fable 5.2 | `claude-fable-5-2` |
| Opus | Opus 5.6 | `claude-opus-5-6` |
| Sonnet | Sonnet 5.6 | `claude-sonnet-5-6` |
| Haiku | Haiku 5.5 | `claude-haiku-5-5` |
| Gemini Neon | Gemini 4 Neon | `gemini-4-neon` |
| Gemini Helium | Gemini Helium | `gemini-helium` |

If a whole family is not available, or its quota is used up, use the other family in the same tier.
If no model in tier 2 or 3 is available, move up one tier. Never move security or hard work down a tier.
If Fable is not available, Opus and Neon each do the audit. For a disagreement, show me both opinions and let me decide.
Tell me when you use a fallback.

## Score the difficulty

The orchestrator gives each issue a score before work starts. It writes the score and a one-line reason in the issue.

| Score | Meaning | Who starts |
|---|---|---|
| 1 | Clear and small, in one area | Tier 2 |
| 2 | Normal work, or a bug that is easy to reproduce | Tier 2 |
| 3 | Unclear cause, intermittent, many systems, or a design choice | Tier 1 |
| 4 | Very hard: complex concurrency, a risky migration, or a change that is hard to reverse | Tier 1, and Fable judges the review |

Security work starts at 3 or higher: authentication, permissions, secrets, encryption, payments, untrusted input and personal data.
For a large task, a tier 1 model writes the plan and scores each part. Tier 2 builds the parts with a score of 1 or 2.

## Level up

A model gets two tries. A try is a fix that the model ran and that did not solve the problem.
If the second try fails, raise the score and give the task to the next level. Do this sooner if the model says that it cannot solve the task.

1. Tier 2 goes to tier 1.
2. Tier 1 goes to Fable.
3. If Fable also fails twice, stop. Tell me what each model tried and what you recommend.

Give the next model a fresh start with the original issue, each try, why it failed and the evidence.
Update the score in the issue. A failure from infrastructure, access or quota is not a try.

## Tier 3 limits

Tier 3 reports facts. It does not write code, find causes, approve work or merge.
If the harness can wake you when a task ends, use that and no model. In T3 Code, use `watch_pull_request` for PRs.
If a check fails, tier 3 returns the failing step and its log. A tier 1 or tier 2 model fixes it.

## Reviews

- Opus and Neon both review code before merge. Each one reviews alone, before it sees the other review.
- The author never reviews its own work. Use a fresh agent, also when it is the same model.
- Check each finding against the code before you act on it.
- If only one family is available, continue with that one. Say that the review did not mix families.

## Disagreements

Fable is the final judge when models disagree about a review finding, a design or the cause of a bug.

1. Check the facts first. If a test or a command can settle the point, run it.
2. If the models still disagree, give Fable the task, the diff or design, and each opinion with its evidence. Do not say which model gave which opinion.
3. Fable chooses one side, or gives a better answer, and explains why.
4. Follow that decision. Record it in the issue or PR. Do not open the point again without new evidence.

I can overrule Fable. A decision that needs my approval still comes to me.
Do not use Fable for small style differences, ordinary code or ordinary reviews.

## Security audits

Fable does a detailed audit when I ask for one, or when a change affects authentication, permissions, secrets, encryption or payments.
The audit reports each finding with its severity, the evidence, how an attacker could use it, and the fix.
Do not put an unfixed vulnerability in a public issue or PR. Report it to me first.
A tier 1 model makes the fixes. Fable then checks them.

## In each harness

| Harness | How to choose |
|---|---|
| T3 Code | Use `delegate_task` with the provider and model. It can mix families. |
| Claude Code | Use the `fable`, `opus`, `sonnet` or `haiku` alias. It has Claude models only. |
| Antigravity | A subagent call may accept only a speed level. If so, leave the model empty so that it uses the session model. |
| Codex | It has none of these families. Use its strongest model for Fable's role and tier 1 and its fast model for tiers 2 and 3. |

If another skill names a model that you do not have, use the tier that fits the role.
If I name a model for a task, use that model.
