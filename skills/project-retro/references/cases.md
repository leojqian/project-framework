# Cases: project-retro

A dated record of the evidence behind this skill's rules, taken from CapacityBench. File references are to
https://github.com/leojqian/CapacityBench (branch `main`). "Retro" means CapacityBench team retro, 2026-12-25.

- **2026-12-25, this framework.** The CapacityBench retro listed 26 lessons, each with a date, number or file.
  Two clean-context reviewers then read the proposed framework. Both named survivorship bias (one winning project
  cannot show which rules caused the win), which is why single-project rules carry a tag. The framework's own
  design changed from 11 skills to 7 as a result. Source: retro; this repo's `docs/decisions.md` D1–D7.
- **The ranking was the assistant's, not the owner's.** The retro's suggested top five lessons were first
  labelled "the owner's pick" and had to be corrected to "Claude's pick, not confirmed by the owner". The owner
  separately named two lessons as core. Source: retro.
- **Pre-registered outcomes reported plainly.** Three of six hypotheses were not supported, and the write-up says
  so; one was supported in 5 of 8 cells; the baseline hypothesis was called "a low bar" (the heuristic passed 2
  of 24 tasks). Source: `docs/thesis.md` A9 "Hypotheses".
- **Unspent budget against the weakest claim.** $7.86 of $280 in cloud credit was used, while the realism claim
  rested on one trace and one run. Source: thesis A9 Disclosures "Modal spend"; A6.
- **Planned checks that never ran** became a reviewer's objections: a code-enabled ablation left "Pending", an
  expert review of the simulator rules that was assigned but never chased, a real-GPU spot check, a determinism
  recheck on the final data. The 2026-12-22 audit ranked the first of these its top hole. Source: thesis A8
  table; A9 Disclosures; `docs/research/2026-12-22-methodology-audit/report.md`.
- **Before the freeze, not after.** The audit closed with: the fixes "are only cheap before `frozen-v2`. After the
  model runs, every one becomes a post-hoc patch or an admission." Source: methodology-audit report Conclusion.
- **The limitation was the finding.** The paper-viability round concluded that "its most publishable asset is the
  finding it treated as a limitation": rankings depend on the service model, and the strongest model may be the
  most fragile. Source: `docs/research/2026-12-22-paper-viability/report.md` Conclusion.
