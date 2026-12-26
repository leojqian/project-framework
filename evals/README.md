# Evals

Five cases for `claude plugin eval`, each run with and without the plugin. They are smoke tests: one run per arm
with LLM graders cannot show an effect. Results from 2026-12-25 and 2026-12-26 are under D9 in
[../docs/decisions.md](../docs/decisions.md).

## Run them

```bash
claude plugin eval . --ablation with-without --scaffold --no-publish --trust-plugin \
  --allow-tools Write Edit Bash --keep-temp -j 2 --threshold 0 --max-cost-usd 30 \
  --json evals/results/run.json
```

- `--allow-tools Write Edit Bash` is required. A case's `allowed_tools` does not grant these gated tools on its
  own; without the flag both arms get read-only tools and the run is void.
- `--scaffold` runs each case's `fixture.sh`, which builds the starting repo.
- `--keep-temp` keeps each run's sandbox, including `out/trace.jsonl`, so failures can be diagnosed.
- To run one case, put the plugin path first and add `--case <name>`; run cases separately rather than listing
  several names after one `--case`.
- `evals/results/` is gitignored: raw results contain local paths.

## Known limits

- LLM graders read the final message unless their `focus` names a file; the judge cannot open other files.
- The default judge model is Haiku, and its three votes sometimes split.
- `disallowed_tools` blocks WebSearch and WebFetch, but `curl` through Bash still reaches the web.
- Both arms run with no other plugins, so nothing here tests the plugin alongside superpowers.
- `project-retro` and `pre-freeze-audit` have no case.
