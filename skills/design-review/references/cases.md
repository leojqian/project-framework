# Cases: design-review

A dated record of the evidence behind this skill's rules, taken from CapacityBench. File references are to
https://github.com/leojqian/CapacityBench (branch `main`). "Retro" means CapacityBench team retro, 2026-12-25,
for evidence that is not in a public file.

## Reviews before building changed the design
- 2026-12-05, before the build: the first independent review found the idea viable only with five changes:
  batch p95 latency instead of time-to-first-token, a budgeted load-test mode, a fair exact oracle, a validated
  simulator, and predicted-versus-actual reporting. Each is visible in the design. Source: retro for the review;
  `docs/thesis.md` A4, A5 "Score", A6 for the result.
- Two planning reviews before any code: the first fixed the oracle's bound, made the calibration required, made
  the main model comparison paired and added a hypothesis; the second made p95 nearest-rank, made buffer
  containers conditional, pinned numpy, hashed the traces and named the compared model pair in advance. Source:
  thesis A8 History "Planning review", "Second planning review".
- About 14:40: an independent review of the plan and first code moved the oracle's acceptance check from the
  held-out traces to new validation seeds, because "conditioning acceptance on held-out passes makes 'oracle
  passes held-out' true by construction". Source: thesis A8 History "Independent review … (about 14:40)".
- A fresh-context reviewer of the sensitivity analysis caught overclaims its author missed ("H5 does not
  survive" became "no longer detectable … inconclusive, not a reversal"). Source: commits 0ad627e, 732d00d.

## The input that went unchallenged
- 14:40: the one real GPU measurement ran 3–5× faster than the synthetic latency table the targets were built
  on. The table was kept, and the assumption was never put to a reviewer before the freeze. A post-hoc test
  (about 16:20) showed that the targets only make sense for those figures and that the main model gap became
  undetectable with 45–90 ms of added latency, so claims were narrowed late. Source: thesis A5 "Outcome (G1,
  14:40)", A9 "Latency-overhead sensitivity", A9 Limitations.
- The pre-event idea research had warned that "every score depends on simulator assumptions an expert could
  dispute"; it ranked a live-serving variant (29/35) just above the simulator variant (28/35). Source:
  `docs/process/reports/AI frontier evals hackathon ideas.md` "Seven candidates".

## Prior art and novelty
- The thesis stated novelty as moderate and claimed only the combination: "first agent eval of capacity
  planning in Modal's settings, not first simulator". Source: thesis A3 "Evaluation" callout.
- 2026-12-22: a paper-viability round found four preprints published in the six weeks since the hackathon search.
  Two had been read only at abstract level; reading them in full changed the verdict to "none of the four
  pre-empts the specific combination". Source: `docs/research/2026-12-22-paper-viability/README.md`.
- The same round listed its blind spot: OpenReview submissions under review were not searched, "a competing
  submission could therefore exist unseen". Source: paper-viability README "Open questions".
- 2026-12-23: a literature review of a proposed fix (a longer simulation horizon) showed it would not work
  alone; the real cause was targets calibrated from cold references. Source: retro.
