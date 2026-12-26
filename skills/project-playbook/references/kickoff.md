# Kickoff files

Write a file when it first has content. Empty files rot, and two files holding the same live state drift apart
within an hour.

## Which files, by project
| File | Solo | Team | Hackathon | Research |
|---|---|---|---|---|
| `AGENTS.md` (from `templates/AGENTS.md`) | yes | yes | yes | yes |
| `CLAUDE.md` (one line: `@AGENTS.md`) | yes | yes | yes | yes |
| `docs/decisions.md` | yes | yes | yes | yes |
| the spec (brainstorming's file, or `docs/spec.md`) | yes | yes | yes | yes |
| `docs/status.md` | | yes | yes | if a team |
| `docs/gates.md` (from `hackathon-playbook/templates/gates.md`) | | | yes | if deadlines bind |
| `docs/research/README.md` | | | | yes |
| `docs/preregistration.md` (from `pre-freeze-audit`) | | | | before the freeze |
| `docs/limitations.md`, `docs/submission.md` | | | when results exist | when results exist |

## Filling in `AGENTS.md`
Every agent and teammate reads it first, so it carries only what they cannot work out from the code. Keep it
short (under about 200 lines); link to the spec rather than repeating it.
- **What this is:** one paragraph, plus how the work is scored or judged.
- **Read in this order:** a table naming this file, the spec and the plan at their exact paths; an "Ignore" list
  only if stale copies exist (old drafts, plans in other folders).
- **Shorthand,** only if the docs use project-specific labels (gate names, roles, priority words, split names).
- **Who owns what:** role, person, files and tasks owned: the owner is the accountable reviewer, not the only
  editor. On a team, mirror it in `CODEOWNERS`. Roles in the docs; names only if the repo is private.
- **How to pick up a task:** check what is done, isolate in a worktree and branch, follow the plan's steps, log
  rulings, run the whole test suite before merging.
- **Rules you must not break:** the project's invariants, numbered, each with its reason (a rule without a
  reason gets "simplified" away) and the test, CI check or hook that enforces it, where one exists.
- **Money and secrets:** caps, stop rule, timeouts, teardown command, where secrets come from.
- **Commands:** install, test, run, reproduce, with a dated note of what last ran green from a fresh clone and
  what was not run.
- **Editing the docs:** re-read before editing, edit surgically, keep the spec and plan consistent in one commit.
- **Working rules (project-framework vX.Y):** section 9, which arrives with the copied template; leave it
  unchanged. This is a deliberate, pinned copy: a teammate's agent without the plugin reads only
  `AGENTS.md`, so a link alone would not reach it. Update it on purpose, never silently.

## The spec without superpowers
`docs/spec.md`: intent and why; goals, non-goals and anti-goals (what would make it a failure even if it works);
constraints; the approaches considered and the one chosen; the design; what is left to the builder.

## One copy
- Docs live on the main code branch. A separate docs branch had to be hand-synced three times on deadline day.
- The spec is at one path. With superpowers, brainstorming writes it to
  `docs/superpowers/specs/<date>-<topic>-design.md` and writing-plans writes the plan to
  `docs/superpowers/plans/`. Without superpowers: `docs/spec.md` and `docs/plan.md`.
- A rule that a log must follow needs a check, or entries drop out (a research round once lacked its README and
  its row in the log).
