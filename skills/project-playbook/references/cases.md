# Cases: project-playbook

A dated record of the evidence behind this skill's rules, taken from CapacityBench. File references are to
https://github.com/leojqian/CapacityBench (branch `main`). "Retro" means CapacityBench team retro, 2026-12-25,
for evidence that is not in a public file. Times are EST on 2026-12-05 unless marked UTC.

## Spec before code; one spec
- 13:34: the thesis (spec), plan and agent guide were committed (ce7fc79) before any code. The first code commit,
  the shared schema, came at 14:32 (11c1ca5). Two spec bugs had already been fixed on paper: interpolated p95
  made early stopping inexact (it rejected a passing run at 2,682 of 2,980 trace sizes), and buffer containers
  never shut down. Source: `docs/thesis.md` A6, A8 History "Second planning review".
- The thesis was the source of every number in the write-up; `docs/writeup.md` ends by pointing to it.

## Decision rules set in advance
- 13:30: gates moved to clock times: G1 14:45, G2 15:45 (slip limit 16:00), submit by 17:45 for an 18:00
  deadline. Source: `docs/thesis.md` A8 History "Third review, at the event (13:30)".
- G2 rule: if the frontier model's pilot efficiency exceeds 0.9, swap reserve tasks in for the loosest tasks,
  chosen by baseline difficulty, never by pilot scores. At about 15:14–15:22 it fired mechanically (0.981 >
  0.9); all six loosest tasks were swapped, with the ruling "swap all six, since the rule names no count".
  Source: thesis A8 "Decision rules at the gates" and History "G2 pilot"; commit 4478743.
- 14:46: "cut the Modal calibration if the full run launches after about 16:10". The run launched at 15:26, so
  the calibration ran. Source: commit 6668db5; thesis A8 History "G3 (15:26)".
- The epoch rule (3 epochs before 16:00, 2 after, 1 after 16:20) was written before the launch time was known,
  but was amended once under schedule pressure at about 15:00, reaching `main` 9 minutes before launch. Log
  amendments with their time. Source: `git show ce7fc79:docs/thesis.md` A8 against the current A8.
- Cut order fixed before the build: stretch task, then the probe down to 3 tasks, calibration down to 2 configs,
  epochs 3 → 2 → 1, the second open-weight model. "Never cut the G1 validity tests or the freeze." Source:
  `docs/process/plan.md` Timeline.
- Kill points with times: an open-weight model "must be serving by about 16:15, or it is dropped" (served
  16:05). Source: thesis A8 History "Full run and post-freeze models".
- A claim whose only test was a stretch task stayed "Pending" and never ran; on 2026-12-22 a methodology audit
  ranked it the top hole. Source: thesis A8 table; `docs/research/2026-12-22-methodology-audit/report.md`.

## Real path early
- About 15:00: real-model smoke runs passed. At 15:14 every model in the G2 pilot crashed, because the eval
  framework ran from a different working directory and a default relative path was not found; the smoke tests
  had passed an absolute path. The fix was 6 lines plus a test that failed first. Source: thesis A8 History
  "Real-model path", "G2 pilot"; commit acd4ee2.
- A walking skeleton (tiny grid, exhaustive oracle, 2 tasks, end to end) was scheduled for the first gate to
  bring forward "the riskiest moment … when simulator, oracle and generator first run together". Source:
  `docs/process/plan.md` Timeline.

## Checks that can fail; controls
- 15:33–15:44: a real-cloud calibration (one trace, one run) met its pre-committed criterion (4 of 4 verdicts),
  but 3 of the 4 matches were easy idle-spend failures. The one config at the latency boundary disagreed (real
  1,841 ms against simulated 1,185 ms, target 1,465.7 ms). Source: thesis A6 "Outcome".
- 16:08: the sensitivity analysis was briefed with a built-in control: at zero added latency it must reproduce
  every logged score and frozen oracle. It reproduced 720 of 720 scores and 24 of 24 oracles, which made its
  findings trustworthy. Source: commit 2f42abe; thesis A9 "Latency-overhead sensitivity".

## The docs log
- Thesis A8 kept a dated history from the first planning review to the last run, each entry with its numbers;
  A9 held results and disclosures. 86 `Ruling:` lines in the day's commits recorded plan gaps decided by
  implementers. Work resumed from these after context compaction. Source: thesis A8; `git log` on `main`.
- One ruling was recorded only after the run, in the results' disclosures rather than in a commit. Source:
  thesis A8 History "Calibration on real Modal"; A9 Disclosures.
- Friction: docs were edited on a separate docs branch and hand-synced to the code branch three times (15:17,
  16:28, 16:46). Source: commits 5831bf5, cba8f86, 51dd7b9.

## People and sessions
- Two teammates built the free-form probe again from a brief that was out of date, duplicating finished work;
  their versions were used only as cross-checks. Source: thesis A9 probe cross-check; `docs/process/team-brief.md`
  §1.
- Several numbers from a peer session and from drafts were wrong until checked against the result CSVs. Source:
  retro.
- zsh's `$VAR:r` modifier mangled `git show $REV:path` twice (use `"${REV}:path"`); a wrong commit hash and a
  wrong time were each reported once. Source: retro.
- Near the end, the implementation session waited on docs pushes for its final sync. Source: retro;
  `docs/process/team-brief.md` §5.

## Paid resources
- Spend rule: total cloud spend over $120 stops all optional cloud work, overriding the per-activity caps (which
  sum to $130). Actual spend was $7.86 of $280. Source: `docs/process/plan.md` Global Constraints; thesis A9.
- 2026-12-23 UTC: a model deploy never served within its 60-minute startup limit and was stopped after about $20;
  the limit capped the loss. Source: `docs/v2/preregistration.md` Deviations.
- A teardown script stopped every project app, including endpoints the main run was using, so only the core
  owner could run it; the calibration used its own app names and stopped them by name. Worktrees do not isolate
  shared services. Source: `docs/process/team-brief.md` §4 rule 3.
