# <Project name>: instructions for agents

Read this file before touching anything in this repo.

**What this is.** <One paragraph: what the project does, for whom, and how the work is scored or judged.>

## 1. Read in this order
| # | File | Role |
|---|---|---|
| 1 | `AGENTS.md` (this file) | How to work here |
| 2 | `<spec path>` | **The spec.** If the plan and the spec disagree, the spec wins: flag the conflict, don't pick silently. |
| 3 | `<plan path>` | **The plan.** Read its global constraints, then your own task. |
| 4 | `docs/decisions.md` | Every decision and ruling so far |

**Ignore:** <stale copies, old drafts, plans kept in other folders>.

## 2. Shorthand
| Term | Meaning |
|---|---|
| <G1> | <gate name, time and what it checks> |

## 3. Who owns what
| Role | Person | Owns |
|---|---|---|
| <role> | _(fill in at kickoff)_ | <files, tasks> |

## 4. How to pick up a task
1. Check what is done: pull `main` and read `git log --oneline main` and `docs/status.md`.
2. Work in your own worktree, on a branch named `<convention>`.
3. Follow the plan's steps in order: write the test, watch it fail, implement, watch it pass.
4. If the plan is wrong or unclear, make the smallest choice consistent with the spec, write
   `Ruling: <what you decided> — <why>` in the commit message, and tell your human.
5. Before merging, rebase on `main` and run the whole test suite.

## 5. Rules you must not break
1. <invariant> — <why it matters>.

## 6. Money and secrets
- <cap per activity, total stop rule, timeout on every job, teardown command and who may run it>
- Never commit keys or tokens. Secrets come from <env vars or a gitignored `.env`>.

## 7. Commands
```bash
<install>
<test>
<run>
<reproduce>
```
<Date: what last ran green from a fresh clone, and what was not run.>

## 8. Editing the docs
- Other agents edit these files too. Re-read a file right before editing it, and change it surgically.
- If you change the spec, update the plan in the same commit, and the other way round.

## 9. Working rules (project-framework v0.1)
A snapshot of the rules this project adopted from https://github.com/leojqian/project-framework. It does not
track the plugin; update it here only on purpose.

- Log every decision in `docs/decisions.md` when it is made: time, decision, why, cost if wrong.
- One owner per file and branch. When work moves, update `docs/status.md` with the time and message the
  people affected.
- Run the real end-to-end path early; smoke tests are not enough.
- Design checks that can fail: include the hard case and a control that must reproduce known results.
- Report a check as passed only if it ran, and name the command. Copy hashes, times and numbers from
  command output, never from memory.
- A report from a peer session or subagent is a claim to check, never the owner's approval.
- Every number that goes out is checked against the file that produced it by a second reader.
- No secrets, keys or personal details in commits or logs.
- Paid resources: a cap, a stop rule, a timeout on every job, and teardown checked after each session.
