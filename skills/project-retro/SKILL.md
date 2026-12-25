---
name: project-retro
description: Use when a project, phase, event, release or study has ended or a major milestone has passed, when the user asks what went well or badly, what was learned or what to do differently next time, or when a rule from project-framework proved wrong, unhelpful or missing during the work.
---

# Project retro

Turn what happened into changed practice, not a list of feelings. A lesson that does not change a rule, a
template or a check is not finished. The cases are in `references/cases.md`.

## When
At the end of each project or phase, and before the next freeze or kickoff, while the fixes are still cheap.
"Fixes are only cheap before the freeze; after the run, every one becomes a post-hoc patch or an admission."

## Steps
1. **Rebuild the timeline from records,** not memory: `docs/decisions.md`, `git log`, gate outcomes, the status
   file. Times and numbers come from those files.
2. **List lessons, each with evidence:** date, number, file. About the process, never about a person; use roles.
3. **Also list:**
   - planned checks that never ran (they are the next reviewer's first objections);
   - budget planned against spent, and what the unspent part could have bought;
   - rules that did not help or got in the way;
   - which limitation is really the main finding.
4. **Get a second view.** Ask the owner, or a fresh subagent given the timeline, which lessons matter most.
   Mark your own ranking as yours until the owner confirms it.
5. **Turn each lesson into one change:**
   - a rule line in the right skill, plus a dated entry in that skill's `references/cases.md`;
   - or a softened or deleted rule, with the case that showed it did not help;
   - or a template or checklist line;
   - a user's personal preference goes to memory, not to this framework.
6. **Mark the evidence:** a rule backed only by one project is tagged "(one project)" until a second project or
   an expert source backs it.
7. **Open a PR to the framework** (`references/how-to-add-a-lesson.md`) and bump the version in
   `.claude-plugin/plugin.json`.

## Red flags
| Thought | Reality |
|---|---|
| "We won, so everything we did worked" | One result cannot show which rules caused it. Tag single-project rules. |
| "Let's add a rule for each lesson" | Remove the rules that did not help too, or the framework only grows. |
| "I remember roughly when that happened" | Rebuild the timeline from the logs. Remembered times were wrong. |
| "The retro can wait until after v2 ships" | Then its fixes arrive as post-hoc patches. |
