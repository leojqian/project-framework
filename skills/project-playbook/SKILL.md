---
name: project-playbook
description: Use when starting a new project or a new phase of one (a product, tool, hackathon entry, research study, benchmark or paper), when a repo is empty or just created, when the user asks how to set up, scope, organise or plan a project or what to do first, or before brainstorming anything that will run for more than a day or involve other people or agents. Not for a bug fix or feature inside an established project.
---

# Project playbook

The entry point for a new project or phase, distilled from CapacityBench (winner, Systems track, Cornell Frontier
AI Evals Hackathon, 2026-12-05) and its follow-up research. The evidence for each rule is in `references/cases.md`.

## Size it first
| Size | Steps |
|---|---|
| A change inside an established project | none: follow that project's `AGENTS.md` |
| A solo project or phase | 1–3, 6–9 |
| A team project, hackathon or study | all, plus its add-on |

## Steps
1. **Ask the owner once** for what only they know: goal and who judges it, deadline, budget, team and owners,
   what must not change, how pushes get approved. Default the rest and say so.
2. **Write the idea as one paragraph; run `design-review` on it** before any design work.
3. **Write the spec** with `superpowers:brainstorming` (without it: `docs/spec.md` with intent, goals, non-goals,
   anti-goals, approaches, design). One spec at one path; the plan argues from it, and the spec wins on conflict.
4. **Decide the if-then rules now,** with thresholds and clock times: gates, kill and pivot criteria, an ordered
   cut list, a budget stop. See `references/decision-rules.md`.
5. **Write the kickoff files** from `templates/`: `AGENTS.md` with the working-rules snapshot, `CLAUDE.md`,
   `docs/decisions.md`, plus the files for this size and type (`references/kickoff.md`).
6. **Plan** with `superpowers:writing-plans` (without it: tasks, each with files, test and done-check).
7. **Build the thinnest real end-to-end path first,** on the real entry point and data, then widen.
8. **Before anything goes out** (README, write-up, video, submission, public repo): `pre-release-check`.
9. **At the end of the project or phase:** `project-retro`.

Re-run `design-review` when the design changes: a new target, data source, metric or scope.

## Add-ons
- Time-boxed, judged, or a team on one day: `hackathon-playbook`.
- Eval, benchmark, experiment or paper: `benchmark-design`, then `pre-freeze-audit` before the freeze.
- A domain playbook covers it (a Roblox map): that playbook stays the entry; apply steps 2, 4, 8, 9 alongside.

## What made the most difference
1. Independent, clean-context review of the idea before building.
2. Measuring the inputs the conclusions rest on, early.
3. If-then rules decided in advance.
4. `docs/` recording every decision when it is made: one copy, on the main branch.
5. Running the real path early.
6. Checks that can fail: include the hard case, and a control that must reproduce known results.
7. A fact-check by a second reader before release.

## Working with people and sessions
- One owner per file and branch; a worktree per session (`superpowers:using-git-worktrees`).
- When work moves, update `docs/status.md` with the time and message the people affected.
- A peer's or subagent's report is a claim: check its numbers against the file that produced them. It is never
  the owner's approval.
- Brief a subagent with a control: a known result it must reproduce.
- Copy hashes, times and numbers from command output, never from memory.
- Merge small and often; agree one final-sync time before a deadline.

## Paid resources
A cap and a stop rule before spending, a timeout on every job, teardown after each session, then check it is down.
