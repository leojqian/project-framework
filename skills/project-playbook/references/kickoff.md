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
Every agent and teammate reads it first, so it carries what they cannot work out from the code:
- **What this is:** one paragraph, plus how the work is scored or judged.
- **Read in this order:** a table naming this file, the spec and the plan at their exact paths, and an
  "Ignore" list of stale copies (old drafts, plans in other folders).
- **Shorthand:** every label the docs use (gate names, roles, priority words, split names).
- **Who owns what:** role, person, files and tasks owned. Roles in the docs; names only if the repo is private.
- **How to pick up a task:** check what is done, isolate in a worktree and branch, follow the plan's steps, log
  rulings, run the whole test suite before merging.
- **Rules you must not break:** the project's invariants, numbered, each with its reason. A rule without a
  reason gets "simplified" away.
- **Money and secrets:** caps, stop rule, timeouts, teardown command, where secrets come from.
- **Commands:** install, test, run, reproduce, with a dated note of what last ran green from a fresh clone and
  what was not run.
- **Editing the docs:** re-read before editing, edit surgically, keep the spec and plan consistent in one commit.
- **Working rules (project-framework vX.Y):** the snapshot block from the template, unchanged. The project keeps
  its own copy, so it never has to stay in sync with the plugin.

## One copy
- Docs live on the main code branch. A separate docs branch had to be hand-synced three times on deadline day.
- The spec is at one path. With superpowers, brainstorming writes it to
  `docs/superpowers/specs/<date>-<topic>-design.md` and writing-plans writes the plan to
  `docs/superpowers/plans/`. Without superpowers: `docs/spec.md` and `docs/plan.md`.
- A rule that a log must follow needs a check, or entries drop out (a research round once lacked its README and
  its row in the log).
