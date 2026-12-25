---
name: project-retro
description: Use when a project, phase, event, release or study has ended or a major milestone has passed, when the user asks what went well or badly, what was learned or what to do differently next time, or when a rule from project-framework proved wrong, unhelpful or missing during the work.
---

# Project retro

Find out why what happened differed from what was meant to happen, then change a few things that will matter
next time. The cases are in `references/cases.md`; the expert sources are in the framework's
`docs/research/2026-12-25-expert-alignment/`.

## When
At the end of each project or phase, and before the next freeze or kickoff, while fixes are still cheap.

## Steps
1. **What was supposed to happen:** the goal, the plan and the rules set in advance, from the spec and
   `docs/decisions.md`.
2. **What happened:** rebuild the timeline from records (`docs/decisions.md`, `git log`, gate outcomes, the
   status file), not memory.
3. **Why they differed,** about the process, never about a person; use roles. List as well:
   - what went well and should be kept, and why it worked;
   - planned checks that never ran (they are the next reviewer's first objections);
   - budget planned against spent, and what the unspent part could have bought;
   - rules that did not help or got in the way;
   - which limitation is really the main finding (one project).
4. **Guard against hindsight.** Judge each decision by what was known when it was made, not by how it turned out.
   A success does not show which rules caused it, and a second success does not either; a failure that a rule
   would have prevented is stronger evidence.
5. **Check the last retro's changes:** were they made, and did they help? This is how a "(one project)" rule earns
   or loses its place.
6. **Get a second view.** The owner, or a fresh subagent given the timeline, ranks the lessons. Mark your own
   ranking as yours until the owner confirms it.
7. **Choose one or two changes,** the ones that matter most, each with an owner and a date. Each is a rule line
   plus a dated case, a softened or deleted rule, or a template line. The other lessons go into the cases file as
   a backlog; not every lesson needs a fix. A user's personal preference goes to memory, not here.
8. **Delete with the same care as you add.** A check that never fired may still guard against a rare failure; say
   which failure before removing it.
9. **Propose, then wait.** Show the owner the chosen changes as proposals. Edit the framework and open a PR
   (`references/how-to-add-a-lesson.md`) only after the owner approves, or for a problem the owner pointed out.

## Red flags
| Thought | Reality |
|---|---|
| "We won, so everything we did worked" | One result cannot show which rules caused it. Tag single-project rules. |
| "Let's add a rule for each lesson" | One or two changes that get made beat ten that don't. |
| "I remember roughly when that happened" | Rebuild the timeline from the logs. Remembered times were wrong. |
| "That rule never fired; delete it" | Name the failure it guards against first. |
| "The fix is obvious; I'll edit the skill now" | Propose it. Skills and rules change only with the owner's approval. |
