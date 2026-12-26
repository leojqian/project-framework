---
name: benchmark-design
description: Use when designing or changing an eval, benchmark, test set, task generator, grader, scoring rule, reference answer or baseline for measuring models or agents, when choosing what to measure and how, or when the user asks whether a benchmark measures what it claims, is too easy, or can be gamed.
---

# Benchmark design

The add-on to `project-playbook` for evals and benchmarks. Each rule protects the meaning of every score; a
"simplification" here quietly invalidates the results. The full checklist is in `references/design-checklist.md`
and the cases in `references/cases.md`.

## What it measures
- **State the construct:** what a score means, what it does not measure, and the threats to each claim.
- **Decide whether the task text gives the grader away.** With the exact rules in the prompt, an agent with code
  can rebuild the grader.

## Ground truth
- **A reference you can trust.** Where an optimum is computable, prove the search's bound and test that the
  pruned search equals the exhaustive one. Break the code on purpose to see each test fail.
- **The reference passes your own pass rule.** Report the feasibility ceiling where it does not.
- **Attack the grader:** score exploit answers (empty output, every possible answer at once), and run the
  reference solution and a do-nothing agent through the full harness.

## Data
- **Disjoint splits by role:** development (what the agent may probe), selection, acceptance, grading. Grading
  data never decides which tasks are kept.
- **The agent never sees grading data,** and a public regenerator makes the held-out split public: keep a private
  split or seeds, and add a canary.
- **Never select or tune tasks on the models being evaluated.** Choose by baseline difficulty or a pre-set rule.

## Difficulty
- **Headroom above the strongest model,** checked on a pilot. Decide the easy tier before the freeze.
- **Check answer diversity before generating the full set.** If one constant answer scores well, the tasks are
  guessable.

## Baselines
- **A competitive ladder:** a constant guess, random, a textbook heuristic and a budget-matched non-LLM search.
  Publish them and report normalised scores.
- **A human reference:** a few practitioners give a qualitative anchor; a human baseline that a claim rests on
  needs a sample sized by power.

## Robustness
- **Measure the inputs the conclusions rest on early,** and test how the conclusions shift when the model's
  assumptions shift, before the freeze.
- **Size a validation before paying for it.** One trace can pass a criterion and still be uninformative.
- **Exact-optimum scoring rewards precision over safety margin;** consider grading under a range of conditions.
- **Check signal against noise:** model differences should exceed run-to-run variation.

## Harness
- **Read the full rendered prompt with the scaffold's text** for contradictions.
- **Pin and record generation settings** (temperature, effort, output limits) and check in a pilot that they
  reach the API. Equalise them, or tune each model's setup, according to what the score claims (a fixed protocol
  or each model's best effort), and say which.
- **Count harness errors and refusals apart from wrong answers;** for a capability claim, treat refusals as setup
  failures to fix.
- **Report the agents' own cost** (tokens and dollars per task) and the cost-accuracy trade-off.

## Reproducibility
- Seeded randomness, hashed inputs, pinned numeric libraries, byte-identical regeneration, and a grader that
  refuses on a hash mismatch (one project). Say what reproduces exactly and what only in distribution.

## Release
Datasheet, licences, metadata (Croissant with its responsible-AI fields), a canary, and a maintenance plan:
versions, and what happens when the benchmark saturates (`pre-release-check` Part B).

Before the freeze: `pre-freeze-audit`.
