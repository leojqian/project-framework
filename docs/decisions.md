# Decisions

The framework follows its own rule: every decision is logged here when it is made, with the reason and what it
costs if wrong. Newest last.

## 2026-12-25

**D1. Seven skills, not eleven.** The first design had 11 skills. Two independent reviewers (an engineering
practitioner and a benchmark researcher, each briefed with the design and lessons list only) both found skills
that fire at the same moment and would duplicate each other. Merged:
- `project-docs-log` and the general coordination rules into `project-playbook`;
- `claims-fact-check` and `release-and-reproducibility` into `pre-release-check` (both fire just before anything
  goes out);
- `team-and-session-coordination` into `hackathon-playbook` (the rules that hold for any project go into the
  playbook and the `AGENTS.md` snapshot);
- `preregistration-and-statistics` and `methodology-audit` into `pre-freeze-audit` (both fire before a freeze);
- `idea-and-scope-review` is renamed `design-review`: it runs at kickoff and again at each design change.

Cost if wrong: a merged skill grows past 500 words or loads rules the moment doesn't need. Mitigation: a
"read by task" table inside each merged skill.

**D2. Order with superpowers.** For a new project or phase: `project-playbook` → `design-review` on a
one-paragraph proposal → `superpowers:brainstorming` (which writes the one spec) → `superpowers:writing-plans`.
Brainstorming's builder check tests whether the design can be built; `design-review` tests whether the idea and
scope are worth building. They ask different questions and both run. Without superpowers, the playbook gives a
one-line fallback for each step. Cost if wrong: the review runs twice, or the playbook never fires because
brainstorming fires first; the eval `new-hackathon-kickoff` checks which skill fires.

**D3. One spec, few kickoff files.** The spec lives at one path, named in `AGENTS.md`'s read order: the file
brainstorming writes (`docs/superpowers/specs/<date>-<topic>-design.md`), or `docs/spec.md` without superpowers.
Kickoff writes only `AGENTS.md`, `CLAUDE.md` and `docs/decisions.md`; a team project adds `docs/status.md`, a
hackathon adds `docs/gates.md` (gates and the ordered cut list on one page), a research project adds
`docs/research/README.md`. Every other file (preregistration, limitations, submission) is written when it first
has content. Reason: both reviewers flagged empty files that rot and two files holding the same live status (the
CapacityBench brief went stale within an hour). Cost if wrong: a needed file is forgotten; each skill names the
file it writes when its moment comes.

**D4. Lessons added to the core.** The practitioner found the most transferable lessons buried in add-ons or
missing: run the real end-to-end path early (retro lesson 17); design checks that can fail, with a control that
must reproduce known results (18, 25); copy identifiers from command output (26). Added to the playbook's core
rules and the `AGENTS.md` snapshot, with a budget cap, stop rule and teardown for any paid resource (CapacityBench
`AGENTS.md` §7).

**D5. Rules softened after review.**
- Fixed push windows → small, frequent merges plus one agreed final-sync time; ask the owner at kickoff how pushes
  near a deadline get approved. (Lesson 13 shows gated pushes stalled the final sync.)
- Holm and paired bootstrap as fixed requirements → name the tests and corrections in the preregistration and
  resample on the unit of randomisation (tasks, not epochs).
- "Difficulty set by baselines, not model scores" → never select or tune tasks on the models being evaluated
  (adversarial filtering on other models is legitimate).
- Exact oracle tested against exhaustive search → only for tasks with a computable optimum.
- Spec before code → spec what must be true, then build the thinnest real end-to-end path before widening.

**D6. Research and hackathon additions.** benchmark-design gains: held-out secrecy (a public regenerator makes the
held-out set public), a datasheet and licences, a human or expert baseline where feasible, compute and API budget
per run, prompt and sampling sensitivity, harness errors counted apart from model failures, and published
baselines with normalised scores (lesson 5). hackathon-playbook gains: pre-event and on-the-day work split
(check the event's rules on pre-event work), an ordered cut list decided at kickoff, a demo-able state at every
gate, and the demo and pitch. project-retro removes rules that did not help as well as adding new ones.

**D7. Evidence is one project.** Both reviewers named survivorship bias: one winning project cannot show which
rules caused the win. The expert-alignment research (D8) classifies every rule; a rule backed only by CapacityBench
is marked "(one project)" in its `SKILL.md` until a second project or an expert source backs it.

**D8. Expert alignment, de-anchored.** The owner asked for deep research on whether the skills agree with experts.
The practitioner warned that researchers handed our rules will mostly say "agrees". So each researcher first lists
what experts in its area recommend, from sources, before reading our skills, then classifies each rule (agrees,
partly agrees, conflicts, ours only) and lists missing practices. Five areas, one per researcher, to match the
seven skills. Results go to `docs/research/<date>-expert-alignment/`.

**D9. Testing bar and the writing-skills test rule.** `superpowers:writing-skills` asks for baseline pressure tests
per skill before writing it. The owner chose a lighter bar: the 5 eval cases once per arm (with and without the
plugin; 10 sessions), fix clear failures only, at most one re-run per failing case, all results in the PR. The
evals' without-plugin arm stands in for the per-skill baseline. Both reviewers noted that one run per arm with LLM
graders cannot show an effect, so results are reported as a smoke test, not as evidence the plugin helps.
`claude plugin eval` runs 3 times per case by default, so the cases set `runs: 1`, and the report is kept local
(`--no-publish`). Cost if wrong: a skill that misfires ships; the owner can ask for 3 runs per arm on the
informative cases.

Correction (same day): the reviewers and the plan assumed the baseline arm would have superpowers. The eval docs
say both arms run with a clean configuration: no personal `CLAUDE.md`, no other plugins, no memory. So the
comparison is this plugin against bare Claude Code, and the plugin arm exercises the one-line fallbacks for every
superpowers pointer. Graders still check what this plugin specifically asks for (gates with clock times and a cut
list, the working-rules snapshot, status labels on numbers, the baseline ladder), not generic good behaviour.

**D10. The public repo is created at hand-off.** The plan created the GitHub repo before writing. Nothing needs to
be public until there is something to review, so the repo is created, `main` pushed and the PR opened together, at
hand-off, under one go-ahead from the owner.
