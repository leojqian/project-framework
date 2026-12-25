# Statistics rules

Choose methods that fit the design and name them before the run. These rules close the forks that went wrong.

## Specify tests that can answer the question
- **Never predict a null as "the interval includes 0".** Low power makes that likely whatever the truth. Test a
  specific contrast (for example an interaction: the gap at shift 0 minus the gap at shift 45), or an equivalence
  test with its power computed first.
- **No test true by construction.** A pooled test that the design nearly guarantees, or acceptance conditioned on
  the data you grade on, proves nothing.
- **Name the arms of every comparison in advance.** Picking the best arm after the data inflates its effect.
- **Name the primary mode or condition.** If two are reported, say which is primary.

## Intervals and units
- **Resample the unit of randomisation.** Repeated runs (epochs) of a task are clustered within the task; tasks
  generated from the same slot are clustered within the slot. A task-level bootstrap on clustered tasks covered
  0.850 at nominal 95%; a cluster-level interval covered 0.950.
- **With few clusters,** prefer a cluster-level t interval or an exact sign-flip test, and say below how many
  clusters a test is not run.
- **Floors and ceilings:** if many cluster means sit at 0 or 1, switch to the exact test named in advance.

## Power
- **Compute the minimum detectable effect** for each test at the planned sample, across plausible correlation
  within clusters.
- **Equivalence tests** need power computed first; widening the margin until it can pass makes "equivalent"
  meaningless.
- **Label replications that cannot fail** ("a sanity anchor, not new evidence").

## Multiple comparisons
- Name the correction and the family. Results added after the freeze get their own table and family.

## Exclusions and missing data
- Rules in code, before the run: what counts as a harness error, how many reruns, the cap above which an arm is
  excluded, how missing values score.

## Post hoc
- Labelled post hoc wherever it appears. Worded as "no longer detectable" or "inconclusive", never as a reversal,
  unless a registered test showed one.
