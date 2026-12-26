---
name: hackathon-playbook
description: Use when preparing for or taking part in a hackathon, game jam, build sprint or other time-boxed event with a deadline and judges, when planning a team's day, gates, roles or cut list for such an event, or when writing its submission, demo, pitch or video.
---

# Hackathon playbook

The add-on to `project-playbook` for a time-boxed, judged event. The bottleneck is build time, not compute: plan
by gates, not by typing time. The cases are in `references/cases.md`.

If `project-playbook` has not run for this project, run it first: this skill adds to its steps (design review,
kickoff files), it does not replace them.

## Before the event
- **Read the rules,** including what may be prepared beforehand. Do only what they allow, and declare pre-event
  work, reused code and AI use where they ask.
- **Read the brief and rubric** and the sponsor's example problems; study past winners' entries.
- **Score candidate ideas** on each judging criterion, feasibility, sponsor fit and the team's existing skills;
  give each a one-line identity ("X for Y"). Run `design-review` on the top one or two.
- **Write the kickoff questions,** each with a fallback: exact deadline, submission format, credits, which
  models and who pays, who judges, whether a public project already does this.

## First 30 minutes
1. Settle the kickoff questions.
2. Roles and owners in `AGENTS.md`; one live `docs/status.md`.
3. If code is shared, the interface file is pushed by a set time, and nobody changes it without telling everyone
   (one project).
4. `docs/gates.md` from `templates/gates.md`: gates with clock times and slip limits, the ordered cut list, the
   never-cut and won't-do lists, the final-sync time (one project), and the freeze about an hour before the deadline (one
   project).
5. Create the submission entry early and keep it updated; commit small and often from the start (some events
   reject single-commit repos).

## During
- **First gate: a walking skeleton,** the real path end to end on the smallest input. Keep a demo-able state at
  every gate after it.
- **Pilot the real path** with real models or users before the freeze. Smoke tests passed while the real path
  crashed.
- **When behind, cut in the written order.** Cut scope, never the freeze or the submission time.
- **When work moves,** update `docs/status.md` with the time and message the people affected; briefs go stale
  within an hour.
- **Shared services are not isolated by worktrees.** Name every shared resource; only its owner tears it down (one project).
- **Once the musts are safe,** spend spare credit where the result's realism is weakest.

## The last stretch
- Freeze names, paths and visibility before the last 90 minutes (one project).
- Write-up: short, in the submission form's headings, each judging criterion mapped to its evidence
  (`templates/submission.md`). For an eval or research entry: baselines, uncertainty and limitations.
- Live demo: open with what it does, then show it working; a 2-minute script, answers to likely questions, a
  timed dry run, and a recorded fallback in case the demo fails.
- Video: a demo, not slides; a timed script under the limit; record from it.
- `pre-release-check` Part A on the write-up and scripts before recording; Part B before the repo goes public.
- Final submission 15 minutes early (one project).

## Red flags
| Thought | Reality |
|---|---|
| "We'll decide what to cut if we fall behind" | Decided under pressure, cuts hit the freeze or the write-up. Write the order now. |
| "The smoke tests pass, so the pilot can wait" | Every model crashed in the first real pilot. |
