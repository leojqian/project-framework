# Cases: pre-freeze-audit

A dated record of the evidence behind this skill's rules, taken from CapacityBench. File references are to
https://github.com/leojqian/CapacityBench (branch `main`). "v1" is the hackathon version (2026-12-05); "v2" the
follow-up (2026-12-22/23).

## Preregistration that held up
- v1 registered six predictions with thresholds before the runs, including a named model pair with a paired
  bootstrap and Holm correction for the other pairs. Three were not supported, and the write-up says so. Source:
  `docs/thesis.md` A7, A9 "Hypotheses".
- The freeze: data frozen at 15:21, tag `frozen-v1` at 15:25:46, full run launched at 15:26:06, with the task
  file's sha256 recorded. Source: thesis A8 History "G3".
- Post-freeze models got a separate table and p-value family: one gap was p 0.027 raw but Holm 0.108, "not
  significant after correction". Source: thesis A9 "Extended table".

## Forks left open
- The main comparison's registration named no mode, so it was reported in both; both intervals excluded 0, so
  the conclusion did not depend on the choice. Name the primary mode. Source: thesis A9 Disclosures.
- The task-swap rule was registered in advance, but its trigger (the pilot efficiency) bears on a hypothesis, so
  "the scored set depends on pilot evidence about H1". The 6 pilot task IDs were disclosed. Source: thesis A9
  Disclosures.

## Auditing the preregistration itself
- 2026-12-22: the methodology audit of the v2 preregistration draft found 4 of its 8 tests mis-specified: one "CI
  includes 0" prediction guaranteed by low power, one pooled test nearly true by construction, and two that chose
  the "best" arms after the data. An amendment replaced them the same night. Source:
  `docs/research/2026-12-22-methodology-audit/report.md`; `docs/v2/preregistration.md` header.
- Unit of inference: the 96 v2 tasks are 24 slots × 4 replicates. A task-level bootstrap covered 0.850 at nominal
  95% (within-slot correlation about 0.25); a slot-cluster t interval covered 0.950. Source: methodology-audit
  report "clusters on the wrong unit"; v2 preregistration §2.
- "The CI includes 0" at a true shifted gap of 0.15 happens with probability 0.21–0.60; it was replaced by an
  interaction test. Source: methodology-audit report; v2 preregistration §3.
- An equivalence test was kept at ±0.10 but demoted to descriptive, since its power at a true gap of 0 was
  0.003–0.10 with 15 clusters; widening the margin until it could pass "would make 'equivalent' meaningless".
  Source: v2 preregistration §4.
- A replication of a 0.485 effect had power about 1, "so V5 is a sanity anchor, not new evidence". Source: v2
  preregistration §3–4.
- Comparison arms were named in advance to avoid winner's-curse selection. Source: v2 preregistration §3.
- Rules closing forks before the tag: a floor-and-ceiling switch to an exact test, "not testable" below 7
  clusters, a 2% cap on infrastructure errors (v1 had 0 in 864 samples). Source: v2 preregistration §2, §3, §7.
- "Seen and not used": a constant fitted on v1 scored better at another value on v2 and was not retuned. Source:
  v2 preregistration §5.
- "Timestamp the pre-registration outside git, on OSF, because a tag can be moved." Source: methodology-audit
  report.

## The audit method
- 2026-12-22: v2 was compared against the Agentic Benchmark Checklist, BetterBench's 46 criteria, "Measuring what
  Matters" and the NeurIPS datasets-and-benchmarks requirements, and against about 25 public reviews giving 10
  recurring complaints. CapacityBench was strong on 4, mixed on 1 and exposed on 5. Source: methodology-audit
  report.
- Holes were ranked by the chance a reviewer raises each times severity, stated as judgement, and tagged with
  whether the fix must land before `frozen-v2`. 14 holes were found. Source: methodology-audit report "ranked
  holes".
- Reading the code found a plan-versus-code contradiction: the agent paid for repeated probes, the baselines did
  not, though the plan said both did. Source: methodology-audit report "budget parity".
- A second audit and a red-team review ran before the v2 tag, each change logged "No v2 model score informed
  them". Source: v2 preregistration Deviations.
