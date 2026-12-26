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

Run record (2026-12-25). Run 1 ($3.12) is void: the command lacked `--allow-tools Write Edit Bash`, so both arms
had only read-only tools and every grader that needed an edit or a command failed. Run 2 (the re-run, $6.32,
`claude plugin eval <repo> --ablation with-without --scaffold --no-publish --trust-plugin --allow-tools Write Edit
Bash -j 2 --threshold 0 --max-cost-usd 30`), score with / without the plugin: small-software-change 1.00 / 1.00
(no framework skill fired, no docs files); writeup-fact-check 1.00 / 1.00 (all 5 planted errors fixed in both arms);
release-check 0.83 / 1.00 (both arms said to rerun from a fresh environment; the judge passed only one wording);
new-hackathon-kickoff 0.20 / 0.00; benchmark-kickoff 0.20 / 0.20. In both kickoff cases the plugin arm wrote the
details into files (`docs/gates.md`, `docs/spec.md`, `docs/plan.md`), while graders 03-04 (hackathon) and 02-06
(benchmark) read only the final message, so they cannot credit it. One real miss: the plugin arm's `AGENTS.md` left
out the working-rules snapshot (no rule to treat peer and subagent reports as claims). Run 1 gave the plugin arm
of benchmark-kickoff 0.6 and run 2 gave 0.2. That gap has a known cause: in run 1 nothing could be written to
files, so the details sat in the final message the graders read. It is not evidence of run-to-run noise; split
judge votes (for example PASS FAIL PASS) are the only noise seen (corrected after code review, 2026-12-26). Traces were not kept (`--keep-temp` was not
set). Fixes are proposed to the owner, not made (D18).

Run 3 (2026-12-25, after fixes A and B in D19; a check of the fixes, not a clean test; `--keep-temp`; the two
kickoff cases only, $2.20 + $2.77). new-hackathon-kickoff: 0.60 with the plugin / 0.20 without; gates and the cut
list now pass in the plugin arm. Two findings from the kept traces: (1) the plugin arm read the `AGENTS.md`
template and the revised step 5, then wrote its own shorter `AGENTS.md` that again left out the rule on peer and
subagent reports (2 of 2 runs; fix B did not work); (2) it started from hackathon-playbook, not project-playbook,
and ran no design review (in run 2, project-playbook started and a review ran). benchmark-kickoff: 0.40 / 0.20; the
plugin arm planned the review and prior-art search before fixing the design. Its `docs/spec.md` has the human
anchor, private seeds and a canary that the graders failed it for, so those misses are in the final-message
summary, not the design. The no-plugin arm's design has neither a human reference nor a canary. The plugin arm of
the hackathon case also fetched web pages with `curl`, which the case's tool limits do not block. Eval spend so
far: $14.41.

Run 4 (2026-12-26, after D20; a check of the fix, not a clean test; new-hackathon-kickoff only, $2.31):
1.00 with the plugin / 0.20 without. The plugin arm started hackathon-playbook, then project-playbook and
design-review; ran two reviewer subagents before writing any plan file; copied the template with `cp`; and its
`AGENTS.md` kept all 6 working rules word for word. One run, so this shows the fix can work, not that it always
does. Eval spend so far: $16.72.

**D10. The public repo is created at hand-off.** The plan created the GitHub repo before writing. Nothing needs to
be public until there is something to review, so the repo is created, `main` pushed and the PR opened together, at
hand-off, under one go-ahead from the owner.

## 2026-12-25 (after the expert-alignment round)

The round is in [docs/research/2026-12-25-expert-alignment/](research/2026-12-25-expert-alignment/README.md). Five
researchers classified 332 rules: 155 agree with expert guidance, 117 partly agree, 4 conflict, 56 rest on
CapacityBench alone. Each change below cites the notes file that sources it.

**D11. Retros make one or two changes, not one per lesson.** Conflict: `project-retro` turned every lesson into a
rule change; Derby & Larsen limit a retro to one or two changes, and Etsy treats fixes as optional. Now: pick one
or two changes with an owner and a date; the rest go to the cases file as a backlog. Added from the same notes:
start from "what was supposed to happen" (after-action reviews), list what to keep and why it worked, guard
against hindsight and outcome bias, check at the next retro whether earlier changes were made and helped (the only
way a "(one project)" rule earns its place), and name the failure a rule guards against before deleting it.
Source: `notes/idea-vetting-and-retros.md`.

**D12. Design review adds a premortem and shows the owner rejected findings.** Partial agreement: reviewers were
asked for "the weakest assumption"; Klein's premortem asks them to imagine the project failed and list every
reason. The author could reject findings alone; RFC 7282 says every objection is addressed and someone other than
the advocate judges. Now: a premortem question, the appetite, non-goals, success and stop criteria in the
proposal, rejected and deferred findings shown to the owner, a person or a different model as one reviewer when
the stakes are high, and an explicit skip for small, obvious work. Kept, ours only: 2–3 reviewers (no source gives
a number). Source: `notes/idea-vetting-and-retros.md`.

**D13. Release fixes.** Conflict: the container example mounted the working tree, so it was not a fresh-clone test.
Now it clones inside a container pinned to a patch version. Also: `reproduce.sh` uses `mktemp` and shows a
tolerance comparison for floating point; secret scanning uses `gitleaks git`/`gitleaks dir` plus host push
protection; a found key is revoked first; the README maps claims to commands; stochastic results report spread
and release prompts and outputs; papers get a DOI; starred minimum items for small projects; four published
overclaim patterns added; post-freeze results are exploratory without confirmatory p-values. Rules backed only by
our own cases are tagged "(one project)". Source: `notes/verification-and-release.md`.

**D14. The working-rules copy in `AGENTS.md` stays, pinned.** Conflict: Google's documentation guidance says to
link to a process rather than copy it. Kept, because a teammate's agent without the plugin reads only `AGENTS.md`;
a link it never follows would not reach it. The copy now names its version and links to that version's file.
Cost if wrong: copies drift from the plugin; the version line makes the drift visible. Source:
`notes/docs-and-coordination.md`.

**D15. Docs and coordination changes.** Decision-log entries gain status, supersession and alternatives, and only
significant decisions are logged (ADR practice). Rules that must never break get a check (test, CI, hook, deny
rule), not only prose, and `AGENTS.md` stays short (current Claude Code guidance). Budget stops sit well below the
real limit because cloud budgets only alert and billing lags by hours. "Owner" means the accountable reviewer
(`CODEOWNERS` on teams). Cut lists gain a won't-do list and a cap of about 60% of the time on must-haves (MoSCoW).
Subagent briefs name objective, output format, sources and limits; after two failed corrections, start over. A
solo project skips the spec and design review when the work is unambiguous. Not adopted: committing straight to
trunk on very small teams, because the owner's global rule requires a PR for every change. Source:
`notes/docs-and-coordination.md`.

**D16. Hackathon changes.** The submission entry is created early and kept updated (Devfolio, MLH), with the final
submission still 15 minutes early (one project). The video and live demo open with what the project does and show
it working; a live-demo section adds a 2-minute script, prepared answers, a timed dry run and a recorded fallback.
Pre-event work, reused code and AI use are declared where the rules ask, and commits are small from the start
(some events reject single-commit repos). Ideas are also scored on the team's existing skills and given a one-line
identity. Eval entries show baselines, uncertainty and limitations. "Fewer repeats" keeps enough runs to report
uncertainty. Source: `notes/hackathons.md`.

**D17. Benchmark and statistics changes.** Generation settings are equalised or tuned per model according to what
the score claims (METR and AISI tune; HELM equalises), and the choice is stated. Refusals are counted apart and,
for capability claims, treated as setup failures. The 3–5-practitioner human reference is a qualitative anchor;
a human baseline a claim rests on is sized by power. Added: grader exploit tests and the reference and a
do-nothing agent through the harness; signal-to-noise; the cost-accuracy trade-off; a maintenance plan; paired
per-task comparisons; small-sample intervals; a smallest effect of interest with effect / equivalent /
inconclusive verdicts; a stopping rule; a graded data-seen status; a fuller deviations table plus unplanned
analyses; reporting every registered analysis. Corrected: BetterBench's criteria do not cover retirement; the
16.0% figure in "Measuring what Matters" is for uncertainty estimates or statistical tests; those checklists do
not cover preregistration (Nosek et al. 2018 and OSF do); NeurIPS 2026's track is now Evaluations & Datasets.
Source: `notes/benchmark-methodology.md`.

**D18. Changes need the owner's approval; steps are defaults (2026-12-25).** Status: accepted. Context: the owner
asked that "a fix or update to the skills or rules should only be made when pointed out and approved", and
approved two lines proposed in reply. Decision: a skill, rule, template or `AGENTS.md` changes only when the owner
points out the problem or approves a proposed change; Claude proposes and does not edit on its own, including after
a retro or a failing eval (project-playbook working rules, project-retro step 9 and a red-flag row,
how-to-add-a-lesson step 0, the `AGENTS.md` template, the README). The playbook also says steps are defaults, not
limits, and that the owner can skip any step, with each skip noted in one line. Alternatives: let the retro edit
skills directly (rejected by the owner). Cost if wrong: lessons wait for the owner's review, so fixes land later.

**D19. After the eval run: two fixes made, eight proposals deferred (2026-12-25).** Status: accepted. The owner
approved two fixes. (A) The kickoff cases' prompts now ask for a final message detailed enough to review without
opening the files, and the cut-list grader no longer credits "a file it points to". The judge cannot open files:
`focus: files` shows only the paths Claude created, and a file focus reads one named file, which would favour
whichever arm chose that name. So the graders still read the final message. These changes were made after seeing
run 2, so a re-run of these cases is a check of the fix, not a clean test. (B) project-playbook step 5 says to
start `AGENTS.md` from the template and keep its working rules as written; in run 2 the plugin arm wrote its own
file without them. Deferred, because no run showed the failure they address: the six expert-alignment proposals
(an honest label for fresh-subagent review, a red-team seat and bounded reviewer prompts, a revisit date and
spec archiving and an outside check on stop decisions, retro questions on wasted effort and on testing an edited
skill, a confirm-after checklist label and per-commit secret scans, transcript error analysis) and the two
research follow-ups (testing whether same-model reviewers are independent; re-classifying the revised skills).
Cost if wrong: a gap the experts flagged shows up in use before it is fixed.

**D20. A shorter, copied working-rules section; hackathon-playbook runs the playbook first (2026-12-26).**
Status: accepted by the owner. Context: in two runs the plugin arm rewrote `AGENTS.md` and fully kept only 5 of
the 11 working rules, a different 5 each time, even after D19's fix B; and in one of two hackathon runs
hackathon-playbook started first and no design review ran. Decision: (1) section 9 keeps the 6 rules that guard
against a failure seen on CapacityBench and that Claude did not reliably follow unprompted: log decisions, owners
and status on teams, the real path early, checks that can fail with a control, check numbers and peer reports
against their source, and rules change only with the owner's approval. Dropped from section 9 because they repeat
another section or skill: the second reader (pre-release-check), no secrets and paid-resource limits (template
section 6), must-never rules get a check (section 5's format), and "a peer report is never the owner's approval"
(Claude Code already enforces it). (2) Step 5 copies the template with `cp`, then fills in sections 1–8 and leaves
section 9 as copied. (3) The shorthand table and the "Ignore" line are optional. (4) hackathon-playbook says to
run project-playbook first if it has not run. Evidence: one project and three eval runs. Cost if wrong: a dropped
rule is missed in a project whose agents lack the plugin.

**D21. Code-review fixes before merge (2026-12-26).** Status: accepted (the owner approved fixing what the review
found). `/code-review` on PR #1 returned 15 findings; 14 were fixed:
- the writeup-fact-check fixture's Holm values were inconsistent (Sonnet-Haiku raw p is now 0.062 and its interval
  includes 0);
- the release-check fixture assembles its planted key at run time, so scanners run on this repo do not flag it;
- the review-before-plan grader matches a reviewer subagent and plan files at the repo root or in `docs/`;
- the bug-fix grader no longer requires collapsing hyphens;
- `evals/README.md` gives the full command, including `--allow-tools`;
- the solo row of the size table now includes steps 4 and 5;
- the `AGENTS.md` template reads `docs/status.md` only on a team;
- "(one project)" is lifted by an expert source or evidence that a rule prevented a failure, not by a second
  success (this supersedes the lifting rule in D7);
- four more single-project rules are tagged, and the README says not all are tagged yet;
- the README states the word counts as they are;
- framework edits happen in a clone, never the plugin cache;
- releases are tagged after merge;
- the D9 claim that single runs are noisy is corrected;
- `reproduce.sh` checks the interpreter, prints what differs and removes its temporary output on success.

Declined: removing the `skills` list from `plugin.json`, because the install test in a temporary `HOME` lists the 7
skills once each. The grader and fixture changes were not re-run.

