# Cases: benchmark-design

A dated record of the evidence behind this skill's rules, taken from CapacityBench (an agent eval of serverless
GPU capacity planning). File references are to https://github.com/leojqian/CapacityBench (branch `main`).
"Retro" means CapacityBench team retro, 2026-12-25. "v1" is the hackathon version (2026-12-05); "v2" the
follow-up (2026-12-22/23).

## Ground truth
- The exact oracle used branch-and-bound with a bound proven valid for every config that can pass (0 violations in
  1,178 passing configs). The stop rule `LB > best · (1 + 1e-9)` gives exactly the exhaustive answer, while
  `LB ≥ best` would prune ties. Source: `docs/thesis.md` A6; A8 History "Independent oracle review".
- Two oracle tests were checked by breaking the code on purpose: the tie-break test fails under `LB >= best`; the
  re-simulation test fails if aborted runs are not re-simulated. Source: thesis A8 History "Oracle tests".
- v2: the reference optimum fails the benchmark's own pass rule on 5 of 96 tasks. Source:
  `docs/research/2026-12-22-methodology-audit/report.md`; `docs/v2/preregistration.md` §9.
- A validity test against a queueing formula ran 60,000 s "because at 20,000 s it failed on about 10% of seeds by
  chance". Size tests so they fail only on real bugs. Source: thesis A8 History "Independent review".

## Data
- Four disjoint seed sets per task: 1 development (load tests), 5 oracle (choose), 5 validation (accept), 5
  held-out (grade only). Held-out results never reject a task. Source: thesis A5 "Seeds", "Oracle".
- 2026-12-22: the task file shipped oracle configs and held-out seeds in clear text, and `reproduce.sh`
  regenerates the held-out traces, so the held-out set is public. Source: methodology-audit report "Release
  hygiene".
- 2026-12-23 UTC: a canary was appended to every v2 record as text, not by re-serialising (which could change float
  formatting); 1,440 trace hashes still matched. Source: `docs/v2/preregistration.md` Deviations.

## Difficulty and diversity
- Headroom: the strongest model passed 68 of 72 one-shot samples; 42 of its passing answers had efficiency exactly
  1.0. Source: thesis A9 Disclosures.
- At the first traffic ranges one container served everything and the oracles were identical across scenarios;
  widening the ranges made autoscaling matter in 18 of 24 tasks. Source: thesis A5 "Why these ranges".
- v1 oracles concentrated: one knob took the same value in 23 of 24. In v2 it was the same in 96 of 96, and a
  leave-one-out constant guess scored 0.289 (0.0 on v1). Source: thesis A8 "Knob values"; methodology-audit report
  "The task distribution is guessable".
- The reserve tasks swapped in at the pilot were chosen because the heuristic fails them, so the baseline
  hypothesis was "biased toward the models by construction". Source: thesis A9 H6, Disclosures.
- v2 re-added the easy tier v1 had swapped out. Decide the easy tier before the freeze. Source: methodology-audit
  report "v2 re-adds the easy tier".

## Baselines
- The textbook heuristic passed 2 of 24 tasks (mean 0.058), a low bar. Source: thesis A9 H6.
- The v1 analytic planner scored 0.042, below random search (0.156), from five nameable optimistic biases; the v2
  planner scored 0.486. Source: methodology-audit report "The planner is a straw man".
- Reviewers expect budget-matched search baselines: 8 uniform draws hit one of the near-optimal configs only 4.1%
  of the time. Source: `docs/research/2026-12-22-paper-viability/report.md`; methodology-audit report.
- No surveyed benchmark caps a trivial rule's score; the norm is to publish baselines and normalise. Source: retro
  (literature review, 2026-12-23).

## Robustness
- The synthetic latency table ran 3–5× slower than the one real measurement. At +45 ms per batch, 20 of 24 tasks
  become infeasible as written, and the main model gap was no longer detectable. Source: thesis A5 "Outcome (G1,
  14:40)"; A9 Limitations, "Latency-overhead sensitivity".
- The calibration passed only after a pre-committed subtraction of the no-op round trip, and its one disagreement
  depended on a filter chosen after seeing 2 samples. Source: thesis A6 "Outcome"; A9 Disclosures.
- Sim-to-real rank validation needs scale: with 4 models even a perfect Kendall τ has p ≈ 0.083. Source:
  methodology-audit report "Rank 2".
- The oracle is the most error-exposed config (optimizer's curse): simulator p95 error was −10% for the oracle
  against −36% for the batch-1 config. The strongest model's near-cheapest configs broke first when latency
  shifted. Source: methodology-audit report "Rank 2"; thesis A6, A9.

## Harness
- The one-shot prompt said "There are no tools" while the scaffold said tools exist; one model answered in plain
  text first in 55 of 72 samples. Source: thesis A9 Disclosures; methodology-audit rank 8.
- v1 output limits bound: 14 of 72 samples of one model hit `max_tokens`; 2 hit the serving context limit. Source:
  `docs/v2/preregistration.md` Deviations.
- v1 set no temperature or reasoning effort; a v2 pilot at effort `high` used 16,214–44,371 reasoning tokens per
  sample against a v1 median of 5,527, so effort was set to the documented default. Source: v2 preregistration
  Deviations.
- A cost benchmark did not report its agents' own token and dollar cost. Source: methodology-audit rank 10.

## Reproducibility
- numpy pinned exactly; sha256 stored for all 360 traces; the grader refuses on a mismatch; "Never 'fix' a mismatch
  by regenerating the hashes". Source: thesis A5 "Re-runs see the same traffic"; `AGENTS.md` §6.
