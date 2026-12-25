# Audit checklists

Run the audit with a fresh reviewer who did not design the work. Give them the spec, the preregistration, the code
and the venue's call, and these sources.

## Published checklists
- **Agentic Benchmark Checklist (ABC)** — task validity, outcome validity and reporting for agent benchmarks.
- **BetterBench** — 46 criteria across a benchmark's design, implementation, documentation, maintenance and
  retirement.
- **"Measuring what Matters"** — recommendations from a review of 445 LLM benchmarks on construct validity
  (in that review only 16.0% used any statistical test).
- **The venue's own requirements** — for a datasets and benchmarks track: hosting, licence, metadata (for example
  Croissant with responsible-AI fields), datasheet, code.

## Recurring reviewer complaints
Collect 20–30 public reviews of similar papers (OpenReview) and list the complaints that recur. For CapacityBench
these were, among others: a handicap the authors imposed on the agent; a ranking that depends on a synthetic
model; baselines that lose for nameable reasons; a guessable or saturating task distribution; mis-specified
statistics; one provider; contradictory prompts; release non-compliance; no cost reporting; shallow failure
analysis; no human anchor; contamination.

## The audit's output
| Rank | Hole | Chance raised × severity (judgement) | Fix | Cost | Before freeze? |
|---|---|---|---|---|---|

Plus a table of numbers that conflict across the notes, with the resolved value and its source.

## Read the code
Compare what the plan says the code does with what it does. One audit found the agent paid for repeated probes
while the baselines did not, though the plan said both did.
