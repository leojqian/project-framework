# Preregistration: <study>

Written <date>, before <the scored run>. Seen before writing: <pilots, earlier versions, tuned constants>.
Replaces: <earlier draft, if any>.

## 1. Construct and scope
- What is measured, and what is not.
- Frozen files and their sha256; tag `<tag>`; timestamped outside git at <link>.
- Models or systems, with their generation settings.
- The exact run command.

## 2. Unit of inference
<What was sampled or randomised; how intervals resample it; number of clusters.>

## 3. Confirmatory hypotheses
| # | Prediction | Test | Threshold | Family / correction |
|---|---|---|---|---|
| H1 | <prediction> | <test on named arms, primary mode> | <threshold> | <family, correction> |

Decision rule: `<script>` reads the results and prints each verdict: confirmed / significant against prediction /
not confirmed / not testable.

## 4. Power
<Minimum detectable effect per test at the planned sample, across plausible within-cluster correlation.>

## 5. Baselines and tuned constants
<Each baseline and constant, where it was fitted, and anything seen and not used.>

## 6. Secondary, exploratory and sensitivity analyses
<Labelled as such; not used to decide the confirmatory verdicts.>

## 7. Exclusions, reruns and missing data
<Rules as code: what counts as a harness error, rerun count, exclusion cap, scoring of missing values.>

## 8. Analysis commands
```bash
<commands that produce every reported number>
```

## 9. Data seen before registration
<Every pilot and earlier result, with times.>

## 10. Scope and limitations
<What reproduces exactly and what only in distribution; known threats.>

## Deviations
| Date | Change | Reason | Did any score inform it? |
|---|---|---|---|
