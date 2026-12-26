# Benchmark methodology: expert practice for evals, statistics and preregistration, and how two skills compare

Order of work: Part 1 (the four key-question sections below) was researched and written to this file before any file under `project-framework/skills/` was opened. Part 2 (the last two sections) was written afterwards. Sources are as of 2026-12-25; dates of older sources are given inline. Items marked "[not fetched this session]" are standard references cited from the researcher's knowledge, not re-read today; treat their wording as paraphrase.

---

## Part 1, Q1: What do experts recommend for designing AI evaluations and benchmarks?

### Takeaway
The four main checklists (ABC 2025, BetterBench 2024, "Measuring what Matters" 2025, NeurIPS E&D 2026 review guidance) agree on a core: define the construct and justify that tasks and metrics measure it; verify ground truth and the grader (oracle solvers, trivial "do-nothing" agents, validated judges); hold out test data and plan for contamination; report baselines (random/trivial, heuristic, human) and floors and ceilings; release code and prompts; and report uncertainty. Agentic-specific guidance (ABC, Kapoor et al., HAL) adds cost reporting, environment isolation and holdouts sized against overfitting. Adversarial filtering against a specific model is contested: experts warn it biases comparisons against that model and narrows coverage.

### Cited Findings

**Agentic Benchmark Checklist (ABC; Zhu, Kang et al., arXiv July 2025, NeurIPS 2025 D&B poster)**
- ABC has three parts: Task Validity (T), Outcome Validity (O) and Benchmark Reporting (R). It was synthesised "from our benchmark-building experience, a survey of best practices, and previously reported issues"; flaws in agentic benchmarks can mis-estimate performance "by up to 100% in relative terms" (e.g. SWE-bench Verified's insufficient tests; TAU-bench counting empty responses as success); applying ABC to CVE-Bench cut overestimation by 33% — [ABC, arXiv 2507.02825](https://arxiv.org/abs/2507.02825); [NeurIPS 2025 poster](https://nips.cc/virtual/2025/poster/121769)
- Task-validity items (paraphrased; the exact wording is in figures not extracted): T.1 specify tool/package versions; T.2 API availability and rate limits; T.3 detect API interruptions; T.4 clean up state between tasks; T.5 fully isolate agents from ground truth; T.6 make the environment reproducible and frozen at release; T.7 verify ground-truth correctness; T.8 verify task setup (solvability/ambiguity); T.9 provide an automatic oracle solver; T.10 inspect outliers in pilot runs for implementation bugs/shortcuts — [ABC HTML v5](https://arxiv.org/html/2507.02825v5)
- Outcome-validity items include: handle equivalent expressions and redundant words in string matching; prevent success by listing all answers or by guessing; pilot-test LLM judges for accuracy and self-consistency; manually verify unit tests; include all valid end states and check irrelevant state (out-of-scope changes); make parser format assumptions explicit — [ABC HTML v5](https://arxiv.org/html/2507.02825v5)
- Reporting items (Appendix F wording): R.3 "Includes measures to prevent data contamination, such as a private, held-out test set"; R.4 "measures or plans to consistently update challenges over time to avoid overfitting"; R.5 "Clearly states the relationship between the agent capabilities it aims to evaluate and the constructs or outcomes it measures"; R.7 "Describes steps taken to prevent, identify, and correct flaws"; R.8/R.9 qualitative and quantitative analysis of "unavoidable flaws (e.g., noise of ground truth)"; R.10 "Reports metrics about statistical significance, such as confidence intervals"; R.11 "Provides guidance on interpreting results with eval flaws"; R.12 "Reports results of non-AI baselines (e.g., human experts)"; R.13 "Reports results of trivial agents (e.g., one that does nothing)" — [ABC HTML v5, Appendix F](https://arxiv.org/html/2507.02825v5)
- Headline trivial-agent finding: a do-nothing agent passes 38% of τ-bench airline tasks, beating a GPT-4o agent; every benchmark ABC assessed scored 0 on R.10 (statistical significance) — [ABC HTML v5](https://arxiv.org/html/2507.02825v5)

**BetterBench (Reuel et al., NeurIPS 2024 D&B; arXiv Nov 2024)**
- 46 best practices across the lifecycle (design, implementation, documentation, maintenance; retirement named but not scored), applied to 24 benchmarks; "most benchmarks do not report statistical significance of their results nor allow for their results to be easily replicated"; it provides "a checklist for minimum quality assurance" — [BetterBench, arXiv 2411.12990](https://arxiv.org/abs/2411.12990)
- 14 of 24 benchmarks did not run multiple evaluations or report significance/uncertainty; 17 of 24 give no easy script to replicate their reported results — [BetterBench HTML](https://arxiv.org/html/2411.12990v1)
- Design criteria (App. J.1) include: "Definition of tested capability or characteristic"; "Involvement of domain experts"; "Includes floors and ceilings for metric"; "Includes human performance level"; "Includes random performance level"; "Addresses input sensitivity" (multiple semantically equivalent inputs); "Validated automatic evaluation available"; "Explanation of differences to related benchmarks" — [BetterBench HTML](https://arxiv.org/html/2411.12990v1)
- Implementation criteria include: "Script to replicate results is explicitly included"; "Inclusion of a globally unique identifier or encryption of evaluation instances" (canary/GUID or encrypted test data); "Inclusion of 'training_on_test_set' task" — [BetterBench HTML](https://arxiv.org/html/2411.12990v1)
- Documentation criterion 17: "Report statistical significance of benchmark results for at least one model"; also license, limitations, normative assumptions, construction process. Maintenance: "Code usability checked within the last year", "Maintained feedback channel for users", contact person — [BetterBench HTML](https://arxiv.org/html/2411.12990v1)
- BetterBench says construct validity was beyond its own assessment's scope (needs domain-expert analysis), and that its checklist gives only "minimum quality assurances", not fitness for a use case — [BetterBench HTML](https://arxiv.org/html/2411.12990v1)

**"Measuring what Matters" (Bean, Mahdi et al., arXiv Nov 2025; systematic review of 445 LLM benchmarks by 29 expert reviewers)**
- Eight recommendations: (1) define the phenomenon (operational definition, scope, sub-components measured separately); (2) measure only the phenomenon (control confounds such as format and instruction-following; validate answer parsers); (3) construct a representative dataset (principled rather than convenience sampling; check synthetic items; include variations that probe known sensitivities); (4) acknowledge limitations of reusing datasets; (5) prepare for contamination (test for it; keep held-out items); (6) use statistical methods (report sample size and power, uncertainty estimates, describe raters, keep label variability); (7) conduct an error analysis (are failures due to the construct or to confounds?); (8) justify construct validity (link phenomenon, tasks, metrics and claims; compare with similar benchmarks) — [Measuring what Matters, arXiv 2511.04703](https://arxiv.org/abs/2511.04703); [HTML](https://arxiv.org/html/2511.04703v1)
- Review statistics: 16.0% of benchmarks use uncertainty estimates or statistical tests; 53.4% justify construct validity; 78.2% define the phenomenon but 47.8% of definitions are contested; 27.0% use convenience sampling at least partly; 38.2% reuse data; 32.4% compare against a human baseline; under 10% use complete real-world tasks — [HTML](https://arxiv.org/html/2511.04703v1)

**Construct validity, scope and task selection**
- Raji, Bender et al. (2021): influential benchmarks are framed as "general" measures of progress, which is a construct-validity failure; benchmarks are limited, specific task sets — [Raji et al., arXiv 2111.15366](https://arxiv.org/abs/2111.15366)
- Bowman & Dahl (2021) give four criteria: (1) good performance should imply robust in-domain performance on the task; (2) examples "accurately and unambiguously annotated"; (3) "adequate statistical power"; (4) reveal harmful social biases. Adversarial filtering "does not ensure that the resulting dataset supports a valid test of model ability" and "can systematically eliminate coverage of ... skills that are necessary for the task but already well-solved by the adversary model"; a 1-point MDE needs "a few thousand examples" under typical NLU conditions — [Bowman & Dahl, arXiv 2104.02145](https://arxiv.org/abs/2104.02145)
- Phang et al. (2021): AFLite-filtered evaluation sets are harder, but rankings are "unstable and highly sensitive to the choice of adversary model", filtering oversamples low-agreement items, and it disproportionately hurts the adversary model — [Phang et al., arXiv 2111.08181](https://arxiv.org/abs/2111.08181)
- Dynabench (2021) argues for dynamic human-and-model-in-the-loop collection because models saturate static benchmarks quickly yet fail simple challenge examples — [Kiela et al., arXiv 2104.14337](https://arxiv.org/abs/2104.14337)
- Heineman et al. (2025): benchmarks should be chosen or built for high "signal" (separating better from worse models) and low "noise"; filtering noisy subtasks improves multi-task reliability — [Signal and Noise, arXiv 2508.13144](https://arxiv.org/abs/2508.13144)

**Ground truth and grading**
- Test-set label errors average at least 3.3% across 10 common datasets and can flip model rankings — [Northcutt et al., arXiv 2103.14749](https://arxiv.org/abs/2103.14749)
- UK AISI (Sept 2024): refine questions and answers over "2-3 rounds"; use multiple expert graders; validate LLM auto-graders against experts with Krippendorff's alpha; check grader bias against certain models; re-grade ~50 answers by experts when a new, stronger model is tested; give partial-credit criteria — [AISI, Early insights from QA evaluations](https://www.aisi.gov.uk/blog/early-insights-from-developing-question-answer-evaluations-for-frontier-ai)

**Held-out splits, contamination and canaries**
- Kapoor et al. (2024): "many agent benchmarks have inadequate holdout sets, and sometimes none at all", producing agents that overfit; they prescribe holdouts matched to the level of generality claimed — [AI Agents That Matter, arXiv 2407.01502](https://arxiv.org/abs/2407.01502)
- METR (March 2024) and AISI (Oct 2024): separate dev and test tasks for elicitation; "elicitation can also overestimate capabilities when the same tasks are used during elicitation and evaluation" — [METR elicitation guidelines](https://metr.org/blog/2024-03-15-guidelines-for-capability-elicitation/); [AISI early lessons](https://www.aisi.gov.uk/blog/early-lessons-from-evaluating-frontier-ai-systems)
- Jacovi et al. (2023): encrypt public test data with a public key and license it against derivative redistribution; refuse to evaluate on APIs without training-exclusion controls; avoid items whose solutions appear on the web — [Jacovi et al., arXiv 2305.10160](https://arxiv.org/abs/2305.10160)
- BetterBench scores a GUID/canary string or encryption, plus a "training_on_test_set" task — [BetterBench HTML](https://arxiv.org/html/2411.12990v1)

**Baselines**
- ABC R.12/R.13 (non-AI and trivial agents); BetterBench floors, ceilings, human and random levels; MwM finds 32.4% of benchmarks use a human baseline — sources above
- Wei et al. (ICML 2025 position): human baselines are "neither sufficiently rigorous nor sufficiently well-documented"; they give a reporting checklist (recruitment, sample size, incentives, conditions matched to the model's) and reviewed 115 baselines — [Wei et al., arXiv 2506.13776](https://arxiv.org/abs/2506.13776)
- AISI: choose baseliners to match the risk question, red-team pay incentives, and size the human cohort with power calculations — [AISI QA insights](https://www.aisi.gov.uk/blog/early-insights-from-developing-question-answer-evaluations-for-frontier-ai)

**Harness and prompt sensitivity**
- Formatting changes alone move few-shot accuracy by up to 76 points (LLaMA-2-13B); format performance correlates only weakly across models, so comparing models on one fixed format is questionable; report a range across plausible formats — [Sclar et al., arXiv 2310.11324](https://arxiv.org/abs/2310.11324)
- lm-eval-harness authors: prompt choice changed scores by >20% in some cases and changed rankings; release exact evaluation code and prompts, report "the amount of prompt engineering performed and on which models and evaluation sets", report variance over runs or significance, and do qualitative error analysis — [Biderman et al., arXiv 2405.14782](https://arxiv.org/abs/2405.14782)
- Anthropic (Oct 2023): changing MMLU options from (A) to (1) "can lead to a ~5% change in accuracy"; BBQ's bias score of 0 turned out to mean the model barely answered, caught by a control check — [Anthropic, Challenges in evaluating AI systems](https://www.anthropic.com/research/evaluating-ai-systems)
- METR: use the best available scaffolding; classify failures as spurious vs real; check that removing or redoing runs does not lower the score (else gaming) — [METR](https://metr.org/blog/2024-03-15-guidelines-for-capability-elicitation/)

**Cost reporting**
- Kapoor et al.: accuracy-only evaluation produced "needlessly complex and costly" agents; evaluate cost and accuracy jointly (Pareto frontier) — [arXiv 2407.01502](https://arxiv.org/abs/2407.01502)
- HAL (Oct 2025): standardised harness across 9 models × 9 benchmarks (21,730 rollouts, ~$40,000), shares all logs, and found agents "searching for the benchmark on HuggingFace instead of solving a task" — [HAL, arXiv 2510.11977](https://arxiv.org/abs/2510.11977)
- HELM (2022) reports 7 metrics including efficiency, standardises conditions across 30 models and releases all prompts and completions — [HELM, arXiv 2211.09110](https://arxiv.org/abs/2211.09110)

**Datasheets and metadata**
- Datasheets document motivation, composition, collection process, recommended uses, and more — [Gebru et al., arXiv 1803.09010](https://arxiv.org/abs/1803.09010) (first posted 2018)
- Croissant RAI 1.0 (2024-03-06) fields: data collection, preprocessing, annotation (protocol, platform, annotations per item, annotator demographics, machine annotation tools), `rai:dataBiases`, `rai:dataLimitations`, personal/sensitive information, `rai:dataUseCases`, social impact, release/maintenance plan — [Croissant RAI spec](https://docs.mlcommons.org/croissant/docs/croissant-rai-spec.html)
- NeurIPS 2026 E&D requires Croissant core plus RAI fields for dataset contributions; missing RAI fields "may constitute grounds for rejection" — [NeurIPS 2026 E&D call](https://neurips.cc/Conferences/2026/CallForEvaluationsDatasets); [NeurIPS RAI metadata blog, May 2026](https://blog.neurips.cc/2026/05/04/responsible-ai-metadata-requirements-for-the-evaluations-and-datasets-track-neurips-2026/)

### Inferences
- Where sources overlap, the strongest agreement is on: an explicit construct and the argument linking it to tasks and metrics; verified ground truth and graders (oracle and trivial-agent checks); held-out data; baselines; open code and prompts; and uncertainty reporting. These are the items a rule set should cover first.
- The "oracle" in ABC T.9 is a check that tasks are solvable and the harness is configured correctly. It is not an optimisation reference like a "cheapest passing config". A benchmark that scores against an optimum still needs T.9-style solvability checks.
- Adversarial filtering on the models being evaluated is the clearest case of disagreement with naive practice. Bowman & Dahl and Phang et al. say it should not be used to build the scored set, or should at least be disclosed and checked against models other than the adversary.

### Gaps
- The exact T.1–T.10 and O-item wording of ABC is in figures I could not extract; the T and O wording above is paraphrased from the text.
- I could not confirm BetterBench's per-stage criterion counts (46 total is from the abstract).
- I did not find whether "Measuring what Matters" includes a numbered appendix checklist; only the eight recommendations were confirmed.
- I found no official NeurIPS document listing *common reviewer complaints* for benchmark papers with frequencies (see Q4).

---

## Part 1, Q2: What do experts recommend for the statistics of model evaluations?

### Takeaway
Treat an eval as an experiment that samples from a super-population of questions: report standard errors; cluster them on the unit of randomisation; compare models with paired, question-level differences; reduce within-question variance by resampling; and plan sample size with a power analysis and minimum detectable effect. CLT intervals are unreliable below a few hundred items; with few clusters, cluster-robust SEs are too small. When several hypotheses are tested, control family-wise error (Holm) or false discovery rate (Benjamini-Hochberg). To claim "no meaningful difference", use an equivalence test (TOST) against a pre-specified smallest effect of interest; a CI that includes 0 is not evidence of no effect.

### Cited Findings
- Miller (Anthropic, Nov 2024) recommends five things: (1) CLT standard errors; (2) "When questions are drawn in related groups, computing clustered standard errors"; (3) reduce variance by resampling answers and using next-token probabilities; (4) "conducting statistical inference on the question-level paired differences"; (5) "Using power analysis to determine whether an eval (or a random subsample) is capable of testing a hypothesis of interest" — [Miller, arXiv 2411.00640](https://arxiv.org/abs/2411.00640); [Anthropic blog, 2024-11-19](https://www.anthropic.com/research/statistical-approach-to-model-evals)
- Clustered SEs "can be over 3X larger than naive standard errors"; "We therefore recommend using the paired version of the standard error estimate wherever practicable"; do not lower temperature to reduce variance; report the SE beside each mean, the number of questions (and clusters), and for comparisons the pairwise differences, their SEs and score correlations; Miller suggests "new evals should contain at least 1,000 questions" — [Miller HTML](https://arxiv.org/html/2411.00640v1)
- CLT-based intervals "dramatically" underestimate uncertainty for benchmarks with fewer than a few hundred items; use alternatives such as Bayesian/beta-binomial or exact intervals — [Bowyer et al., ICML 2025 position, arXiv 2503.01747](https://arxiv.org/abs/2503.01747)
- With few clusters (rough guide: under 20–50), unadjusted cluster-robust tests "over-reject and confidence intervals are too narrow"; remedies are bias-corrected variance or a cluster bootstrap with asymptotic refinement (wild cluster bootstrap) — [Cameron & Miller 2015, J. Human Resources](https://jhr.uwpress.org/content/50/2/317); [MacKinnon, Nielsen & Webb 2022, arXiv 2205.03285](https://arxiv.org/abs/2205.03285)
- Power: "underpowered experiments are common in the NLP literature"; small GLUE test sets leave most state-of-the-art comparisons underpowered; 2,000-sentence MT test sets have ~75% power for 1 BLEU — [Card et al., EMNLP 2020, arXiv 2010.06595](https://arxiv.org/abs/2010.06595)
- Variance sources include seed variance; framing choice tasks as completion can reduce variance; IRT and item analysis gave little reduction — [Madaan et al., arXiv 2406.10229](https://arxiv.org/abs/2406.10229)
- Multiple datasets/comparisons need explicit multiplicity control; Dror et al. propose a replicability-analysis framework (partial conjunction with FWER/FDR control) instead of counting wins — [Dror et al., TACL 2017, arXiv 1709.09500](https://arxiv.org/abs/1709.09500)
- Holm's step-down procedure controls family-wise error rate and is uniformly at least as powerful as Bonferroni — [Holm 1979, Scand. J. Statistics](https://www.jstor.org/stable/4615733) [not fetched this session]
- Benjamini-Hochberg controls the false discovery rate under independence or positive dependence — [Benjamini & Hochberg 1995, JRSS-B](https://www.jstor.org/stable/2346101) [not fetched this session]
- Lakens (2017): "It is statistically impossible to support the hypothesis that a true effect size is exactly zero"; "Psychologists often incorrectly conclude there is no effect based on a nonsignificant test result"; TOST against bounds set from the smallest effect size of interest (SESOI), equivalent to a 90% CI inside the bounds; "By far the best solution would be for researchers to specify their SESOI" in advance; an equivalence claim "should also include the equivalence bounds" — [Lakens 2017, SPPS (PMC)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5502906/)
- "Absence of evidence is not evidence of absence" — [Altman & Bland 1995, BMJ](https://www.bmj.com/content/311/7003/485) [not fetched this session]; a non-significant result or a CI covering 0 does not show no effect, and observed ("post hoc") power adds nothing beyond the p-value — [Greenland et al. 2016, Eur J Epidemiol](https://link.springer.com/article/10.1007/s10654-016-0149-3); [Hoenig & Heisey 2001, Am. Statistician](https://doi.org/10.1198/000313001300339897) [both not fetched this session]
- Reporting practice is poor: 16% of 445 benchmarks report uncertainty or tests (MwM); 14/24 lack significance or repeated runs (BetterBench); all ABC-assessed agentic benchmarks score 0 on R.10 — sources in Q1
- lm-eval reports bootstrapped standard errors by default — [Biderman et al., arXiv 2405.14782](https://arxiv.org/abs/2405.14782)
- AISI samples ~5 answers per question and averages grades, and uses power calculations to size human-baseline cohorts — [AISI QA insights](https://www.aisi.gov.uk/blog/early-insights-from-developing-question-answer-evaluations-for-frontier-ai)

### Inferences
- For a benchmark whose unit of randomisation is a small number of traces, tasks or environments per item, the effective sample size is the number of independent clusters, not the number of rows. With few clusters, a naive cluster-robust SE is itself biased low, so a cluster bootstrap with refinement or an exact or Bayesian interval is safer.
- "The CI includes 0" licenses only "not detected at this n". A rule set that wants to say "no difference" needs a pre-specified SESOI and a TOST (or 90% CI inside bounds). Without one, the claim should be "inconclusive".
- Holm and BH answer different questions: Holm for "any false claim among these confirmatory hypotheses", BH for screening many exploratory comparisons. A rule set should say which family each applies to, and that the family must be defined before seeing results.

### Gaps
- I found no expert source giving a single recommended minimum number of items or seeds for agentic benchmarks. Miller's 1,000 is for QA-style evals, and Bowyer's "few hundred" is a CLT threshold, not a design target.
- Holm, BH, Altman & Bland, Greenland and Hoenig & Heisey were cited from knowledge, not re-fetched.

---

## Part 1, Q3: What do experts recommend for preregistration?

### Takeaway
Preregistration exists to separate prediction from postdiction: "its purpose is to make clear which is which" (Nosek et al. 2018). Register hypotheses and the analysis plan, including decision trees for data-dependent choices, before seeing outcomes. Certify exactly what data were seen before registering. Report every preregistered analysis. Disclose deviations in a structured table giving type, reason, timing relative to data access, and reader impact. Exploratory work stays allowed but is labelled. In ML, preregistration means fixing the problem, splits, metrics and baselines before training, and model details before touching the test set (Hofman et al. 2023). Frontier-eval bodies (AISI) preregister the form of results and thresholds.

### Cited Findings
- "Preregistration distinguishes analyses and outcomes that result from predictions from those that result from postdictions"; "Preregistration does not favor prediction over postdiction; its purpose is to make clear which is which" — [Nosek et al. 2018, PNAS (PMC)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500/)
- Nosek et al. list nine challenges and remedies: document changes to procedure; for assumption violations use staged preregistration, blinded data or a preregistered decision tree; for pre-existing data "'Pure' preregistration is still possible if no one has observed the data" and authors should certify what was observed; for many experiments, treat early ones as exploratory and "achieve confirmatory research via replication"; report all outcomes across a research programme so multiple comparisons can be corrected; "Preserving the diagnosticity of P values means reporting them only when testing predictions"; split samples, where "Sealing a dataset and preregistering the outcomes of the discovery process before unsealing converts postdictions ... to predictions for the holdout"; all preregistered analyses should be reported — [Nosek et al. 2018 (PMC)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500/)
- Registered Reports: methods are reviewed before data collection, with in-principle acceptance, and Stage 2 judges adherence, not results — [Nosek et al. 2018 (PMC)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500/)
- OSF Prereg form asks when you registered relative to the data: before data creation; before any human observation (which "includes preliminary analysis and descriptive statistics"); before accessing; after access but before analysis related to the plan (including summary statistics); after some analysis. If registered after access, explain how access was limited; a suggested strategy is to explore a small portion and run the registered analysis on the unexamined portion — [OSF Prereg form v1 via preregr](https://search.r-project.org/CRAN/packages/preregr/vignettes/form_OSFprereg_v1.html); [OSF preregistration template wiki](https://osf.io/x4gzt/wiki/Preregistration%20Template)
- Willroth & Atherton (AMPPS, Feb 2024): a Preregistration Deviation table with No., Type, Reason, Timing, Original wording, Deviation description and Reader impact, plus a separate table for "unregistered steps". Timing runs from before data collection to "after results of preregistered approach were known", because "data-dependent deviations increase risk of bias". Changing alpha or sidedness is "arbitrary" and "should be avoided". Where a reviewer prefers another approach, follow the plan in primary analyses and add the alternative as a sensitivity analysis. "Overreport rather than underreport", and always disclose that there was a preregistration — [Willroth & Atherton 2024](https://journals.sagepub.com/doi/10.1177/25152459231213802) (read via [author PDF](https://uopsych.github.io/psy611/readings/willroth_atherton_2024.pdf))
- Lakens (Collabra, May 2024) gives an error-statistical (severity-based) framework for when to deviate and how to report it — [Lakens 2024](https://online.ucpress.edu/collabra/article/10/1/117094/200766/When-and-How-to-Deviate-From-a-Preregistration) (abstract only; full text returned 403)
- Hofman et al. (2023) give a two-phase ML template. Phase A, before training: research question, outcome, features, training data, test-data construction, transformations, metrics (with thresholds), baselines. Phase B, before testing: method, training details (seeds, hyperparameters, compute), "Have you in any way previously accessed the test data?", secondary/exploratory analyses, and "plan adjustments" relative to earlier answers. Exploring data properties before Phase A is fine; modelling feature-outcome relations is not. Participants noted pre-registration gives no guarantee against undisclosed deviation — [Hofman et al., arXiv 2311.18807](https://arxiv.org/abs/2311.18807)
- NeurIPS 2020 "pre-registration experiment" and 2021 "pre-registration workshop": papers reviewed on protocol before results, published in PMLR v148 and v181 — [NeurIPS 2020 workshop](https://neurips.cc/virtual/2020/public/workshop_16158.html); [NeurIPS 2021 workshop](https://neurips.cc/virtual/2021/workshop/21885); [PMLR v148](https://proceedings.mlr.press/v148/bertinetto21a.html)
- UK AISI "fully researches, develops, and designs its evaluations in advance of using them", preregisters the "overall form of results", and aims to "clearly define in advance which evaluation results we would consider above the threshold" — [AISI early lessons, Oct 2024](https://www.aisi.gov.uk/blog/early-lessons-from-evaluating-frontier-ai-systems)
- Lakens (2017): equivalence bounds should be pre-specified, which links preregistration to the statistics in Q2 — [Lakens 2017 (PMC)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5502906/)

### Inferences
- The expert-standard data-seen statement is graded (none / existed but not accessed / accessed but not analysed / partly analysed) and names who saw what. A yes/no "have you seen the data" field is weaker than OSF's.
- In an eval, "data" includes model outputs on the test split, pilot runs and dev-set scores. A pilot on the scored items before registration falls into the OSF category "accessed and analysed some data", and must be declared as such.
- A good deviation record has a timing column relative to results, not only relative to registration; that is the field reviewers use to judge risk of bias.

### Gaps
- I could not read Lakens (2024) in full, so its specific decision rules are not quoted.
- I found no ML-specific registry widely used for eval preregistration in 2026. OSF and AsPredicted remain general-purpose; the NeurIPS pre-registration workshops appear not to have continued after 2021, and no source found confirms either way.

---

## Part 1, Q4: What do methodology audits and peer reviewers look for in benchmark papers?

### Takeaway
NeurIPS (D&B track 2021–2025, renamed Evaluations & Datasets in 2026) reviews on quality, clarity, significance and originality. For benchmarks, reviewers check: rigour of task design and item selection; whether saturation or overfitting is addressed; whether another team could re-run it; statistical soundness and validity of the evaluation protocol; the evaluative claims made and the assumptions behind them; documented data with RAI fields; and accessible code and data at submission. Audit papers (ABC, BetterBench, MwM) document the most frequent failures: no uncertainty reporting, no replication script, unvalidated graders, missing trivial or human baselines, and weak construct justification.

### Cited Findings
- NeurIPS 2026 E&D reviewer guidance for benchmarks: "Evaluate the rigor of task design, item selection, and evaluation setup"; "Assess whether benchmark saturation or overfitting is adequately addressed"; "Could another team re-run the benchmark from this paper?"; "Does it change how we measure progress in this area?"; for methods and metrics, "Assess the statistical soundness, rigor, and validity of proposed evaluation protocols or metrics"; reviewers should "reflect on the evaluative claims made by the authors"; for datasets, check "what specific evaluative claims their dataset supports, under what assumptions those claims hold"; "Datasets-as-endpoints don't meet the bar on their own"; authors are rewarded for being upfront about limitations — [NeurIPS 2026 E&D Reviewer Guidelines](https://neurips.cc/Conferences/2026/EvaluationsDatasetsReviewerGuidelines)
- NeurIPS 2026 E&D call: submissions must "clearly articulate the evaluative role their contribution plays"; negative results and critical analyses are welcome; code is required when the contribution is a reusable executable artifact; data and code must be hosted, accessible and documented at submission — [NeurIPS 2026 E&D CFP](https://neurips.cc/Conferences/2026/CallForEvaluationsDatasets)
- NeurIPS 2025 D&B: data and code must be accessible at submission, and "Non-compliance justifies the desk rejection of the paper"; Croissant is required; "Private data sets, however, cannot be listed as contributions" — [NeurIPS 2025 D&B CFP](https://neurips.cc/Conferences/2025/CallForDatasetsBenchmarks)
- 2026 cycle: 3,757 valid submissions, 970 accepted (25.8%); 2,520 submissions included a dataset and so fell under the RAI metadata requirement; single-author papers had the lowest acceptance (7%) — [NeurIPS blog, Reflections on the 2026 E&D track](https://blog.neurips.cc/2026/12/04/reflections-on-the-neurips-2026-evaluations-datasets-track/)
- Answering "no" to a checklist question is typically not grounds for rejection — [NeurIPS 2026 E&D Reviewer Guidelines](https://neurips.cc/Conferences/2026/EvaluationsDatasetsReviewerGuidelines) (via search summary)
- Audit findings that map to typical reviewer complaints: statistical significance missing (BetterBench 14/24; ABC R.10 all 0; MwM 16% report it); replication scripts missing (BetterBench 17/24); outcome-validity bugs inflating scores up to 100% (ABC); construct validity not justified in ~47% (MwM) — sources in Q1 and Q2
- METR suggests an external red-team or another team should test the claim that no easy elicitation improvement exists — [METR](https://metr.org/blog/2024-03-15-guidelines-for-capability-elicitation/)

### Inferences
- Reviewers judge whether the *evaluative claim* is supported; a benchmark paper should state its claims and their assumptions explicitly, because the 2026 guidance tells reviewers to look for exactly that.
- Saturation and headroom are now an explicit review item (2026). A new benchmark should show that current models are not at ceiling and that the scale can separate models.

### Gaps
- I found no published tally of the most common reasons benchmark papers are rejected. The complaints listed here are inferred from review criteria and audit papers, not from review statistics.
- The 2026 reflections post is long (~980k characters) and I read only its opening, so it may contain more lessons.

---

## Part 2, Q5: How does each rule in the two skills compare with expert practice?

Files read only after Part 1 was saved: `skills/benchmark-design/SKILL.md`, `references/design-checklist.md`, `skills/pre-freeze-audit/SKILL.md`, `references/stats-rules.md`, `references/checklists.md`, `templates/preregistration.md`. The two `references/cases.md` files were not in scope and were not read. Paths below are relative to `skills/`. One extra source was checked after reading the skills, to test PF-A5 and PT-10: OSF-based template field names and the PNAS Nexus Registered Reports guidelines.

### Takeaway
Of 81 rules classified, 47 agree, 22 partly agree, 12 are ours only and none is a clean conflict. Five of the "partly agrees" rules contain a clause that experts contradict:
- **BD-15 and DC-17:** equalising generation settings across models, where METR and AISI elicit each model at its best.
- **DC-18:** counting refusals apart, where METR says refusals should be fixed by elicitation.
- **DC-11:** a 3–5-person human anchor, where AISI sizes baseline cohorts by power and Wei et al. set reporting rules.
- **SR-8:** giving post-freeze results their own corrected "family", where Nosek reserves p-values for predictions.

The skills are stricter than any expert source on reproducibility (hash refusal, byte-identical regeneration) and on keeping grading data out of task selection. They are lighter than experts on paired model comparisons, preregistration bookkeeping (graded data-seen status, full deviation table, stopping rule), error analysis, grader red-teaming and human-baseline rigour. The skills describe ABC accurately. Their BetterBench and "Measuring what Matters" descriptions each have one small inaccuracy.

### Cited Findings

Verdict key: **A** agrees, **P** partly agrees, **C** conflicts, **O** ours only. Source short names: ABC = [arXiv 2507.02825](https://arxiv.org/abs/2507.02825); BB = BetterBench [arXiv 2411.12990](https://arxiv.org/abs/2411.12990); MwM = Measuring what Matters [arXiv 2511.04703](https://arxiv.org/abs/2511.04703); Miller = [arXiv 2411.00640](https://arxiv.org/abs/2411.00640); METR = [elicitation guidelines](https://metr.org/blog/2024-03-15-guidelines-for-capability-elicitation/); AISI-QA = [AISI QA insights](https://www.aisi.gov.uk/blog/early-insights-from-developing-question-answer-evaluations-for-frontier-ai); AISI-L = [AISI early lessons](https://www.aisi.gov.uk/blog/early-lessons-from-evaluating-frontier-ai-systems); Nosek = [PNAS 2018](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500/); W&A = [Willroth & Atherton 2024](https://journals.sagepub.com/doi/10.1177/25152459231213802); Hofman = [arXiv 2311.18807](https://arxiv.org/abs/2311.18807); Lakens17 = [Lakens 2017](https://pmc.ncbi.nlm.nih.gov/articles/PMC5502906/); Kapoor = [arXiv 2407.01502](https://arxiv.org/abs/2407.01502); HAL = [arXiv 2510.11977](https://arxiv.org/abs/2510.11977); Biderman = [arXiv 2405.14782](https://arxiv.org/abs/2405.14782); Sclar = [arXiv 2310.11324](https://arxiv.org/abs/2310.11324); Phang = [arXiv 2111.08181](https://arxiv.org/abs/2111.08181); B&D = Bowman & Dahl [arXiv 2104.02145](https://arxiv.org/abs/2104.02145); Wei = [arXiv 2506.13776](https://arxiv.org/abs/2506.13776); Jacovi = [arXiv 2305.10160](https://arxiv.org/abs/2305.10160); C&M = Cameron & Miller [JHR 2015](https://jhr.uwpress.org/content/50/2/317); Bowyer = [arXiv 2503.01747](https://arxiv.org/abs/2503.01747); NeurIPS-R = [2026 E&D reviewer guidelines](https://neurips.cc/Conferences/2026/EvaluationsDatasetsReviewerGuidelines); NeurIPS-C = [2026 E&D call](https://neurips.cc/Conferences/2026/CallForEvaluationsDatasets); RR-PNASN = [PNAS Nexus Registered Reports guidelines](https://academic.oup.com/pnasnexus/pages/registered-reports-guidelines); OSF-T = OSF-based template fields "Stopping rule", "Inference criteria", "Data exclusion", "Missing data" as reproduced in a [university adaptation of the OSF template](https://www.psy.uni-hamburg.de/arbeitsbereiche/paedagogische-psychologie-und-persoenlichkeitsentwicklung/-downloads/osf-pre-vorlage.pdf) and a [registered-report template mapping, arXiv 2602.09292](https://arxiv.org/pdf/2602.09292) (live OSF form not rendered).

#### `benchmark-design/SKILL.md` (every bullet)

| ID | Rule (short quote) | V | Expert source(s) | What experts recommend instead, or note |
|---|---|---|---|---|
| BD-1 | "State the construct: what a score means, what it does not measure, and the threats to each claim." | A | MwM rec 1 and 8; ABC R.5; BB J.1 #1; [Raji et al.](https://arxiv.org/abs/2111.15366) | MwM also asks that sub-components be measured separately. |
| BD-2 | "Decide whether the task text gives the grader away." | P | ABC T.5 (isolate agents from ground truth), T.10 (shortcuts); HAL (agents looked up the benchmark online) | Experts treat this as isolation plus construct definition: whether rebuilding the grader is a legitimate strategy depends on the claim (MwM rec 2). They also try exploit answers against the grader (ABC O.b.2, O.g.3). |
| BD-3 | "Where an optimum is computable, prove the search's bound and test that the pruned search equals the exhaustive one. Break the code on purpose" | P | ABC T.7 (verify ground truth); B&D criterion 2; [Northcutt et al.](https://arxiv.org/abs/2103.14749) | The aim agrees. The methods (bound proof, pruned equals exhaustive, deliberate breakage) are ours only. Experts add a quantified estimate of residual ground-truth noise and its effect on scores (ABC R.8/R.9). |
| BD-4 | "The reference passes your own pass rule. Report the feasibility ceiling where it does not." | A | ABC T.8/T.9 (solvable tasks; automatic oracle solver); BB J.1 #9 (floors and ceilings) | ABC runs the oracle through the harness end to end, which also catches harness bugs. |
| BD-5 | "Disjoint splits by role ... Grading data never decides which tasks are kept." | A | Hofman (test set "used once and only once"); METR and AISI-L (dev vs test); Nosek (sealed holdout); Kapoor | The four named roles are ours. Kapoor adds: match the holdout type to the generality claimed. |
| BD-6 | "The agent never sees grading data ... keep a private split or seeds, and add a canary." | A | ABC R.3 ("a private, held-out test set"), T.5; BB J.2 #6; Jacovi | Jacovi adds: encrypt any public test files, license them against redistribution, and avoid APIs that may train on inputs. |
| BD-7 | "Never select or tune tasks on the models being evaluated." | A | Phang (filtering "disproportionately" hurts the adversary model; rankings unstable); B&D; METR/AISI-L (tuning on test tasks overstates capability) | Dynabench ([Kiela et al.](https://arxiv.org/abs/2104.14337)) is an accepted counter-practice: model-in-the-loop collection, disclosed, with comparisons that reach beyond the adversary. "Never" is stricter than the field but a safe default. |
| BD-8 | "Headroom above the strongest model, checked on a pilot. Decide the easy tier before the freeze." | P | Headroom: B&D, Phang, NeurIPS-R ("saturation or overfitting"). Easy tier: ours only | Experts also want separability, not just headroom: high signal-to-noise ([Heineman et al.](https://arxiv.org/abs/2508.13144)), adequate power (B&D), and a plan to refresh tasks (ABC R.4). |
| BD-9 | "Check answer diversity ... If one constant answer scores well, the tasks are guessable." | A | ABC O.b.3, O.h.2 (no success by guessing), R.13; BB J.1 #11 | |
| BD-10 | "A competitive ladder: a constant guess, random, a textbook heuristic, a budget-matched non-LLM search, and a human or expert anchor" | A | ABC R.12/R.13; BB J.1 #9–#11; Kapoor (simple, cost-matched baselines); Wei | The skill says nothing about how to run or report a human baseline (Wei: recruitment, expertise, n, incentives, matched conditions). |
| BD-11 | "Measure the inputs the conclusions rest on early, and test how the conclusions shift when the model's assumptions shift, before the freeze." | P | ABC R.8/R.9 (impact of unavoidable flaws, qualitative and quantitative); MwM rec 8 | Experts ask for the quantified impact in the report. Making it a pre-freeze gate is ours. No eval source addresses sensitivity to a simulator's assumptions. |
| BD-12 | "Size a validation before paying for it." | A | Miller (power analysis); [Card et al.](https://arxiv.org/abs/2010.06595); AISI-QA (power calculations) | |
| BD-13 | "Exact-optimum scoring rewards precision over safety margin; consider grading under a range of conditions." | O | Adjacent only: [HELM](https://arxiv.org/abs/2211.09110) robustness; Sclar (range across formats). Both concern input perturbation, not grading conditions | |
| BD-14 | "Read the full rendered prompt with the scaffold's text for contradictions." | P | Biderman (release exact prompts; report prompt engineering done); METR (spurious failures from "incorrect assumptions about the task context"); [Anthropic 2023](https://www.anthropic.com/research/evaluating-ai-systems) (HELM format misrepresented Claude) | Experts' main requirement is to publish the exact full prompts, so that others can do this check. |
| BD-15 | "Pin generation settings ..., equalise them across models, and check in a pilot that they reach the API." | P (one clause contradicted) | Pin and report: Biderman; Miller ("In neither case should the sampling temperature be adjusted" to cut variance). Equalise: HELM standardises conditions (agrees), but METR (best scaffolding per model) and AISI-QA ("best techniques vary between model families") conflict | Choose by construct. For a capability claim, elicit each model at its best and report the effort. For a controlled comparison, equalise and state that the ranking holds only at those settings. |
| BD-16 | "Count harness errors apart from model failures." | A | ABC T.2/T.3; METR (bugs are spurious failures); AISI-QA (accuracy among attempted vs all); RR-PNASN | |
| BD-17 | "Report the agents' own cost: tokens and dollars per task." | A | Kapoor (cost-accuracy Pareto); HAL; HELM (efficiency) | Experts report the cost-accuracy frontier, not cost alone. |
| BD-18 | "Seeded randomness, hashed inputs, pinned numeric libraries, byte-identical regeneration, and a grader that refuses on a hash mismatch." | A | ABC T.6, T.1; BB J.2 #2 (replication script), requirements file; Biderman | Hash refusal and byte-identical regeneration are ours only and stricter than any source. The expert minimum is a script that reproduces every reported number. |
| BD-19 | "Datasheet, licences, metadata and a canary" | A | [Gebru et al.](https://arxiv.org/abs/1803.09010); [Croissant RAI 1.0](https://docs.mlcommons.org/croissant/docs/croissant-rai-spec.html); NeurIPS-C; BB (licence) | Experts add a maintenance plan, feedback channel and contact (BB J.4; `rai:dataReleaseMaintenancePlan`). |

Not classified: "Before the freeze: `pre-freeze-audit`." It is a pointer, not a rule.

#### `benchmark-design/references/design-checklist.md` (only lines that add to the SKILL.md)

| ID | Rule (short quote) | V | Expert source(s) | What experts recommend instead, or note |
|---|---|---|---|---|
| DC-1 | "Tick each line with the file, test or number that shows it. A line that does not apply says why." | A | BB (criteria may be marked not applicable, with a reason); NeurIPS-R ("no" answers are not grounds for rejection on their own) | |
| DC-2 | "Each claim with its main threat to validity and the check that addresses it." | A | MwM rec 8; ABC R.5 | |
| DC-3 | "... if so, a tier where the rules must be discovered." | O | none | |
| DC-4 | "The closest existing benchmarks, and what this one adds." | A | BB J.1 #14; MwM rec 8; NeurIPS-R (originality, significance) | |
| DC-5 | "Every metric computed in one place (one function, one script)." | O | Adjacent: ABC O.h.1, MwM rec 2 (validate parsers) | |
| DC-6 | "No LLM in grading, unless the judge is itself validated against humans." | A | ABC O.c.1 (accuracy and self-consistency); AISI-QA (Krippendorff's alpha against experts; bias across models; experts re-grade about 50 answers per new model) | Experts add self-consistency, bias checks across model families, and re-validation when a stronger model is graded. |
| DC-7 | "No split leaks into the prompt, tools or logs the agent can read." | A | ABC T.5, T.4; HAL | Experts add cleaning state between tasks (T.4) and blocking web lookup of answers. |
| DC-8 | "Held-out secrecy: private split or seeds; canary string in every record." | P | BB J.2 #6 (canary or encryption); Jacovi | Jacovi calls plain-text public release fragile even with a canary: encrypt, license, and require training opt-out. A canary helps only crawlers that cooperate. The private seeds in BD-6 do most of the work here. |
| DC-9 | "A constant-guess baseline ... scores near zero." | A | ABC R.13 (a do-nothing agent passed 38% of τ-bench airline tasks); ABC O.b.3 | ABC runs the trivial agent through the full harness, which catches grader bugs such as empty answers counted as success. Computing it offline does not. |
| DC-10 | "Reference answers are spread across the answer space, checked on a few tasks before generating all." | O | Adjacent: MwM rec 3 (representative sampling) | |
| DC-11 | "A human or expert anchor (for example 3–5 practitioners on 8–12 tasks), or why not." | P (sizing contradicted) | ABC R.12; BB J.1 #10; Wei; AISI-QA ("power calculations to determine how many human baseliners") | A group this size is a qualitative anchor, not a baseline. Experts size the cohort by power and report recruitment, expertise, incentives, and time and tools matched to the model's. |
| DC-12 | "Baselines lose for no nameable fixable reason; a planner that loses to random search is a straw man." | A | Kapoor (simple baselines rival complex agents); METR (fix spurious failures before judging) | |
| DC-13 | "Normalised scores reported alongside raw ones." | P | BB J.1 #9 and score-interpretation criteria; ABC R.11 | Experts ask for floors, ceilings and guidance on interpretation; normalisation itself is not prescribed. |
| DC-14 | "Inputs the conclusions rest on are measured, not assumed; the measurement is in the plan as a gate." | O | Adjacent: B&D criterion 1; Biderman ("Evaluate Models in Realistic Settings") | |
| DC-15 | "Sensitivity ... with a control at zero shift that reproduces every original score." | O | Adjacent: Anthropic 2023 (BBQ control check) | |
| DC-16 | "Any analysis choice made after seeing data is disclosed, with the result under the alternative." | A | Nosek; W&A (follow the plan in the primary analysis, run the alternative as a sensitivity analysis) | Experts keep the preregistered analysis primary. |
| DC-17 | "Output limits equal across models, and hits on them counted." | P (same clause as BD-15) | Biderman (report generation hyperparameters); METR/AISI-QA per-model elicitation | Counting limit hits is ours only. |
| DC-18 | "Harness errors, timeouts and refusals counted apart from wrong answers; a cap on them, set in advance." | P (refusal clause contradicted) | Cap and counting: ABC T.3, AISI-QA, RR-PNASN, OSF-T ("Data exclusion"). Refusals: METR treats ethical refusals and "laziness" as spurious failures to fix at test time | Decide per construct whether a refusal counts as a failure. For capability claims, METR elicits past refusals before scoring. |
| DC-19 | "Prompt sensitivity: a few paraphrases, with rank agreement reported." | A | Sclar; BB J.1 #12; MwM rec 3; Biderman | Sclar also reports the spread of scores across plausible formats, not only rank agreement. |
| DC-20 | "The report script run on real pilot data before the main run." | P | ABC T.10 (inspect pilot outliers); AISI-L (preregisters the "overall form of results"); W&A (draft analysis code in advance) | Running the report script on pilot data is ours; drafting analysis code before the data is supported. |
| DC-21 | "the grader refuses on mismatch; mismatches are never 'fixed' by regenerating hashes" and "Frozen data changed only by appending bytes" | O | none (stricter than any source) | |
| DC-22 | "Numeric libraries pinned exactly; determinism rechecked after any change to inputs." | A | ABC T.1, T.6; BB (requirements file) | |

#### `pre-freeze-audit/SKILL.md` (every numbered item and red-flag row)

| ID | Rule (short quote) | V | Expert source(s) | What experts recommend instead, or note |
|---|---|---|---|---|
| PF-A1 | "Hypotheses with thresholds and a decision rule, written as code ... Name the primary mode and analysis" | A | Nosek; AISI-L ("clearly define in advance which evaluation results we would consider above the threshold"); Hofman A.7 (metrics with thresholds); W&A (analysis code drafted with the preregistration) | |
| PF-A2 | "The unit of inference ... Intervals resample that unit (tasks or task clusters, not repeated runs of the same task)." | A | Miller (cluster on the unit of randomisation); C&M | |
| PF-A3 | "Tests and corrections named in advance, with the family each test belongs to." | A | Nosek; [Dror et al.](https://arxiv.org/abs/1709.09500); [Holm 1979](https://www.jstor.org/stable/4615733); [BH 1995](https://www.jstor.org/stable/2346101); OSF-T ("Inference criteria") | Experts would also name the error rate controlled: FWER for confirmatory tests, FDR for screening. |
| PF-A4 | "Power: the smallest effect each test can detect ... A test that cannot fail is labelled a sanity check, not evidence." | A | Miller (MDE formula); Card et al.; MwM rec 6; [Lakens 2024](https://online.ucpress.edu/collabra/article/10/1/117094/200766/When-and-How-to-Deviate-From-a-Preregistration) (severity framework; abstract only) | Experts compare the MDE with a substantively justified smallest effect of interest (Lakens17), not only report it. |
| PF-A5 | "Exclusions, reruns and missing data as rules in code, with a cap on harness errors." | A | OSF-T ("Data exclusion", "Missing data"); RR-PNASN (exclusions for technical errors defined in advance); METR (if dropping or redoing runs changes the score, suspect gaming) | Experts also register a stopping rule (OSF-T), which this rule lacks. |
| PF-A6 | "What was seen before registering: pilots, earlier versions, tuned constants, and anything 'seen and not used'." | P | Nosek (certify what was observed, by whom, and what was shared); [OSF Prereg existing-data options](https://search.r-project.org/CRAN/packages/preregr/vignettes/form_OSFprereg_v1.html); Hofman B.3 | Experts record a graded status: not accessed; accessed but not analysed (summary statistics count as analysis); partly analysed. They also record who saw what and how access was limited. |
| PF-A7 | "Freeze: commit, tag, record the sha256 ..., and timestamp it outside git (for example on OSF), because a tag can be moved." | A | Nosek (post to an independent registry such as OSF) | The sha256 and tag are ours, and stricter than the source. |
| PF-A8 | "After the freeze, every change goes in a deviations table: date, change, reason, and whether any score informed it." | P | W&A; Nosek | W&A's table also records type, original wording, timing on five levels (from before data collection to "after results of preregistered approach were known") and reader impact. It adds a separate table of "unregistered steps", and counts deviations made before the freeze too. "Whether any score informed it" is a coarse form of the timing column. |
| PF-B1 | "A fresh reviewer audits the design and the preregistration itself against named checklists (ABC, BetterBench, 'Measuring what Matters', the venue's call) ... reads the code" | P | Agrees on an independent pre-data review: Registered Reports Stage 1 (Nosek); W&A (an independent statistician reads the preregistration); METR (another team tests the claims); ABC (its assessments read implementations) | The three named checklists audit benchmarks, not preregistrations. To audit the preregistration, experts use the OSF Prereg fields, W&A, and Hofman's two-phase ML template. ABC is agent-specific; BB's maintenance items do not apply before release. |
| PF-B2 | "Rank the holes by the chance a reviewer raises each times its severity, stated as judgement." | O | none | |
| PF-B3 | "Reconcile conflicting numbers in the notes before acting on them." | O | none | |
| PF-B4 | "Audit more than once when the design changes before the tag." | O | Adjacent: Nosek (staged or incremental preregistration) | |
| RF-1 | "The CI including 0 shows no effect" → "With low power it includes 0 most of the time. Test the effect you predict." | A | Lakens17 ("statistically impossible to support the hypothesis that a true effect size is exactly zero"); [Altman & Bland 1995](https://www.bmj.com/content/311/7003/485); [Greenland et al. 2016](https://link.springer.com/article/10.1007/s10654-016-0149-3) | If the prediction is no meaningful effect, run TOST against a pre-specified SESOI (stats-rules covers this). |
| RF-2 | "We'll pick the best arm after the run" → "Selected winners are often not the true best. Name the arms now." | A | Nosek (forking paths; postdiction passed off as prediction); Card et al. (underpowered comparisons "increase the chances of exaggerated findings") | |
| RF-3 | "The bootstrap over runs is fine" → "Runs of the same task are not independent. Resample tasks." | A | Miller (clustered SEs "can be over 3X larger"); C&M | With few tasks, a task-level bootstrap is also too narrow (Bowyer; C&M on few clusters). stats-rules covers this. |
| RF-4 | "The preregistration is written; ship it" → "An audit of one found 4 of its 8 tests mis-specified." | A | Registered Reports (Nosek); W&A (independent statistician) | The anecdote is ours. |

#### `pre-freeze-audit/references/stats-rules.md` (additions only)

| ID | Rule (short quote) | V | Expert source(s) | What experts recommend instead, or note |
|---|---|---|---|---|
| SR-1 | "Never predict a null as 'the interval includes 0' ... Test a specific contrast ... or an equivalence test with its power computed first." | A | Lakens17 (TOST; 90% CI inside the bounds) | Experts add that equivalence bounds come from a substantively justified SESOI fixed in advance, and are reported with the claim. |
| SR-2 | "No test true by construction ... acceptance conditioned on the data you grade on, proves nothing." | P | Hofman (test set used once); Nosek (p-values only for predictions); Lakens 2024 (severity; abstract only) | The idea that a test that cannot fail has no severity comes from Lakens and Mayo. The pooled-test example is ours. |
| SR-3 | "A task-level bootstrap on clustered tasks covered 0.850 at nominal 95%; a cluster-level interval covered 0.950." | A (principle); numbers O | Miller; C&M | The coverage figures are internal simulation evidence, not from a cited source. |
| SR-4 | "With few clusters, prefer a cluster-level t interval or an exact sign-flip test, and say below how many clusters a test is not run." | A | C&M (with few clusters, cluster-robust tests "over-reject and confidence intervals are too narrow"; use small-sample corrections or a cluster bootstrap with refinement); [MacKinnon, Nielsen & Webb 2022](https://arxiv.org/abs/2205.03285); Bowyer | The wild cluster bootstrap with Rademacher weights is a sign-flip scheme, so the two match closely. The t(G−1) detail is from knowledge of C&M and was not re-read this session. |
| SR-5 | "Floors and ceilings: if many cluster means sit at 0 or 1, switch to the exact test named in advance." | P | Nosek (preregistered decision trees, which agrees); Bowyer (small-n CLT intervals fail; use Bayesian, beta-binomial or exact intervals) | Expert alternative: use a method valid at small n and near the bounds from the start, not a switch triggered by the data. |
| SR-6 | "Compute the minimum detectable effect for each test at the planned sample, across plausible correlation within clusters." | A | Miller (MDE; clustering design effect); Card et al. | |
| SR-7 | "Equivalence tests need power computed first; widening the margin until it can pass makes 'equivalent' meaningless." | A | Lakens17 (bounds set in advance; claims "should also include the equivalence bounds") | Lakens accepts resource-based bounds only when they are fixed in advance and stated as such. |
| SR-8 | "Results added after the freeze get their own table and family." | P (family clause contradicted) | Nosek ("Preserving the diagnosticity of P values means reporting them only when testing predictions"); W&A (table of unregistered steps) | Label post-freeze analyses exploratory and give them no confirmatory-style p-values or corrections. A separate table agrees; a corrected "family" implies a confirmatory status they lack. |
| SR-9 | "Labelled post hoc wherever it appears. Worded as 'no longer detectable' or 'inconclusive', never as a reversal" | A | Nosek; Lakens17 | |

#### `pre-freeze-audit/references/checklists.md` (additions only)

| ID | Rule (short quote) | V | Expert source(s) | What experts recommend instead, or note |
|---|---|---|---|---|
| CL-1 | "The venue's own requirements ... hosting, licence, metadata (for example Croissant with responsible-AI fields), datasheet, code." | A | NeurIPS-C; [NeurIPS 2025 D&B call](https://neurips.cc/Conferences/2025/CallForDatasetsBenchmarks); [NeurIPS RAI blog](https://blog.neurips.cc/2026/05/04/responsible-ai-metadata-requirements-for-the-evaluations-and-datasets-track-neurips-2026/) | Since 2026 the track is "Evaluations & Datasets". RAI fields are mandatory, and missing ones "may constitute grounds for rejection". Data and code must be accessible at submission. |
| CL-2 | "Collect 20–30 public reviews of similar papers (OpenReview) and list the complaints that recur." | O | none. NeurIPS-R is the nearest primary statement of what reviewers check | |
| CL-3 | The CapacityBench list of recurring complaints | A | Each item maps to a source. Handicap: METR. Synthetic model: B&D criterion 1, Biderman. Losing baselines: Kapoor. Guessable or saturating tasks: ABC O.b.3, NeurIPS-R. Statistics: Miller. One provider: HELM. Contradictory prompts: Biderman, METR. Release: NeurIPS-C. Cost: Kapoor, HAL. Failure analysis: MwM rec 7. Human anchor: ABC R.12. Contamination: ABC R.3, MwM rec 5 | A project-specific example list. |
| CL-4 | Audit output table (Rank, Hole, Chance × severity, Fix, Cost, Before freeze?) | O | none | |
| CL-5 | "Read the code: compare what the plan says the code does with what it does." | A | ABC (implementation flaws found in its assessments; T.10); HAL (harness built to eliminate implementation bugs); Hofman (participants: a deviation from a registration can go unnoticed) | |

#### `pre-freeze-audit/templates/preregistration.md` (additions only)

| ID | Rule (short quote) | V | Expert source(s) | What experts recommend instead, or note |
|---|---|---|---|---|
| PT-1 | "Replaces: <earlier draft, if any>." | P | W&A (supplemental registration or coregistration for major changes); Nosek (staged preregistration) | Experts keep earlier registrations public and timestamped, and add to them rather than replace them. |
| PT-2 | §1 "Models or systems, with their generation settings. The exact run command." | A | Hofman B.1/B.2 (method, training details, seeds, compute); Biderman | |
| PT-3 | §2 "... number of clusters." | A | Miller (report the number of clusters) | |
| PT-4 | §3 verdicts "confirmed / significant against prediction / not confirmed / not testable" | P | Lakens17; Nosek | With a pre-specified SESOI, experts separate "equivalent" from "inconclusive"; "not confirmed" lumps the two together. |
| PT-5 | §5 "Each baseline and constant, where it was fitted, and anything seen and not used." | A | Hofman A.8 (baselines preregistered), B.2 | |
| PT-6 | §6 "Labelled as such; not used to decide the confirmatory verdicts." | A | Nosek; Hofman B.4 | |
| PT-7 | §8 "commands that produce every reported number" | A | BB J.2 #2 (replication script for all results); W&A (analysis code with the registration) | |
| PT-8 | §9 "Every pilot and earlier result, with times." | P | Nosek; OSF existing-data options | Same gap as PF-A6: add the graded access status and who saw what. |
| PT-9 | §10 "What reproduces exactly and what only in distribution; known threats." | A | ABC R.8; MwM rec 8 | |
| PT-10 | Deviations table "Date, Change, Reason, Did any score inform it?" | P | W&A | Add Type, Original wording, Timing (five levels) and Reader impact, plus an "Unregistered steps" table. |

#### Are ABC, BetterBench and "Measuring what Matters" described accurately?

| Skill text | Verdict | Evidence |
|---|---|---|
| checklists.md: "ABC — task validity, outcome validity and reporting for agent benchmarks." | Accurate | ABC's three parts are Task Validity, Outcome Validity and Benchmark Reporting ([ABC HTML](https://arxiv.org/html/2507.02825v5)). |
| checklists.md: "BetterBench — 46 criteria across a benchmark's design, implementation, documentation, maintenance and retirement." | Partly accurate | 46 criteria is right ([abstract](https://arxiv.org/abs/2411.12990)). Retirement is a named lifecycle stage but has no criteria, because active benchmarks cannot be scored on it ([BB HTML](https://arxiv.org/html/2411.12990v1)). BetterBench assesses released benchmarks, so its maintenance criteria cannot be met before release. |
| checklists.md: "'Measuring what Matters' — recommendations from a review of 445 LLM benchmarks on construct validity (in that review only 16.0% used any statistical test)." | Partly accurate | 445 benchmarks and the construct-validity focus are right; there are eight recommendations and 29 reviewers. The 16.0% figure is for benchmarks using "uncertainty estimates or statistical tests" ([MwM HTML](https://arxiv.org/html/2511.04703v1)), so "used any statistical test" narrows the category. Suggested wording: "only 16.0% reported uncertainty estimates or statistical tests". |
| pre-freeze-audit SKILL.md B1: the three checklists used to audit "the design and the preregistration itself" | Partly accurate in use | All three are benchmark-quality checklists and none covers preregistration. ABC is written for agentic benchmarks. |

### Inferences
- The skills cover the expert core well: construct statement, disjoint held-out splits, baselines including trivial ones, uncertainty on the right unit, power, preregistered tests, and labelling post-hoc work.
- The "ours only" rules cluster where the expert literature is thin: simulator-graded optimisation benchmarks (exact optima, bound proofs, sensitivity to simulator assumptions) and project-management mechanics (risk ranking, reconciling numbers). None of them is contradicted by a source.
- Disagreements cluster in two areas.
  - **Elicitation:** equalised settings versus best effort per model. HELM supports equalising; METR and AISI do not. The skill should make this a choice tied to the construct, not a fixed rule.
  - **Analyses added after the freeze:** experts would keep them exploratory and without corrected p-values.
- The deviation and data-seen records follow the right idea but use coarser fields than OSF and Willroth & Atherton. Small changes would bring them in line: three extra columns and a graded status.

### Gaps
- OSF field names were confirmed only through OSF-derived templates (a university adaptation and an arXiv mapping), not the live OSF form, which did not render.
- Lakens (2024) was read at abstract level only, so the severity point is not quoted from its body.
- The `cases.md` files in both skills were out of scope and were not read; any rules they hold are not classified.

---

## Part 2, Q6: Which expert practices are the skills missing?

### Takeaway
28 expert practices (M1–M28) are absent or only implied. The most important ones that cost little are:
- paired question-level comparisons of models (Miller);
- a stopping rule, a graded data-seen status and a full deviation table in the preregistration (OSF, Nosek, Willroth & Atherton);
- a red-team of the grader with exploit answers, plus running the oracle and trivial agent through the harness (ABC);
- a qualitative error analysis (MwM, METR, Biderman).

The heavier ones should stay optional for small projects: domain-expert involvement, a rigorous human baseline, a full LLM-judge validation, and best-effort elicitation per model.

### Cited Findings
Weight: **L** light (a sentence, a column or a few lines of code); **M** moderate (hours of work or extra runs); **H** heavy (people, money or many runs).

**Statistics and reporting**
- M1 (L). Compare models on paired, question-level differences. Report the mean difference, its SE and the correlation of per-question scores. This often gains power at no cost — [Miller](https://arxiv.org/abs/2411.00640)
- M2 (L). Report each mean with its SE beside it, plus the number of items and of clusters — [Miller](https://arxiv.org/html/2411.00640v1)
- M3 (L; costs API calls). Resample each item K times, choosing K from the within-item versus between-item variance. Never lower temperature to cut variance. AISI uses about 5 samples — [Miller](https://arxiv.org/html/2411.00640v1); [AISI-QA](https://www.aisi.gov.uk/blog/early-insights-from-developing-question-answer-evaluations-for-frontier-ai)
- M4 (L). Below a few hundred items, use small-sample intervals (Bayesian or beta-binomial, Wilson, Clopper-Pearson) instead of the CLT. stats-rules handles few clusters but not few items — [Bowyer et al.](https://arxiv.org/abs/2503.01747)
- M5 (L). Justify and register a smallest effect of interest (SESOI) on substantive grounds. Use a three-way verdict: effect, equivalent, inconclusive — [Lakens 2017](https://pmc.ncbi.nlm.nih.gov/articles/PMC5502906/)
- M6 (L). Name the error rate a correction controls: FWER (Holm) for confirmatory hypotheses, FDR (BH) for screening many comparisons — [Holm 1979](https://www.jstor.org/stable/4615733); [BH 1995](https://www.jstor.org/stable/2346101); [Dror et al.](https://arxiv.org/abs/1709.09500)
- M7 (L). Check the benchmark's signal-to-noise: do model differences exceed run-to-run noise on the pilot? This goes beyond headroom — [Heineman et al.](https://arxiv.org/abs/2508.13144)

**Preregistration bookkeeping**
- M8 (L). A stopping rule and a sample-size rationale: no adding seeds, epochs or tasks after seeing results — OSF-based templates ([adaptation](https://www.psy.uni-hamburg.de/arbeitsbereiche/paedagogische-psychologie-und-persoenlichkeitsentwicklung/-downloads/osf-pre-vorlage.pdf)); [Nosek et al.](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500/)
- M9 (L). A graded data-seen status (none / exists but not accessed / accessed but not analysed / partly analysed), stating who saw what and how access was limited — [OSF Prereg form v1](https://search.r-project.org/CRAN/packages/preregr/vignettes/form_OSFprereg_v1.html); [Nosek et al.](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500/)
- M10 (L). A full deviation table (type, original wording, five-level timing, reader impact), a separate table of unregistered steps, and deviations made before the freeze included — [Willroth & Atherton 2024](https://journals.sagepub.com/doi/10.1177/25152459231213802)
- M11 (L). Report every preregistered analysis whatever its outcome — [Nosek et al.](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500/)
- M12 (L–M). Register in two phases for ML: the problem, splits, metrics and baselines before any modelling or piloting on scored items; the final agent or model configuration before touching the test set. A small project can keep both phases in one file with two timestamps — [Hofman et al.](https://arxiv.org/abs/2311.18807)
- M13 (L). A preregistration-specific audit checklist (OSF fields, Willroth & Atherton, Hofman) alongside the benchmark checklists in PF-B1 — sources above

**Grader and harness validity**
- M14 (L). Red-team the grader with exploit answers: empty output, listing every answer, guessing, out-of-scope state changes. All should fail — [ABC O.b.2, O.b.3, O.g.2](https://arxiv.org/html/2507.02825v5)
- M15 (L). Run the oracle solver and a do-nothing agent through the full harness, not only offline — [ABC T.9, R.13](https://arxiv.org/html/2507.02825v5)
- M16 (L). Clean environment state between tasks, and detect API interruptions and stop the run — [ABC T.3, T.4](https://arxiv.org/html/2507.02825v5)
- M17 (M; only if a judge is used). Validate the LLM judge for self-consistency and agreement with experts (Krippendorff's alpha), check bias across model families, and re-check when a stronger model is graded — [ABC O.c.1](https://arxiv.org/html/2507.02825v5); [AISI-QA](https://www.aisi.gov.uk/blog/early-insights-from-developing-question-answer-evaluations-for-frontier-ai)
- M18 (L for computed optima, M for labelled data). Estimate the ground-truth error rate and its effect on scores. For a proven optimum, state zero noise by construction and cite the proof — [ABC R.8/R.9](https://arxiv.org/html/2507.02825v5); [Northcutt et al.](https://arxiv.org/abs/2103.14749)

**Elicitation and analysis**
- M19 (L to state, H to do). State the elicitation stance per construct: equalised settings (HELM) or best effort per model (METR, AISI). Report how much prompt engineering was done and on which models and sets — [HELM](https://arxiv.org/abs/2211.09110); [METR](https://metr.org/blog/2024-03-15-guidelines-for-capability-elicitation/); [Biderman et al.](https://arxiv.org/abs/2405.14782)
- M20 (M). Run a qualitative error analysis. Classify failures as caused by the construct or by a confound (MwM), and as spurious or real (METR). HAL used log inspection to find agents looking up the benchmark. A sample of transcripts is enough — [MwM rec 7](https://arxiv.org/abs/2511.04703); [METR](https://metr.org/blog/2024-03-15-guidelines-for-capability-elicitation/); [HAL](https://arxiv.org/abs/2510.11977)
- M21 (L). Gaming check on reruns: removing or redoing runs must not raise the score — [METR](https://metr.org/blog/2024-03-15-guidelines-for-capability-elicitation/)
- M22 (L). Report the cost-accuracy frontier, not cost alone, and the total cost of the evaluation — [Kapoor et al.](https://arxiv.org/abs/2407.01502); [HAL](https://arxiv.org/abs/2510.11977)
- M23 (L). Match the holdout type to the generality claimed: held-out instances, tasks or task families — [Kapoor et al.](https://arxiv.org/abs/2407.01502)

**Data, release and maintenance**
- M24 (L for encryption and licence, M for testing). Contamination: encrypt any public test files, license them against redistribution, and avoid APIs without a training opt-out. Test for contamination or include a "training_on_test_set" check — [Jacovi et al.](https://arxiv.org/abs/2305.10160); [BetterBench J.2 #7](https://arxiv.org/html/2411.12990v1); [MwM rec 5](https://arxiv.org/abs/2511.04703)
- M25 (L). Give interpretation guidance that covers how known flaws affect scores. State the evaluation subject (model or agent framework). Add a plan for saturation and updates: maintenance, feedback channel, contact, retirement statement — [ABC R.4, R.6, R.11](https://arxiv.org/html/2507.02825v5); [BetterBench J.4](https://arxiv.org/html/2411.12990v1); [Croissant RAI](https://docs.mlcommons.org/croissant/docs/croissant-rai-spec.html)
- M26 (L–M). Release prompts, completions and agent logs, without leaking held-out seeds — [HELM](https://arxiv.org/abs/2211.09110); [HAL](https://arxiv.org/abs/2510.11977); [Biderman et al.](https://arxiv.org/abs/2405.14782)

**People**
- M27 (H). Involve domain experts. BetterBench notes that requiring this can disadvantage teams with fewer resources — [BetterBench J.1 #5](https://arxiv.org/html/2411.12990v1)
- M28 (M–H). Run and report human baselines rigorously: recruitment, expertise, incentives (red-teamed), time and tools matched to the model, n set by a power calculation. A small project can instead report a labelled qualitative anchor — [Wei et al.](https://arxiv.org/abs/2506.13776); [AISI-QA](https://www.aisi.gov.uk/blog/early-insights-from-developing-question-answer-evaluations-for-frontier-ai)

### Inferences
- M1, M2, M4, M5, M8–M11, M14–M16 and M21–M23 add one column, sentence or short function each. They would not make small projects noticeably heavier, and several (paired tests, M1; small-n intervals, M4) make small projects more reliable.
- M17, M20, M24 (testing), M26 and M28 add real work. Make each conditional: when a judge is used, when humans are compared, when data are public.
- M27 is the only clearly heavy item. Experts themselves (BetterBench) flag its equity cost, so it should stay a "where feasible" item.

### Gaps
- No expert source sets a minimum transcript sample for error analysis, or a minimum human-baseline n, for small agentic benchmarks. Sizes would have to come from power calculations per project.
- I did not check whether `project-playbook` or `pre-release-check` (which both skills point to) already cover some of these items, such as release logs or the maintenance plan. They were out of scope.
