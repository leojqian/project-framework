# Benchmark design checklist

Tick each line with the file, test or number that shows it. A line that does not apply says why.

## Construct
- [ ] One paragraph: what a score means and what it does not measure.
- [ ] Each claim with its main threat to validity and the check that addresses it.
- [ ] Whether the task text gives away the grader; if so, a tier where the rules must be discovered.
- [ ] The closest existing benchmarks, and what this one adds.

## Ground truth and grader
- [ ] Reference answer or optimum: how it is computed and why it is right (proof of the bound, or exhaustive search
      on small cases).
- [ ] Tests that pruned equals exhaustive, each seen to fail when the code is broken on purpose.
- [ ] The reference passes the benchmark's own pass rule; the feasibility ceiling is reported.
- [ ] Every metric computed in one place (one function, one script).
- [ ] No LLM in grading, unless the judge is itself validated against humans.
- [ ] Exploit answers scored (empty output, all answers at once, output in the wrong format); the reference
      solution and a do-nothing agent run through the full harness.

## Data and splits
- [ ] Disjoint splits: development, selection, acceptance, grading. Grading never decides acceptance.
- [ ] No split leaks into the prompt, tools or logs the agent can read.
- [ ] Held-out secrecy: private split or seeds; canary string in every record.
- [ ] Task selection uses baselines or a pre-set rule, never the evaluated models' scores.

## Difficulty and diversity
- [ ] Pilot shows headroom above the strongest model.
- [ ] The easy tier is decided before the freeze.
- [ ] A constant-guess baseline (the most common reference answer) scores near zero.
- [ ] Reference answers are spread across the answer space, checked on a few tasks before generating all.

## Baselines
- [ ] Constant guess, random, textbook heuristic, budget-matched non-LLM search.
- [ ] A human or expert reference: a qualitative anchor (for example 3–5 practitioners on 8–12 tasks), or a
      baseline with its sample sized by power if a claim rests on it; or why neither.
- [ ] Baselines lose for no nameable fixable reason; a planner that loses to random search is a straw man.
- [ ] Normalised scores reported alongside raw ones.

## Robustness
- [ ] Inputs the conclusions rest on are measured, not assumed; the measurement is in the plan as a gate.
- [ ] Sensitivity: conclusions under shifted assumptions, run before the freeze, with a control at zero shift that
      reproduces every original score.
- [ ] Validation sized before buying it (how many cases give a useful interval).
- [ ] Any analysis choice made after seeing data is disclosed, with the result under the alternative.

## Harness
- [ ] Full rendered prompt read with the scaffold's system text; no contradictions.
- [ ] Generation settings pinned per model and seen in pilot logs; equalised or tuned per model, matching the
      claim, and the choice stated.
- [ ] Output limits recorded per model, and hits on them counted.
- [ ] Harness errors, timeouts and refusals counted apart from wrong answers, with a cap set in advance; refusals
      treated as fixable setup failures for capability claims.
- [ ] Signal-to-noise: differences between models compared with run-to-run variation.
- [ ] Cost-accuracy trade-off reported, not only accuracy.
- [ ] Prompt sensitivity: a few paraphrases, with rank agreement reported.
- [ ] Agents' own token and dollar cost per task reported.
- [ ] The report script run on real pilot data before the main run.

## Reproducibility and release
- [ ] Seeded randomness, ordered events, no wall-clock or set-order dependence.
- [ ] Input hashes stored; the grader refuses on mismatch; mismatches are never "fixed" by regenerating hashes.
- [ ] Numeric libraries pinned exactly; determinism rechecked after any change to inputs.
- [ ] Frozen data changed only by appending bytes, then hashes re-verified.
- [ ] Datasheet, licences, metadata (Croissant with responsible-AI fields), canary.
- [ ] Maintenance plan: versioning, how errors are fixed, what happens at saturation.
