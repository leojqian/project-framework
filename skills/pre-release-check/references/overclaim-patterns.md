# Overclaim patterns

The first nine were written by a careful author (often an AI session) on CapacityBench and caught by a second
reader; the last four are patterns from published research on overclaiming. Search the text for them before
release.

| Pattern | Example | Write instead |
|---|---|---|
| A strong verb for a weak check | the calibration was "validated" (one trace, one run) | "a consistency check, not a validation" |
| A threshold from memory | over-provisioning "must cost at least twice the oracle" (the rule said 2.5×) | the value in the rule's source file |
| A universal with an exception | "every other pair p ≤ 0.0025" (two pairs were 0.062) | "every adjusted p ≤ 0.003 except two pairs (0.062 each)" |
| A null read as a reversal | "H5 does not survive", "erases the lead" (an underpowered test) | "no longer detectable; inconclusive, not a reversal" |
| A sequence claim with an exception | "frozen before any scored run" (a 6-task pilot was scored first) | "before the full run; a 6-task pilot came first" |
| A cause for an observation | "the near-optimal configs break first because they have no slack" | "one untested reading is …" |
| A hand-made number presented as generated | a headline typed after the run | "written by hand from the generated numbers" |
| A post-freeze or post-hoc result in the main table | a model added after the freeze, in the same p-value family | a separate table, labelled exploratory, without confirmatory p-values |
| A dropped qualifier | "the agent beats the heuristic" | "beats the heuristic, which passes 2 of 24 tasks" |
| Speculation presented as explanation (Lipton & Steinhardt 2018) | "the model fails because it cannot plan ahead" | "one possible reason, not tested here, is …" |
| A gain not traced to its cause | "our method improves the score by 0.1" (with three changes made at once) | an ablation, or "the combined changes" |
| Anthropomorphic or suitcase words | "the agent understands", "reasons", "human-level" | the measured behaviour, in plain terms |
| Spin around a null result (Boutron & Ravaud 2018) | a conclusion that leads with a secondary or subgroup result | the primary result first, as measured |

Also check:
- Numbers that appear in more than one file agree.
- Counts say which set they describe (the generated set or the frozen set).
- "Significant" names the test and correction.
- Novelty claims carry the search date and its blind spots.
