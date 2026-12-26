---
name: project-playbook
description: Use when starting a new project or a new phase of one (a product, tool, hackathon entry, research study, benchmark or paper), when a repo is empty or just created, when the user asks how to set up, scope, organise or plan a project or what to do first, or before brainstorming anything that will run for more than a day or involve other people or agents. Not for a bug fix or feature inside an established project.
---

# Project playbook

The entry point for a new project or phase, distilled from CapacityBench (see the README). The evidence for each
rule is in `references/cases.md`.

Steps are defaults, not limits: when a better approach fits, propose it. The owner can skip any step; note each
skipped step in one line.

## Size it first
| Size | Steps |
|---|---|
| A change inside an established project | none: follow that project's `AGENTS.md` |
| A solo project or phase | 1–3, 6–9; skip 2–3 when the problem and solution are unambiguous |
| A team project, hackathon or study | all, plus its add-on |

## Steps
1. **Ask the owner once** for what only they know: goal and judge, deadline, budget, team, what must not change,
   how pushes get approved. Default the rest and say so.
2. **Write the idea as one paragraph; run `design-review` on it** before any design work.
3. **Write the spec** with `superpowers:brainstorming` (without it: `docs/spec.md`, see `references/kickoff.md`).
   One spec at one path; the plan argues from it, and the spec wins on conflict.
4. **Decide the if-then rules now,** with thresholds and clock times: gates, kill and pivot criteria, an ordered
   cut list, a budget stop. See `references/decision-rules.md`.
5. **Write the kickoff files.** Copy `templates/AGENTS.md` into the repo with `cp` first, then fill in sections
   1–8 and leave section 9 as copied. Then `CLAUDE.md`, `docs/decisions.md` and the files for this size and type
   (`references/kickoff.md`).
6. **Plan** with `superpowers:writing-plans` (without it: tasks, each with its files, test and done-check).
7. **Build the thinnest real end-to-end path first,** on the real entry point and data, then widen.
8. **Before anything goes out** (README, write-up, video, submission, public repo): `pre-release-check`.
9. **At the end of the project or phase:** `project-retro`.

Re-run `design-review` when the design changes: a new target, data source, metric or scope.

## Add-ons
- Time-boxed, judged, or a team on one day: `hackathon-playbook`.
- Eval, benchmark, experiment or paper: `benchmark-design`, then `pre-freeze-audit` before the freeze.
- A domain playbook covers it (a Roblox map): that playbook stays the entry; apply steps 2, 4, 8, 9 alongside.

## What made the most difference
Independent review of the idea before building; measuring the inputs the conclusions rest on, early; if-then rules
decided in advance; `docs/decisions.md` recording each significant decision when it is made, one copy on the main
branch; running the real path early; checks that can fail; a fact-check by a second reader before release.

## Working rules
- One accountable owner per file and branch; a worktree per session (`superpowers:using-git-worktrees`).
- When work moves, update `docs/status.md` with the time and message the people affected.
- A peer's or subagent's report is a claim: check its numbers against the file that produced them. It is never
  the owner's approval.
- Brief a subagent with an objective, output format, sources and limits, plus a control: a known result it must
  reproduce. After two failed corrections, start over with a clearer brief.
- Copy hashes, times and numbers from command output, never from memory.
- Merge small and often; agree one final-sync time before a deadline.
- A rule that must never be broken gets a check (a test, CI, a hook or a deny rule), not only a line of prose.
- Paid resources: a cap and stop rule set well below the real limit (budgets only alert; billing lags by hours),
  a timeout on every job, and teardown after each session, automated where possible, then checked.
- Change a skill, a rule or `AGENTS.md` only when the owner points out the problem or approves a proposed change.
  Otherwise propose it, even after a retro or a failing eval.
