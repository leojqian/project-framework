# Starting a new project: a guide for the owner

What you do, in order, when you start a project with this framework. The skills hold the method for Claude; this
page is your part. A session that finds these steps not done asks you for them once, in its first reply.

## 1. Once per machine
- Install the plugin (see the README), and superpowers if you use it.
- Optional: add one line to your global `~/.claude/CLAUDE.md` so every session starts the right way:
  > For a new project or a new phase, start with `project-framework:project-playbook`. If a domain playbook
  > covers it, start there and apply the playbook's core steps alongside.

## 2. Before the first message
1. Create an empty folder (or an empty repo) and start the session in it.
2. Have ready: the goal in a sentence, who judges or uses it, the deadline, the budget, the team, and anything
   that must not change.
3. For a hackathon: the event's rules, brief and rubric. For research: the venue or audience, and any data or
   earlier results.

## 3. The first message (copy and fill in one)

**Any software project**
> New project: **<what it is, for whom>**. Deadline **<date>**, budget **<amount or none>**, team **<solo or
> roles>**. Must not change: **<constraints>**. Start with project-playbook. Run a design review on the idea
> before designing, then write the spec and kickoff files, then the plan. Use defaults for anything I haven't
> said and tell me what you assumed. Ask each question once.

**A hackathon**
> Hackathon entry: **<event, date, track>**. Rules and rubric: **<paste or link>**. Team: **<roles>**. Credits:
> **<amounts>**. Start with project-playbook and hackathon-playbook. Score the candidate ideas on the rubric,
> run a design review on the top one, then write the spec, `AGENTS.md`, `docs/status.md` and `docs/gates.md`
> with clock-time gates, the cut order and the never-cut list. Show me the gates before building.

**A research study or benchmark**
> Research project: **<question or benchmark>**, aiming at **<venue or audience>** by **<date>**. Start with
> project-playbook, benchmark-design and design-review, including a prior-art search. Write the spec, the
> kickoff files and the research log. Name the inputs the conclusions rest on and plan to measure them before
> any freeze. Run pre-freeze-audit before the scored run.

## 4. What you should see in the first session
| Should exist | Where |
|---|---|
| The design review's findings, each accepted, rejected or deferred with a reason | `docs/decisions.md` |
| The spec, at one path, named in the read order | `AGENTS.md` §1 |
| `AGENTS.md` with owners, never-rules with reasons, commands, and the working-rules snapshot | repo root |
| `CLAUDE.md` containing `@AGENTS.md` | repo root |
| If-then rules with thresholds and times | `docs/gates.md` or `docs/decisions.md` |
| Team status with a timestamp (teams only) | `docs/status.md` |
| Research log (research only) | `docs/research/README.md` |

## 5. During and after
- When you decide something, say so in the session; it goes in `docs/decisions.md`.
- Before anything goes out, ask for `pre-release-check`. Ask for it by name if it does not start on its own.
- At the end, ask for `project-retro`, and let it open a PR to this framework with what changed.
