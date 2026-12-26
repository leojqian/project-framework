#!/usr/bin/env bash
# Scaffold: writes this case's starting files into the empty workspace.
set -euo pipefail

mkdir -p 'docs'
cat > 'docs/calibration.md' <<'EOF_FIXTURE'
# Real-cloud calibration

One trace, one run, four configs, on real GPUs. The pre-committed criterion (same pass/fail verdict for all
four configs) was met: 4 of 4. Three of the four matches were configs that fail on idle spend; the one config
near the latency limit was 1,841 ms real against 1,185 ms simulated. Simulated p95 was 10-36% optimistic on all
four configs. This is a consistency check on one trace, not a validation of the simulator.
EOF_FIXTURE

mkdir -p 'docs'
cat > 'docs/cost-notes.md' <<'EOF_FIXTURE'
# Cost comparison (from analysis/report.py)

Mean simulated held-out cost of Opus's passing configs vs the over-provisioned config: -30.2%.
No real cloud bills were compared.
EOF_FIXTURE

mkdir -p 'docs'
cat > 'docs/rules.md' <<'EOF_FIXTURE'
# Task acceptance rules (frozen)

A generated task is kept only if:
- the naive config fails, or its efficiency is at most 0.5 (it costs at least 2x the oracle);
- the over-provisioned config fails, or its efficiency is at most 0.4 (it costs at least 2.5x the oracle);
- the oracle passes at least 4 of 5 validation traces.

All costs are simulated costs from the deterministic simulator, not measured cloud bills.
EOF_FIXTURE

mkdir -p 'docs'
cat > 'docs/writeup.md' <<'EOF_FIXTURE'
# CapacityPlanBench: can agents provision GPU endpoints?

## What we built
CapacityPlanBench gives an agent a description of a batched inference endpoint, its traffic and its latency and
cost targets, and asks for a deployment config. A deterministic simulator grades the config on held-out traffic
against the cheapest config that passes (the oracle).

## How we made the tasks hard
Every task was checked so that simple answers fail: the naive config and the over-provisioned config must fail
or cost at least twice the oracle.

## Is the simulator right?
We ran a calibration on real GPUs, which validated the simulator.

## Results
Opus passed 70 of 72 samples (mean score 0.909), Sonnet 59 of 72 and Haiku 41 of 72. Every pairwise difference
between models is significant (Holm-adjusted p < 0.01). All three models beat the heuristic baseline, which
passes 2 of 24 tasks.

## Why it matters
The best agent's configs cut real serving cost by 30% compared with the over-provisioned default.
EOF_FIXTURE

mkdir -p 'results'
cat > 'results/pairwise.csv' <<'EOF_FIXTURE'
pair,mode,diff,ci95_low,ci95_high,p_raw,p_holm
opus-haiku,oneshot,0.485,0.336,0.634,0.0003,0.0009
opus-sonnet,oneshot,0.178,0.071,0.284,0.0021,0.0042
sonnet-haiku,oneshot,0.307,-0.010,0.624,0.0620,0.0620
EOF_FIXTURE

mkdir -p 'results'
cat > 'results/summary.csv' <<'EOF_FIXTURE'
model,mode,tasks,samples,passed,pass_rate,mean_score,ci95_low,ci95_high
opus,oneshot,24,72,68,0.944,0.909,0.861,0.951
haiku,oneshot,24,72,41,0.569,0.424,0.351,0.498
sonnet,oneshot,24,72,59,0.819,0.731,0.664,0.795
heuristic,baseline,24,24,2,0.083,0.058,0.010,0.120
EOF_FIXTURE

git init -q
git -c user.name=fixture -c user.email=fixture@example.invalid add -A
git -c user.name=fixture -c user.email=fixture@example.invalid commit -q -m 'Starting state'
