# Cases: pre-release-check

A dated record of the evidence behind this skill's rules, taken from CapacityBench. File references are to
https://github.com/leojqian/CapacityBench (branch `main`). "Retro" means CapacityBench team retro, 2026-12-25,
for evidence that is not in a public file. Times are EST on 2026-12-05 unless marked otherwise.

## Overclaims caught by a second reader
- The real-cloud calibration (one trace, one run) was first called "validated". The team brief ordered "Call the
  calibration 'a consistency check', never 'validated'", and the write-up says "this is a consistency check, not
  a validation". Commit 316adc2 (15:54) fixed "criterion scope, vacuous cost match, causal claims" after review.
  Source: `docs/process/team-brief.md` §0; `docs/writeup.md` "Grader".
- 16:29 → 16:34: the sensitivity results first said "H5 does not survive" and that added latency "erases Opus's
  advantage over Haiku". A review softened this to "no longer detectable … inconclusive, not a reversal" and
  called the open-weight order "point estimates only". Source: commits 0ad627e, 732d00d.
- 17:21: the write-up fact-check fixed three overclaims: the over-provisioning threshold given as 2× when the
  acceptance rule says 2.5×; "before any scored run" when a 6-task pilot was scored first; and hypothesis wording
  that did not match the thesis. Source: commit f857a17; thesis A5 "Accepting a task".
- An AI draft said "every other pair p ≤ 0.0025" when two pairs had Holm-adjusted p of 0.062. Source: retro; the
  corrected wording is in `docs/thesis.md` A9 H5.
- 2026-12-25: the thesis still says "frozen and hashed before any scored run" in its A3 table, although the
  write-up was corrected. An overclaim fixed in one file survives in the others. Source: `docs/thesis.md` A3.

## One source for every number
- "Every reported number comes from analysis/report.py"; the eval framework's console means are not used,
  because they count a missing value as 0 and include invalid answers. Source: thesis A9 Disclosures;
  `docs/reproduce.md`.
- Hand-made numbers were disclosed: a headline "was hand-written after the run from the generated numbers", and
  control figures "were computed by hand from the logs". Source: commits 8040732, 0ad627e.
- The report script needed fixes for two bugs before the final tables (a baseline's pass rate; a hypothesis
  pooled across models instead of per model and mode). Run the report on real data before trusting it. Source:
  thesis A8 History "Full run and post-freeze models".
- 2026-12-22: an audit reconciled five conflicting numbers in its own research notes; one "71%" was a different
  quantity from the 22 of 24 (92%) it was compared with. Source:
  `docs/research/2026-12-22-methodology-audit/report.md` "numbers reconciled".
- Every number carried a status label: pre-registered, post-freeze extended (separate p-value family), post hoc,
  calibration, probe. Source: `results/README.md`.

## Reproducibility
- 16:37–16:40: `scripts/reproduce.sh` printed REPRODUCED in 47 s from a fresh clone, on one machine only. A Linux
  run never happened before submission, and trace hashes depend on floating-point maths. Source:
  `docs/reproduce.md`; retro.
- A fresh clone of an earlier commit passed 194 tests, matched the data hash and 360 trace hashes, scored a live
  eval and reproduced the result CSVs byte for byte. The notes name what was not run from a clone. Source:
  `AGENTS.md` §8.
- A byte-identical check across worker counts ran only in a dry run at the old traffic ranges, "not repeated on
  the final run". Re-run determinism checks after any change to inputs. Source: thesis A9 Disclosures.
- Raw eval logs were committed "scanned for secrets before committing", so results reproduce without API keys.
  Source: commit bc965d8.
- 2026-12-23: "Model samples are not reproducible; grading is": no model seed, non-deterministic APIs, a serving
  engine that is not batch-invariant. Source: `docs/v2/preregistration.md` §10.

## Names, paths and visibility
- 16:40–17:39: the repo went public and was renamed, process docs moved to `docs/process/`, the write-up was
  restructured and the video guide rewritten after its recording slot. It worked only because links were
  rechecked after each move (46 links, 0 missing). Source: `git log` on `main`; retro for the link count.

## Destructive defaults and release hygiene
- The task generator defaulted its output to the frozen task file and emptied it at start. A team rule forbade
  running it without a scratch output, and the final fix wave added a `--force` guard. Source:
  `docs/process/team-brief.md` §4 rule 8; commit 4368d58.
- 2026-12-22: an audit found no licence, no CI, no canary, no dataset metadata and no datasheet, and held-out
  seeds shipped in clear text. Source: methodology-audit report "Release hygiene".
