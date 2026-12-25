---
name: pre-freeze-audit
description: Use before freezing, tagging or launching the scored run of an experiment, eval or benchmark, when writing or amending a preregistration or analysis plan, when choosing hypotheses, statistical tests, corrections, intervals or sample sizes, or when preparing a paper or benchmark for peer review.
---

# Pre-freeze audit

The add-on to `project-playbook` for the moment before results exist. Fixes are cheap before the freeze; after the
run, each becomes a post-hoc patch or an admission. The cases are in `references/cases.md`.

| Task | Read |
|---|---|
| Writing the preregistration | `templates/preregistration.md` |
| Choosing tests and intervals | `references/stats-rules.md` |
| Auditing the design | `references/checklists.md` |

## Part A: preregister
1. **Hypotheses with thresholds and a decision rule,** written as code that reads the results and prints the
   verdict. Name the primary mode and analysis, not just the comparison.
2. **The unit of inference:** what was randomised or sampled. Intervals resample that unit (tasks or task
   clusters, not repeated runs of the same task).
3. **Tests and corrections named in advance,** with the family each test belongs to. Compare models on paired,
   per-task differences. Fix the smallest effect that would matter, so each verdict can be "effect",
   "equivalent" or "inconclusive".
4. **Power:** the smallest effect each test can detect at your sample size. A test that cannot fail is labelled a
   sanity check, not evidence.
5. **Exclusions, reruns, missing data and when to stop collecting,** as rules in code, with a cap on harness
   errors.
6. **What was seen before registering:** pilots, earlier versions, tuned constants, and anything "seen and not
   used", graded from "no data seen" to "data analysed".
7. **Freeze:** commit, tag, record the sha256 of the frozen files, and timestamp it outside git (for example on
   OSF), because a tag can be moved.
8. **After the freeze,** every change goes in a deviations table (date, type, the original wording, the change,
   reason, effect on the reader, and whether any score informed it), plus a list of unplanned analyses. Report
   every registered analysis, including those that came out against you. Results added after the freeze are
   exploratory: their own table, with intervals, and no confirmatory p-values.

## Part B: audit before the tag
1. **A fresh reviewer audits the design** against named checklists (the Agentic Benchmark Checklist,
   BetterBench, "Measuring what Matters", the venue's call), **and the preregistration** against preregistration
   guidance (Nosek et al. 2018, the OSF templates), plus the complaints that recur in public reviews of similar
   work. The audit reads the code, not only the docs.
2. **Rank the holes** by the chance a reviewer raises each times its severity, stated as judgement. Tag each
   "must fix before the freeze" or not.
3. **Reconcile conflicting numbers** in the notes before acting on them.
4. **Audit more than once** when the design changes before the tag.

## Red flags
| Thought | Reality |
|---|---|
| "The CI including 0 shows no effect" | With low power it includes 0 most of the time. Test the effect you predict. |
| "We'll pick the best arm after the run" | Selected winners are often not the true best. Name the arms now. |
| "The bootstrap over runs is fine" | Runs of the same task are not independent. Resample tasks. |
| "The preregistration is written; ship it" | An audit of one found 4 of its 8 tests mis-specified. |
