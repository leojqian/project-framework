# Verification and release: expert practice, and the pre-release-check skill measured against it

Scope: Part 1 is an independent summary of what recognised experts recommend for checking claims before publication and for releasing reproducible research software. It was written from web research **before** any file under `project-framework/skills/` was opened. Part 2 (below Part 1) classifies every rule in the `pre-release-check` skill against Part 1 and lists missing expert practices.

Currency note: researched 2026-12-25. Dates are given for every source; several canonical sources are old (Berners-Lee 1998, Degani & Wiener 1991/1993, Haynes 2009, Sandve 2013, Klein 2014) and are flagged as such. Fetch failures: ACM's current badging page (HTTP 403), the PNAS full text of Nosek et al. (403), GIJN's fact-checking guide (403), and a NASA checklist-design PDF (timeout). Where a claim rests on a search-result snippet rather than a fetched page, it says so.

---

# PART 1: Expert-recommended practice (written before reading the skill)

## Q1. How do professional fact-checkers verify numbers and quotes?

### Takeaway
Magazine-style checking treats *every* factual unit as checkable (names, numbers, quotes, captions, technical explanations), marks each one in the text, checks it against a primary source, and ticks it off. It is done by a person other than the writer. Quotes are checked against the recording, not by reading them back to the source for approval.

### Cited Findings
- Borel's rule for what to check: "Everything." Her list includes names, dates, ages, quotes, numbers, measurements (including unit conversions), titles, photo captions and technical explanations. She also says to re-check what you think you know, "Even the thing you just checked last week." — [Borel, "Fact-checking 101", Association of Health Care Journalists, Nov 2016](https://healthjournalism.org/blog/2016/11/fact-checking-101-step-by-step-tips-to-check-for-errors-annotating-your-stories/)
- Method: annotate a copy of the text, highlight or underline every fact, attach a source note or link to each, remove the mark once the fact is confirmed, and carry corrections into every version of the story. — [Borel 2016](https://healthjournalism.org/blog/2016/11/fact-checking-101-step-by-step-tips-to-check-for-errors-annotating-your-stories/)
- Sources: prefer primary sources (interviews, peer-reviewed research, official transcripts, agency reports). Wikipedia, search results, other outlets' articles, blogs and memory are *not* primary. If primary sources can't be found in time, confirm with "multiple reliable secondary sources." — [Borel 2016](https://healthjournalism.org/blog/2016/11/fact-checking-101-step-by-step-tips-to-check-for-errors-annotating-your-stories/)
- Quotes: check the recording against the transcript. Don't show the quote to the source; at most read or paraphrase it to confirm facts. Dropping fillers is acceptable, but "Complete rearrangement of wording is not okay." — [Borel 2016](https://healthjournalism.org/blog/2016/11/fact-checking-101-step-by-step-tips-to-check-for-errors-annotating-your-stories/)
- Independence: the fact-checker is a person separate from the writer, editor and producer. — [Borel 2016](https://healthjournalism.org/blog/2016/11/fact-checking-101-step-by-step-tips-to-check-for-errors-annotating-your-stories/)
- *The Chicago Guide to Fact-Checking* (Borel; 1st ed. 2016, 2nd ed. 2023) has separate sections in Chapter 4 on "Numbers and Measurements", "Quotes" and "Historical Quotes and Stories". According to search-result descriptions, the 2nd edition adds checking of audio and video sources, polling data and sensitive subjects. I could not read the chapter text. — [University of Chicago Press](https://press.uchicago.edu/ucp/books/book/chicago/C/bo194938501.html); [MIT Press Bookstore listing, 2nd ed.](https://mitpressbookstore.mit.edu/book/9780226817897)
- The research-computing equivalent of a source note per fact: "Connect Textual Statements to Underlying Results" (Sandve rule 9), meaning each claim in the text links to the specific result that supports it, from the moment it is written. — [Sandve et al., PLOS Comput Biol, 2013](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1003285)

### Inferences
- For a research write-up, the checker's unit of work is one claim or one number, each traced to a primary artefact (a results file, a log, a commit), not to the author's memory or a summary doc. This maps onto Sandve rule 9.
- The checker's independence is a structural feature of professional checking, not an optional extra.

### Gaps
- I could not read the Chicago Guide's actual procedure for numbers (for example, whether it says to recompute derived figures). Borel's blog post lists numbers as checkable but gives no separate statistics procedure. Any claim that the Guide says "recompute every derived number" would be unsourced.

## Q2. What does research on spin and overclaiming find (biomedicine and ML)?

### Takeaway
Spin is common, reviewers mostly miss it, and it measurably changes how readers interpret results. The ML-specific critiques name four patterns: speculation presented as explanation, unidentified sources of gains, mathiness, and misuse of language (suggestive definitions, overloaded terms, suitcase words, loose "human-level" claims). The remedies the literature offers are structural (registered plans, reporting guidelines that cover conclusions, dispassionate interpreters, ablations), not just "be careful".

### Cited Findings
- Definition: spin is "a specific reporting that fails to faithfully reflect the nature and range of findings and that could affect the impression that the results produce in readers." Categories: misreporting methods (for example, "beautification"), misreporting results (selective reporting, ignoring contradictory results, misleading figures), misinterpretation (for example, P values read as effect sizes, causal claims from within-group comparisons), and other spin (rhetoric, selective citation). — [Boutron & Ravaud, PNAS 2018](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856510/)
- Prevalence: spin appears in the abstract conclusions of "more than half" of RCT reports with non-significant primary outcomes, in more than 80% of observational intervention studies, and in about one-third of diagnostic-accuracy articles in high-impact journals. Peer reviewers failed to flag spin in abstract conclusions in 76% of reports, and only about two-thirds of the spin they did flag was removed. — [Boutron & Ravaud 2018](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856510/)
- Effect on readers: in an RCT with 300 researchers, abstracts with spin made readers rate the treatment as more beneficial (mean difference 0.71, 95% CI 0.07–1.35). Spin in abstracts propagates into press releases and news. — [Boutron & Ravaud 2018](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856510/)
- Remedies proposed: registration of protocol and analysis plan, with access to raw data; reporting guidelines extended to cover *interpretation and conclusions*; interpretation by "dispassionate" researchers or collaborative panels; training and tools for editors and reviewers; changed reward systems. (They don't recommend a checklist as such.) — [Boutron & Ravaud 2018](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856510/)
- ML papers: Lipton & Steinhardt (arXiv July 2018; ICML 2018 Debates workshop) name four trends: (1) "Failure to distinguish between explanation and speculation"; (2) "Failure to identify the sources of empirical gains", for example gains that come from hyper-parameter tuning; (3) "Mathiness"; (4) "Misuse of language": suggestive definitions (anthropomorphic names such as "reading comprehension", "curiosity"), overloaded technical terms (for example "deconvolution", "generative model", "covariate shift") and "suitcase words" (for example "interpretability", "generalization"). — [Lipton & Steinhardt 2018](https://arxiv.org/abs/1807.03341)
- Lipton & Steinhardt on loose capability claims: "Describing empirical results with loose claims of 'human-level' performance can also portray a false sense of current capabilities". Their example is "dermatologist-level" classification on i.i.d. test data. — [Lipton & Steinhardt 2018, §3.4.1](https://arxiv.org/abs/1807.03341)
- Positive pattern they cite: the dropout paper quarantines speculation in a designated "Motivation" section, which "avoids confusing readers while allowing authors to express informal ideas". — [Lipton & Steinhardt 2018, §3.1](https://arxiv.org/abs/1807.03341)
- Their suggestions for authors: ask "what worked?" and "why?", not just "how well?"; use error analysis, ablation studies and robustness checks; ask "Would I rely on this explanation for making predictions or for getting a system to work?"; be clear about which problems are open and which are solved. For reviewers: "Might I have accepted this paper if the authors had done a worse job?" — [Lipton & Steinhardt 2018, §5](https://arxiv.org/abs/1807.03341)
- Spin in ML studies specifically: a systematic review of 152 supervised-ML prediction-model studies (2018–2019) found that 20 of the 21 abstracts recommending clinical use (95.2%) had no external validation, and 53 of 71 abstracts (74.6%) reported discrimination without precision estimates. The authors concluded that spin is also present in ML prediction-model studies. Follow-up: the SPIN-PM consensus framework (J Clin Epidemiol 2024). — [Andaur Navarro et al., J Clin Epidemiol 2023](https://ora.ox.ac.uk/objects/uuid:4c8de938-69ae-43da-a347-ebfe4c8b62f0) (figures from the search-result abstract)
- NeurIPS (2026 checklist), item 1 "Claims": claims in the abstract and introduction must match the results; aspirational goals are allowed "as long as it is clear that these goals are not attained by the paper." Item 2 "Limitations": "Reviewers will be specifically instructed to not penalize honesty concerning limitations." — [NeurIPS Paper Checklist](https://neurips.cc/public/guides/PaperChecklist)
- NeurIPS item 7: "The factors of variability that the error bars are capturing should be clearly stated"; say whether a bar is a standard deviation or a standard error; "It is OK to report 1-sigma error bars, but one should state it." — [NeurIPS Paper Checklist](https://neurips.cc/public/guides/PaperChecklist)

### Inferences
- Spin concentrates in abstracts and conclusions, and reviewers miss about three-quarters of it. A pre-release check should therefore aim at the abstract or headline, the conclusions and the README summary, not just the body.
- The ML literature adds language-level patterns (anthropomorphic terms, suitcase words, "human-level", unablated multi-change gains) that a biomedical spin taxonomy doesn't cover. A good overclaim list needs both.

### Gaps
- I found no study that measures whether an author-applied *pattern list* (as opposed to independent review or registration) reduces spin. Boutron & Ravaud recommend training and tools for detection, but cite no evaluated author-side checklist.

## Q3. Do experts recommend an independent second reader, and labelling exploratory versus confirmatory results?

### Takeaway
Yes on both. Independence is built into professional fact-checking, and the spin literature recommends "dispassionate" interpreters. Labelling exploratory versus confirmatory work is central to the preregistration literature, and an ICML 2024 position paper argues that most empirical ML is exploratory but is presented as confirmatory.

### Cited Findings
- Fact-checkers are independent of the writer, editor and producer. — [Borel 2016](https://healthjournalism.org/blog/2016/11/fact-checking-101-step-by-step-tips-to-check-for-errors-annotating-your-stories/)
- Boutron & Ravaud recommend that results be interpreted by "dispassionate" researchers or through "collective intelligence" (collaborative panels). They note that peer reviewers missed spin 76% of the time. — [Boutron & Ravaud 2018](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856510/)
- Nosek et al. argue that treating postdictions as tested predictions undermines credibility, that hindsight bias makes the mistake hard to avoid, and that preregistration (fixing questions and analysis plans before seeing outcomes) is the remedy. In their reply to Ledgerwood, they say preregistration without predictions is fine for exploration, but every preregistered prediction needs an analysis plan. — [Nosek et al., PNAS 2018](https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500); [reply](https://pmc.ncbi.nlm.nih.gov/articles/PMC6233068) (full text not fetched; from search summaries)
- Herrmann et al. (ICML 2024): most empirical ML research is "fashioned as confirmatory research while it should rather be considered exploratory", and this "largely invalidates post hoc statistical tests". Recommendations: frame method development as exploratory; use "prespecified, strictly adhered-to designs" for neutral comparisons; report negative results and "everything that you think might make it invalid"; don't assume benchmark results generalise. — [Herrmann et al., PMLR 235, 2024](https://proceedings.mlr.press/v235/herrmann24b.html); [arXiv HTML](https://arxiv.org/html/2405.02200v2)
- Biderman et al. recommend exploratory and qualitative analysis *as well as* statistical testing, and treat them as distinct activities. — [Biderman et al., "Lessons from the Trenches", arXiv 2405.14782, v1 May 2024, v3 May 2026](https://arxiv.org/html/2405.14782)

### Inferences
- An author's self-check is not a substitute for a second reader. The evidence (reviewers miss 76% of spin even when they look) suggests even an independent reader needs a target list, and that self-review alone is weaker still.
- In practice, "label exploratory versus confirmatory" means saying, for each headline result, whether its hypothesis and analysis were fixed before the data were seen, and disclosing any post-hoc analyses as post hoc.

### Gaps
- I found no primary source that quantifies how much a *same-team* second reader improves on self-review, compared with a fully external reader.

## Q4. What makes a checklist work?

### Takeaway
Good checklists are short, used at a defined pause point, limited to "killer" items that skilled people still miss, worded simply in the profession's language, typed as either READ-DO or DO-CONFIRM, and tested and revised in real use. Evidence that checklists improve outcomes is mixed: the WHO surgical checklist showed large effects in a pilot study but not after a province-wide mandate, which points to implementation and team culture, not the list itself.

### Cited Findings
- Gawande (*The Checklist Manifesto*, 2009, reporting Boeing's Daniel Boorman): "Good checklists, on the other hand, are precise. They are efficient, to the point, and easy to use"; "They do not try to spell out everything"; "they provide reminders of only the most critical and important steps". — [Gawande 2009, via Kindle highlights (secondary copy of the primary text)](https://notes.elie.net/zdata/kindle/Gawande-The+Checklist+Manifesto)
- Length and timing: "The checklist cannot be lengthy. A rule of thumb some use is to keep it to between five and nine items, which is the limit of working memory"; "after about sixty to ninety seconds at a given pause point, the checklist often becomes a distraction". The 5–9 figure is attributed to "some", not set as a hard rule. — [Gawande 2009 highlights](https://notes.elie.net/zdata/kindle/Gawande-The+Checklist+Manifesto)
- Pause point and type: "You must define a clear pause point at which the checklist is supposed to be used." DO-CONFIRM: people work from memory, then stop and confirm. READ-DO: people do the tasks as they read them off. — [Gawande 2009 highlights](https://notes.elie.net/zdata/kindle/Gawande-The+Checklist+Manifesto)
- Wording and layout: "The wording should be simple and exact … and use the familiar language of the profession." "Ideally, it should fit on one page." — [Gawande 2009 highlights](https://notes.elie.net/zdata/kindle/Gawande-The+Checklist+Manifesto)
- Testing: a checklist "has to be tested in the real world, which is inevitably more complicated than expected"; "First drafts always fall apart". — [Gawande 2009 highlights](https://notes.elie.net/zdata/kindle/Gawande-The+Checklist+Manifesto)
- Communication: checklists "supply another set of checks to ensure people talk and coordinate and accept responsibility". — [Gawande 2009 highlights](https://notes.elie.net/zdata/kindle/Gawande-The+Checklist+Manifesto)
- WHO implementation manual (2009): "This checklist is not intended to be comprehensive. Additions and modifications to fit local practice are encouraged." — [WHO Surgical Safety Checklist Implementation Manual, 2009 (copy hosted by Leapfrog)](https://www.leapfroggroup.org/sites/default/files/Files/WHO_SafeSurgeryChecklistImplementationManual.pdf); [WHO tools page](https://www.who.int/teams/integrated-health-services/patient-safety/research/safe-surgery/tool-and-resources) (wording from search snippet)
- Modifications are often "made by leaders in isolation", according to a 2023 qualitative study of international practice. — [JAMA Netw Open 2023, PMC10248735](https://pmc.ncbi.nlm.nih.gov/articles/PMC10248735) (from search snippet)
- Evidence is mixed. Haynes et al. (NEJM 2009, 19-item checklist, 8 hospitals) reported mortality falling from about 1.5% to 0.8%. Urbach et al. (NEJM 2014, 101 Ontario hospitals after a mandate) found adjusted mortality of 0.71% before and 0.65% after (OR 0.91), "not associated with significant reductions". — [Urbach et al. 2014, PubMed](https://pubmed.ncbi.nlm.nih.gov/24620866/) (both figures as summarised there)
- Aviation: Degani & Wiener's field study found that "improper use, or nonuse, of the normal checklist" is a frequent accident factor, and that production pressure, airline culture and crew resource management shape how checklists are used. The study ends with design guidelines (Degani & Wiener, *Human Factors* 1993; NASA CR-177549, 1991). Old sources; I did not read the guideline list itself. — [NTRS 1993 abstract](https://ntrs.nasa.gov/citations/19930068509); [NTRS 1991 report](https://ntrs.nasa.gov/citations/19910017830)

### Inferences
- A pre-release checklist that tries to be comprehensive, with dozens of items and no designated "killer items", works against the core design advice. Long reference material is fine, but the checklist actually run at the pause point should be short.
- The Ontario null result suggests that mandating a checklist without buy-in or real use yields ticked boxes, not safety. A checklist should be paired with evidence that each item was actually done (for example, a command and its output), not a self-attested tick.

### Gaps
- I did not obtain Degani & Wiener's guideline list or the NASA emergency-checklist design report (timeout), so aviation-specific formatting rules (ordering, typography) are not cited here.
- Search-result excerpts say Boorman "didn't think one had to be religious" about the 5–9 figure and tied length to available time ("In some situations you have only twenty seconds"). This wasn't in the highlights I fetched, so it is unverified.
- The Gawande quotes come from a third-party copy of Kindle highlights, not the book itself. The wording matches widely quoted passages, but page-level verification against the book wasn't possible.

## Q5. What do experts recommend for reproducible research software and artifacts?

### Takeaway
There is broad consensus on: version control; pinned or archived exact dependency versions (lock files, version-tagged container bases); scripted rather than manual steps; recorded seeds; a short "getting started" path plus a full path mapping each paper claim to a command; testing the instructions on a fresh machine or container; archiving a specific version with a DOI; and reporting what variability error bars capture. Bit-for-bit reproducibility across platforms is explicitly *not* guaranteed for floating-point and GPU code, or for LLM inference. Experts recommend documenting tolerances, reporting variance over several runs, and releasing model outputs.

### Cited Findings
**Badges and definitions (ACM; systems artifact evaluation)**
- ACM swapped the meanings of "Results Reproduced" and "Results Replicated" to match NISO. Badges issued from 15 May 2020 are v1.1. Reproduced means a different team with the same setup (the authors' artifacts); Replicated means a different team with a different setup. — [ACM, "New Changes to Badging Terminology"](https://www.acm.org/publications/badging-terms) (the current policy page returned 403)
- ACM "Artifacts Available": artifacts "placed on a publicly accessible archival repository", with a DOI or link and a unique identifier. SOSP 2023 adds a specific version (for example, a commit), a README that references the paper, and a licence, and says "Promises of future availability" don't count. — [SOSP 2023 badges (cites ACM policy v1.1)](https://sysartifacts.github.io/sosp2023/badges); [ACM v1.0 page](https://www.acm.org/publications/policies/artifact-review-badging/)
- "Functional": "documented, consistent, complete, exercisable"; a README listing supported environments; a "minimal working example"; usable on machines other than the authors', with no hard-coded IP addresses. "Reproduced": a README with the exact environment, the exact commands for each claim and the approximate resources per claim; minimal manual work; dependencies fetched from well-known sources, with any changes isolated (patch or fork). — [SOSP 2023 badges](https://sysartifacts.github.io/sosp2023/badges)
- EuroSys 2025 packaging guide: test your documented steps on a fresh base-OS container or VM; prefer Docker or VM images; automate all experiments; state time and hardware needs; list the paper's major claims that the artifact reproduces (linking claims to experiments is "a necessary step") and flag gaps between artifact and paper; archive a version on Zenodo for a DOI. — [EuroSys 2025 packaging](https://sysartifacts.github.io/eurosys2025/packaging)
- A "Getting Started" path should take a reviewer about 30 minutes, and authors should test "on a fresh machine (or VM), following exactly the instructions you have given". — [OSDI '26 call for artifacts](https://www.usenix.org/conference/osdi26/call-for-artifacts); [Programming journal artifact submission](https://programming-journal.org/artifact-evaluation/submission.html) (both from search snippets)

**ML checklists**
- NeurIPS 2026, item 5: instructions "should contain the exact command and environment needed to run to reproduce the results." Code isn't mandatory unless central to the contribution. Item 8: report the compute for each run, and disclose whether the whole project needed more (failed runs). Item 12: name the licence of each existing asset. Answering "No" with a justification is acceptable. — [NeurIPS Paper Checklist](https://neurips.cc/public/guides/PaperChecklist)

**General rules (PLOS Computational Biology "Ten simple rules")**
- Sandve et al. 2013: track how every result was produced; no manual data manipulation; archive exact versions of external programs; version-control scripts; keep intermediate results; record random seeds; keep the raw data behind plots; layered output; connect textual statements to results; provide public access to scripts, runs and results. — [Sandve et al. 2013](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1003285) (old source; widely cited)
- Taschuk & Wilson 2017: version your releases (expose `--version`, keep old releases available); declare dependencies machine-readably and "test installation on a clean system or container"; no root needed; no hard-coded paths; "Include a small test set that can be run to ensure the software is actually working" (one pass/fail line per test plus a summary); "Produce identical results when given identical inputs" (log parameters and versions, allow a fixed seed, document any unavoidable tolerance). — [Taschuk & Wilson 2017](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1005412)
- Nüst et al. 2020 (Dockerfiles): always use version-specific base image tags (an untagged image means "latest"); "version pinning" of software and packages; rebuild regularly without cache to catch breakage; use CI to test building and running the image in an independent environment. — [Nüst et al. 2020](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1008316)
- The Turing Way: the computational environment includes the OS, the language, packages, versions and configuration. Its example is `1/5` giving `0.2` in Python 3 and `0` in Python 2. It argues analyses should be portable ("mobility of compute"). — [The Turing Way, Reproducible Environments](https://book.the-turing-way.org/reproducible-research/renv)

**Builds and lock files**
- Reproducible-builds.org: "A build is reproducible if given the same source code, build environment and build instructions, any party can recreate bit-by-bit identical copies of all specified artifacts", verified by comparing cryptographic hashes. Keep the build environment small. — [reproducible-builds.org definition](https://reproducible-builds.org/docs/definition/)
- Embedded timestamps are a classic source of non-reproducibility. `SOURCE_DATE_EPOCH` pins one timestamp for the whole build. — [reproducible-builds.org SOURCE_DATE_EPOCH](https://reproducible-builds.org/docs/source-date-epoch/)
- Python lock files (PEP 751, Final, 31 March 2025): "a new file format for specifying dependencies to enable reproducible installation in a Python environment". Each archive entry must carry a hash. — [PEP 751](https://peps.python.org/pep-0751/)

**Floating point and non-determinism**
- PyTorch: "Completely reproducible results are not guaranteed across PyTorch releases, individual commits, or different platforms." "Furthermore, results may not be reproducible between CPU and GPU executions, even when using identical seeds." Tools include `torch.manual_seed`, `torch.use_deterministic_algorithms` and `cudnn.benchmark=False`. — [PyTorch reproducibility notes (2.16)](https://docs.pytorch.org/docs/2.16/notes/randomness.html)
- LLM inference at temperature 0 is non-deterministic in practice mainly because kernels lack *batch invariance*: "The culprit is floating-point non-associativity", and "the load (and thus batch-size) nondeterministically varies". 1,000 completions of Qwen3-235B at temperature 0 gave 80 distinct outputs; batch-invariant kernels made all 1,000 identical. — [He / Thinking Machines, 10 Sept 2025](https://thinkingmachines.ai/blog/defeating-nondeterminism-in-llm-inference/)
- Reporting LLM evaluation: "Large language models are heavily stochastic objects", and this is "very rarely acknowledged". Recommendations: "Always share your exact prompts"; "Avoid copying results from other implementations"; "Always provide model outputs"; report generation hyperparameters and answer-extraction heuristics; "Perform Statistical Analyses, and Report on Sources of Variance and Error". Distinguish rerun variance (output stochasticity) from bootstrap variance over questions. — [Biderman et al., arXiv 2405.14782](https://arxiv.org/html/2405.14782)

### Inferences
- "Reproducible" has graded meanings: bit-identical (reproducible builds), same numbers within a stated tolerance (Taschuk & Wilson), and same conclusions from rerun stochastic outputs (Biderman). A release should say which level it promises for each output, especially for LLM-dependent results, where bit-identity is generally unattainable on shared serving infrastructure.
- The strongest consensus items, appearing in three or more independent sources, are: pin or archive exact versions; script everything; test on a fresh machine or container; give the exact command per claim; archive a version with a DOI.

### Gaps
- I found no authoritative source recommending testing on a *different operating system* specifically, as opposed to a fresh machine or container. The artifact guides ask for a list of supported environments and usability on other machines. Cross-OS CI matrices are common practice, but I have no primary expert recommendation to cite.
- I could not fetch the Turing Way subpages on package management and containers, so its specific lock-file advice is not cited.

## Q6. What does release hygiene require: secrets, history, licences, links, names and URLs?

### Takeaway
Before making a repository public: scan the *whole git history*, not just the working tree, with more than one tool if possible. If a secret is found, revoke or rotate it first; rewrite history only for data that can't be revoked, and remember that forks, clones and caches keep copies. Add an explicit licence, since without one others may not legally reuse the code. Archive a version with a DOI, and keep URLs stable, because web references in papers rot at high rates.

### Cited Findings
**Secrets**
- GitHub secret scanning "scans your entire Git history on all branches", plus issues, PR text, discussions and wikis. It runs automatically and free for public repositories. Default detection covers partner and provider patterns; generic secrets (private keys, connection strings, passwords) need extra configuration. — [GitHub Docs, About secret scanning](https://docs.github.com/en/code-security/secret-scanning/introduction/about-secret-scanning)
- Push protection for users is on by default and "Stops you from pushing secrets to public repositories on GitHub". Push protection at repository level is "Disabled by default". Bypass is possible with a stated reason. — [GitHub Docs, About push protection](https://docs.github.com/en/code-security/secret-scanning/introduction/about-push-protection)
- gitleaks: `gitleaks git` scans history via `git log -p` (`--log-opts="--all ..."` for all refs); `gitleaks dir` scans files; it supports a pre-commit hook, `--redact`, baselines and `.gitleaksignore`; exit code 1 when leaks are found. The maintainer says it is feature complete (security patches only). — [gitleaks README](https://github.com/gitleaks/gitleaks)
- OWASP: enable detection "at the developer level to avoid checking secrets into code before commit/PR"; "Consider having more than one detection utility and correlating/de-duping results"; on exposure, "Keys that were exposed should undergo immediate revocation", then rotate, delete from the exposed systems and logs, and record what happened. History rewriting "will break any other links to a given commit". — [OWASP Secrets Management Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_Cheat_Sheet.html)

**Scrubbing history**
- GitHub: for credentials, "first revoke or rotate the secret"; "we only recommend rewriting repository history for data that can't be revoked or rotated" (for example, personal data). Use `git-filter-repo` ≥ 2.47 with `--sensitive-data-removal`. Side effects: changed hashes, lost signatures, PR diffs that can no longer be viewed, recontamination from old clones, and copies that survive in forks and caches ("the commits with sensitive data may still be accessible elsewhere"). Contact GitHub Support to purge cached references. Prevent recurrence with `.gitignore`, pre-commit hooks (gitleaks, git-secrets), staging files explicitly and reviewing `git diff --cached`. — [GitHub Docs, Removing sensitive data](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository)

**Licences**
- Without a licence, "nobody else can copy, distribute, or modify your work without being at risk of take-downs, shake-downs, or litigation". GitHub's terms allow viewing and forking only, which "does not imply that you are permitted to use, modify, or share the software". — [choosealicense.com, No License](https://choosealicense.com/no-permission/)
- OSI-approved licences "comply with the Open Source Definition" and must pass OSI's review process. — [OSI Licenses](https://opensource.org/licenses)
- NeurIPS item 12: cite existing assets and "State the name of the license (e.g., CC-BY 4.0) for each asset"; respect their terms. — [NeurIPS Paper Checklist](https://neurips.cc/public/guides/PaperChecklist)

**Links, names and archival**
- One in five science, technology and medicine articles suffers from reference rot, rising to seven in ten among articles that contain web references. Link rot grows with age. A snapshot "needs to be taken close to the time a URI is being referenced". (Old source: 2014.) — [Klein et al., PLOS ONE 2014](https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0115253)
- "Cool URIs don't change": "URIs don't change: people change them." Keep status ("Keep the status out of the name"), author, file extension and technology out of URIs. (Old source: 1998.) — [Berners-Lee, W3C, 1998](https://www.w3.org/Provider/Style/URI)
- Zenodo "archives your repository and issues a new DOI each time you create a new GitHub release". The repository must be public and should carry a licence. — [GitHub Docs, Referencing and citing content](https://docs.github.com/en/repositories/archiving-a-github-repository/referencing-and-citing-content)

### Inferences
- The ordering matters: revoke first, scan the full history second, rewrite history only for data that can't be revoked. A rule that says "scrub history" without "revoke first" conflicts with GitHub and OWASP.
- Renaming or moving a repository after people have cited it is exactly the URI change Berners-Lee warns against. A DOI-archived release protects citations even if the repository moves.

### Gaps
- I found no authoritative standard prescribing an automated *link check* before release. Klein et al. recommend archiving snapshots, and link-checker tools exist, but I have no expert source saying "run a link checker". Treat it as reasonable practice without a primary source.

---

# PART 2: The pre-release-check skill measured against Part 1

(Part 2 written after Part 1 was saved. Files read: `skills/pre-release-check/SKILL.md`, `references/overclaim-patterns.md`, `references/release-checklist.md`, `templates/reproduce.sh`.)

Source shorthand used in the tables (full URLs in Part 1):
- **Borel 2016**: https://healthjournalism.org/blog/2016/11/fact-checking-101-step-by-step-tips-to-check-for-errors-annotating-your-stories/
- **Boutron & Ravaud 2018**: https://pmc.ncbi.nlm.nih.gov/articles/PMC5856510/
- **Lipton & Steinhardt 2018**: https://arxiv.org/abs/1807.03341
- **Andaur Navarro 2023**: https://ora.ox.ac.uk/objects/uuid:4c8de938-69ae-43da-a347-ebfe4c8b62f0
- **Nosek 2018**: https://pmc.ncbi.nlm.nih.gov/articles/PMC5856500
- **Herrmann 2024**: https://proceedings.mlr.press/v235/herrmann24b.html
- **NeurIPS**: https://neurips.cc/public/guides/PaperChecklist
- **Sandve 2013**: https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1003285
- **T&W 2017** (Taschuk & Wilson): https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1005412
- **Nüst 2020**: https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1008316
- **SOSP 2023 badges**: https://sysartifacts.github.io/sosp2023/badges
- **EuroSys 2025**: https://sysartifacts.github.io/eurosys2025/packaging
- **ProgJ**: https://programming-journal.org/artifact-evaluation/submission.html
- **OSDI '26**: https://www.usenix.org/conference/osdi26/call-for-artifacts
- **RB def**: https://reproducible-builds.org/docs/definition/
- **RB SDE**: https://reproducible-builds.org/docs/source-date-epoch/
- **PEP 751**: https://peps.python.org/pep-0751/
- **PyTorch**: https://docs.pytorch.org/docs/2.16/notes/randomness.html
- **TM 2025** (Thinking Machines): https://thinkingmachines.ai/blog/defeating-nondeterminism-in-llm-inference/
- **Biderman**: https://arxiv.org/html/2405.14782
- **Turing Way**: https://book.the-turing-way.org/reproducible-research/renv
- **Gawande**: https://notes.elie.net/zdata/kindle/Gawande-The+Checklist+Manifesto
- **WHO 2009**: https://www.leapfroggroup.org/sites/default/files/Files/WHO_SafeSurgeryChecklistImplementationManual.pdf
- **Urbach 2014**: https://pubmed.ncbi.nlm.nih.gov/24620866/
- **GH scan**: https://docs.github.com/en/code-security/secret-scanning/introduction/about-secret-scanning
- **GH push**: https://docs.github.com/en/code-security/secret-scanning/introduction/about-push-protection
- **GH sensitive**: https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository
- **gitleaks**: https://github.com/gitleaks/gitleaks
- **OWASP**: https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_Cheat_Sheet.html
- **choosealicense**: https://choosealicense.com/no-permission/
- **OSI**: https://opensource.org/licenses
- **GH Zenodo**: https://docs.github.com/en/repositories/archiving-a-github-repository/referencing-and-citing-content
- **Berners-Lee 1998**: https://www.w3.org/Provider/Style/URI
- **Klein 2014**: https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0115253

## Part 2a. Rule-by-rule classification

### Takeaway
Of 58 rules: **35 agree, 15 partly agree, 1 conflicts and 7 are ours only.** The claim-checking rules (Part A and the overclaim table) are the best supported. The weak spots are on the release side:
- **The conflict:** the container example in `release-checklist.md` mounts the author's working tree, so it isn't a fresh-clone test.
- **An internal tension:** the skill warns that floating-point results differ by platform, but `reproduce.sh` checks results with a byte-for-byte `cmp`.
- **Missing secret-leak response:** the secret-scanning rules give no response for a hit. Experts say revoke first.
- **Unsupported link rules:** the link and naming rules rest on the skill's own experience, not expert sources.

### Cited Findings

Verdict key: **agrees** = a cited source says something close; **partly** = the source supports part of the rule or recommends a different form; **conflicts** = experts recommend otherwise; **ours only** = no source found that supports or contradicts it.

#### `SKILL.md` (22 rules)

| ID | Rule (short quote) | Verdict | Expert source(s) | What experts recommend instead / note |
|---|---|---|---|---|
| S0 | Intro: "The author's own read does not count for the first [pass]." | agrees | Borel 2016 (checker is independent of writer, editor and producer); Boutron & Ravaud 2018 ("dispassionate" interpreters) | — |
| ST1 | Table: "Any text with claims or numbers → Part A" | agrees | Borel 2016 (what to check: "Everything") | — |
| ST2 | Table: "A repo going public, a release, a submission → Parts A and B" | agrees | NeurIPS (claims items 1–2 and reproducibility items 4–5 both at submission); SOSP 2023 badges | — |
| ST3 | Table: "A video or live demo → Part A on the script, just before recording" | partly | Borel 2016 (checks run before broadcast too, since checkers are independent of the "producer"; "check all versions of the story so corrections carry over"); Gawande (define a pause point) | Check the version that is actually published. For a video, that means the final cut (on-screen numbers, captions, edits) as well as the script, because edits can bring errors back. |
| A1 | "A second reader (a fresh subagent or a teammate who did not write it) … Schedule it: it is a step in the plan with a time" | partly | Borel 2016; Boutron & Ravaud 2018; Gawande (a fixed pause point) | Independence and scheduling agree. But experts mean an independent person (a checker, or dispassionate researchers), and I found no source treating an AI subagent from the same toolchain as equivalent. Boutron & Ravaud report that peer reviewers missed spin in 76% of reports, so a reader needs a target list and the primary sources (results files), not just the text. |
| A2 | "Every number against the file or command that produced it. One named script produces every reported number; a number computed by hand says so." | agrees | Sandve 2013 rules 1, 2 ("document any manual edits"), 9 ("Connect Textual Statements to Underlying Results"); Borel 2016 (primary sources; memory is not one) | — |
| A3 | "Every qualifier kept: sample size, interval, 'in simulation', 'under the stated model', which subset." | agrees | Boutron & Ravaud 2018 (misreporting results); Lipton & Steinhardt 2018 §3.4.1 (unqualified "human-level"); Andaur Navarro 2023 (74.6% of abstracts gave discrimination without precision); NeurIPS item 7 | — |
| A4 | "Every number labelled by status: pre-registered, added after the freeze, post hoc, consistency check, probe." | agrees | Nosek 2018 (prediction vs postdiction); Herrmann 2024 (confirmatory vs exploratory) | The expert distinction is confirmatory vs exploratory. "Consistency check" and "probe" are the skill's own finer labels. |
| A5 | "Overclaim patterns: 'validated' for a consistency check; a rounded or misremembered threshold; 'does not survive' for an underpowered null; 'every' or 'before any' when there was an exception." | partly | Lipton & Steinhardt 2018 §3.4; Boutron & Ravaud 2018 taxonomy | Using a pattern list is consistent with expert advice. But this list comes from the project's own cases and leaves out the published taxonomies: speculation as explanation, unablated gains, anthropomorphic and suitcase words, "human-level", selective citation, misleading figures. See M9. |
| A6 | "Fix the claim everywhere it appears: write-up, README, spec, slides." | agrees | Borel 2016 ("check all versions … so corrections carry over"); Boutron & Ravaud 2018 (spin spreads from abstracts to press releases and news) | — |
| B1 | "One command reruns it: it prints PASS or FAIL per step, stops at the first failure, and needs no keys." | partly | EuroSys 2025 ("automate"); SOSP 2023 ("minimal manual work"; exact commands); T&W 2017 rule 9 (one pass/fail line per test plus a summary); Biderman ("Always provide model outputs") | One command and PASS/FAIL agree. Stopping at the first failure is ours: T&W's model reports every test and then a summary. "Needs no keys" goes beyond the sources, which ask you to *state* which steps need keys or paid resources (EuroSys) and to release model outputs (Biderman) so scoring can be rerun without them. |
| B2 | "Run it from a fresh clone on a clean machine of another OS or a container, not only the author's machine. Say what ran there and what did not." | agrees | EuroSys 2025 (fresh base-OS container or VM); ProgJ ("fresh machine (or VM), following exactly the instructions"); T&W 2017 rule 6 (clean system or container); Nüst 2020 rule 6 (CI in an independent environment); NeurIPS ("No" is acceptable with a justification) | Offering "another OS" as an alternative is ours. No source I found specifically recommends a different OS. |
| B3 | "Say what reproduces exactly and what only in distribution (model samples, non-deterministic APIs)." | agrees | T&W 2017 rule 10 (document unavoidable tolerance); PyTorch (not guaranteed across platforms, or between CPU and GPU); TM 2025; Biderman | Experts go further: report variance over runs, and release prompts, settings and outputs (M7). |
| B4 | "Pin dependencies with a lock file." | agrees | Sandve 2013 rule 3; Nüst 2020 rule 5; PEP 751; T&W 2017 rule 6 | Experts also pin hashes, the interpreter and the base image (M13). |
| B5 | "Scan for secrets and personal details before going public: files, logs and git history." | agrees | GH scan ("entire Git history on all branches"); gitleaks; OWASP §8; GH sensitive (personal data can't be revoked) | It gives no response for a hit (M1). |
| B6 | "Freeze names, paths and visibility early. After any rename or move, recheck every link." | partly | Berners-Lee 1998 ("Cool URIs don't change"); Klein 2014; GH Zenodo | Freezing early agrees. Rechecking links is ours, since no source prescribes a link check. Experts put prevention first: stable URIs, a DOI for each release so citations survive a move, and archived snapshots of cited web pages. |
| B7 | "A licence, and for a dataset its datasheet." | agrees | choosealicense (no licence means no reuse rights); SOSP 2023 (a licence is required for "Available"); NeurIPS items 12–13 (licence per asset; "structured templates" for new assets) | — |
| B8 | "Guard destructive defaults: a command whose default overwrites a frozen file refuses without `--force`." | ours only | — | No expert source found. |
| R1 | Red flag: "I wrote it carefully; no second reader needed" | agrees | Borel 2016; Boutron & Ravaud 2018; Lipton & Steinhardt 2018 ("We ourselves have been equally guilty") | — |
| R2 | Red flag: "It reproduces on my machine" → "Floating-point results can differ by platform." | agrees | PyTorch; TM 2025 ("floating-point non-associativity"); EuroSys 2025 | — |
| R3 | Red flag: "The fact-check can wait until after the video" → "The video is the thing judges and readers quote." | agrees | Borel 2016 (checking happens before publication); Boutron & Ravaud 2018 (the summary form is what spreads and shapes how readers interpret results) | — |
| R4 | Red flag: "That number is from the earlier draft; it's fine" → "Check it against the file." | agrees | Borel 2016 ("Even the thing you just checked last week"; memory is not a primary source) | — |

#### `references/overclaim-patterns.md` (14 rules)

| ID | Rule (short quote) | Verdict | Expert source(s) | What experts recommend instead / note |
|---|---|---|---|---|
| O0 | "Search the text for these before release." | partly | Boutron & Ravaud 2018 (tools and training to detect spin) | Experts pair detection with an independent reader and target the abstract and conclusions, where spin concentrates. The file doesn't say where to look first. |
| O1 | "A strong verb for a weak check: the calibration was 'validated' (one trace, one run)" | agrees | Boutron & Ravaud 2018 ("beautification" of methods); Lipton & Steinhardt 2018 §3.4.2 (overloaded technical terms) | — |
| O2 | "A threshold from memory … the value in the rule's source file" | agrees | Borel 2016 (memory is not a primary source) | — |
| O3 | "A universal with an exception: 'every other pair p ≤ 0.0025' (two pairs were 0.062)" | agrees | Boutron & Ravaud 2018 (selective reporting; "ignoring contradictory results") | — |
| O4 | "A null read as a reversal: 'H5 does not survive' … (an underpowered test)" | partly | Boutron & Ravaud 2018 (misinterpreting P values); Herrmann 2024 (quantify uncertainty) | The pages I read don't state the specific "inconclusive is not a reversal" point. The broader expert remedy is to report the effect with an interval, so readers can see it is inconclusive. |
| O5 | "A sequence claim with an exception: 'frozen before any scored run' (a 6-task pilot was scored first)" | agrees | Nosek 2018 (postdiction passed off as prediction; disclose what was seen before the plan was fixed) | — |
| O6 | "A cause for an observation … 'one untested reading is …'" | agrees | Lipton & Steinhardt 2018 §3.1 (explanation vs speculation); Boutron & Ravaud 2018 (unsupported causal conclusions) | Experts also suggest quarantining speculation in a labelled section (the dropout paper's "Motivation" section). |
| O7 | "A hand-made number presented as generated … 'written by hand from the generated numbers'" | agrees | Sandve 2013 rule 2 | — |
| O8 | "A post-freeze or post-hoc result in the main table … a separate table and family, labelled" | agrees | Nosek 2018; Herrmann 2024 | A separate p-value family is the skill's own refinement. |
| O9 | "A dropped qualifier: 'beats the heuristic' → 'which passes 2 of 24 tasks'" | agrees | Lipton & Steinhardt 2018 §6.2 (improvements over weak baselines, citing Armstrong et al. 2009); Boutron & Ravaud 2018 (misreporting results) | — |
| O10 | "Numbers that appear in more than one file agree." | agrees | Borel 2016 (corrections carried into all versions); Sandve 2013 rule 9 | — |
| O11 | "Counts say which set they describe (the generated set or the frozen set)." | ours only | — | Plausible, but none of the sources I read says it. |
| O12 | "'Significant' names the test and correction." | partly | NeurIPS item 7 (report error bars or tests and say what they measure, SD vs SE, 1-sigma vs CI) | NeurIPS asks for the method and the *source of variability*, which this rule omits. Neither NeurIPS nor the other sources I read mention multiple-comparison correction. |
| O13 | "Novelty claims carry the search date and its blind spots." | ours only | — | No expert source found. |

#### `references/release-checklist.md` (15 rules)

| ID | Rule (short quote) | Verdict | Expert source(s) | What experts recommend instead / note |
|---|---|---|---|---|
| L0 | "Tick each item with the command that showed it … An item not run is listed as not run." | agrees | NeurIPS ("No" is acceptable with a justification); Sandve 2013 rule 1; Urbach 2014 (a mandated checklist showed no significant effect, which suggests ticks without real use don't work) | — |
| L1 | "`bash scripts/reproduce.sh` from a fresh clone prints its success line. Record the time it took." | agrees | EuroSys 2025 (state time and hardware); NeurIPS item 8 (compute per run) | Experts also want the hardware stated, not just the time. |
| L2 | "The same in a clean container or on another OS, for example `docker run --rm -v "$PWD":/w -w /w python:3.11 bash scripts/reproduce.sh`." | **conflicts** (the example; the intent agrees) | EuroSys 2025 (fresh environment); ProgJ ("following exactly the instructions you have given"); Nüst 2020 rule 2 ("always rely on version-specific image tags") | The example mounts the author's working tree (`-v "$PWD"`), not a fresh clone. Untracked files, caches and a host-built `.venv` are visible inside the container, which hides files missing from git — the failure a fresh-clone test exists to catch. Clone inside the container, or mount a fresh `git clone` into a temp directory. Also, `python:3.11` floats across patch releases: pin the patch version (for example `python:3.11.12`) or a digest. |
| L3 | "Install from the lock file, not from loose version ranges." | agrees | PEP 751; Nüst 2020 rule 5; Sandve 2013 rule 3 | — |
| L4 | "The README states what reproduces byte for byte, what only in distribution, and what needs keys or paid resources." | agrees | T&W 2017 rule 10; Biderman; EuroSys 2025 (resources) | — |
| L5 | "Scan the tree and the history, for example `gitleaks detect --source . --log-opts="--all"`, or `git log -p --all` piped to a grep for `sk-`, `api_key`, `token`, `PRIVATE KEY`." | partly | gitleaks README; GH scan; OWASP §8.1 | Scanning the full history agrees. But (a) the current gitleaks README documents `gitleaks git` (history) and `gitleaks dir` (files), and `detect` does not appear in it. I couldn't test whether `detect` still works because gitleaks isn't installed here. (b) Offering a four-pattern grep as an equal alternative falls short of OWASP's "more than one detection utility": the grep misses most credential formats. (c) It doesn't use GitHub's own secret scanning, which is free on public repositories and also covers issues and PRs. |
| L6 | "Grep for emails, absolute home paths (`/Users/`, `/home/`) and teammates' names." | partly | GH sensitive (personal data can't be revoked, so it must be caught before publishing); T&W 2017 rule 8 ("Eliminate hard-coded paths"); SOSP 2023 (no hard-coded IPs) | Experts support the goal. Home paths are also a portability defect (T&W rule 8), not only a privacy one, so fix them, don't just find them. |
| L7 | "Logs and result files committed for reproducibility are scanned too." | agrees | OWASP §9.2 (exposed secrets removed from "code and logs"); GH scan (covers all repository content) | — |
| L8 | "Repo name, visibility and folder layout settled before the last stretch, not during it." | partly | Berners-Lee 1998 | Agrees that names shouldn't change. The "before the last stretch" timing is ours. Experts rely on stable identifiers (a DOI per release), not only on timing discipline. |
| L9 | "After any rename or move, every link checked (a script that lists links and tests each path or URL)." | ours only | (related: Klein 2014; Berners-Lee 1998) | No expert source found that prescribes a link check. Experts focus on preventing rot (M19). |
| L10 | "Clone commands and badges point at the final repo name." | ours only | — | As for L9. |
| L11 | "Licence file." | agrees | choosealicense; SOSP 2023; GH Zenodo ("should include a license") | Experts add: name an OSI-approved licence, and state the licence of each third-party asset (M18). |
| L12 | "For a dataset or benchmark: datasheet, licence of each source, metadata, canary string, and whether the held-out split is private." | partly | NeurIPS items 12–13 | Datasheet, source licences and metadata agree. The canary string and private held-out split are ours: the sources I read don't cover them. |
| L13 | "Commands whose defaults overwrite frozen files refuse without `--force`." | ours only | — | Duplicates B8. |
| L14 | "Frozen files listed by name, with their hashes and the tag." | agrees | RB def (artifacts checked by cryptographic hash); SOSP 2023 (a specific version, e.g. a commit); ACM "Available" (unique identifier) | — |

#### `templates/reproduce.sh` (7 rules)

| ID | Rule (short quote) | Verdict | Expert source(s) | What experts recommend instead / note |
|---|---|---|---|---|
| P1 | Header: "Prints PASS/FAIL per step … prints REPRODUCED when every step passes." | agrees | T&W 2017 rule 9 (one pass/fail line per test plus a summary) | — |
| P2 | Header and code: "stops at the first failure" (`exit 1` in `step`) | ours only | (contrast T&W 2017 rule 9, which reports every test and then a summary) | Fine for dependent steps (no point testing if the install failed). For independent checks, the expert model shows every failure at once. |
| P3 | Header: "Needs no API keys." | partly | Biderman ("Always provide model outputs"); EuroSys 2025 (state the resources needed) | As for B1: state what needs keys, and ship the outputs so scoring can rerun without them. |
| P4 | Step 1: `python3 -m venv .venv && .venv/bin/pip install -q -r requirements-lock.txt` | partly | PEP 751 (hashes required for each archive); Sandve 2013 rule 3; Turing Way (the interpreter version is part of the environment; its `1/5` example) | Installing from a lock agrees. Gaps: no hash checking (`--require-hashes`, or a hashed lock); no interpreter check (`python3` is whatever is on PATH, though the project's scored run pinned a specific version); and `venv` reuses an existing `.venv`, so a run in the author's checkout isn't clean. |
| P5 | Step 2: `.venv/bin/python -m pytest -q` | agrees | T&W 2017 rule 9 ("a small test set … to ensure the software is actually working") | — |
| P6 | Step 3: `sha256sum -c data/SHA256SUMS` (with `shasum` fallback) | agrees | RB def (bit-by-bit check via cryptographic hashes); Sandve 2013 rule 3 | — |
| P7 | Step 4: regenerate into `/tmp/repro` and `cmp -s` against `results/summary.csv` | partly | RB def (bit-identical); T&W 2017 rule 10 (document tolerance); PyTorch (not guaranteed across platforms); RB SDE (embedded timestamps break byte identity) | A byte compare is right when outputs are deterministic by design. But the skill itself warns that floating point differs by platform (R2), and the template has no tolerance path and no note that formatted floats or embedded timestamps will fail `cmp`. The fixed `/tmp/repro` is a hard-coded path (T&W rule 8) that collides when two runs share a machine; use `mktemp -d`. |

### Inferences
- **The claim checking is well grounded.** Every Part A rule except the reader-independence detail and the pattern list maps onto Borel, Sandve rule 9, Boutron & Ravaud, Nosek or Herrmann. The skill's labels (consistency check, probe, post-freeze) are a reasonable refinement of confirmatory vs exploratory.
- **The release side has the concrete defects:**
  - **L2's example breaks its own principle.** It isn't a fresh clone.
  - **R2 and P7 pull against each other.** R2 warns about platform floating point, but P7's byte-for-byte compare has no tolerance path.
  - **L5 is weaker than it looks.** The gitleaks syntax may be outdated, and the grep alternative is weak.
  - **Nothing is pinned below the lock file.** The interpreter, the container base image and the package hashes are all unpinned.
- **The "ours only" rules are local lessons, not expert practice.** They are the `--force` guard, the novelty search date, counts naming their set, the link recheck and badge URLs. They are plausible, but should be presented as lessons learned in this project, not as general practice.
- **The checklist is long for a pause-point list.** Gawande's guidance is short, "killer" items only, with a defined pause point and a declared type. The skill has 14 SKILL.md steps plus 15 checklist lines, and neither marks killer items or says whether it is READ-DO or DO-CONFIRM.

### Gaps
- `references/cases.md` was not in my assigned input and was not read, so I didn't check whether the red-flag claims ("Every overclaim in the cases was … caught by someone else") are borne out there.
- I couldn't confirm whether `gitleaks detect` is deprecated or removed in current releases. The README documents only `git`, `dir` and `stdin`, and gitleaks isn't installed locally.
- ACM's current badging policy page returned 403, so the v1.1 badge wording comes from SOSP 2023's restatement and ACM's terminology page.
- O4 (underpowered null) and O12 (multiple-comparison correction) would probably be fully supported by a statistics reporting guideline (for example CONSORT or the ASA statement on p-values), but I didn't fetch one, so they stay "partly".

## Part 2b. Expert practices the skill is missing

### Takeaway
The highest-value additions are each one or two lines and add little weight:
- the response to a found secret (revoke first);
- turning on platform secret scanning and push protection early;
- a DOI-archived release;
- a claims-to-commands table in the README;
- variance reporting and released outputs for stochastic results;
- pinning the interpreter, base image and hashes;
- the published overclaim taxonomies.

One addition makes the skill *lighter*: marking the checklist's killer items, so the rest can be skipped on small projects.

### Cited Findings

| # | Missing practice | Expert source(s) | Heavier for small projects? |
|---|---|---|---|
| M1 | **If a secret is found, revoke or rotate it first.** Rewrite history (`git-filter-repo --sensitive-data-removal`) only for data that can't be revoked. Remember that forks, clones and caches keep copies, and contact GitHub Support for cached PR references. | GH sensitive ("first revoke or rotate the secret"; "we only recommend rewriting repository history for data that can't be revoked or rotated"); OWASP §9.2 ("immediate revocation", then rotation, deletion and logging) | No: one line, and it only applies when something is found. |
| M2 | **Scan from the start, not only at release.** Use a gitleaks pre-commit hook, and turn on GitHub secret scanning (automatic on public repos) and push protection. | OWASP §8.1 ("enabling secrets detection at the developer level … before commit/PR"); GH sensitive (pre-commit hooks, push protection); GH push (repository push protection is "Disabled by default") | Light: a one-time setup, cheaper than scrubbing history later. |
| M3 | **Use more than one secret detector, with current syntax.** For example `gitleaks git` plus GitHub scanning, rather than gitleaks *or* a grep. | OWASP §8.1 ("more than one detection utility"); gitleaks README | Light. |
| M4 | **Archive a release with a DOI** (Zenodo–GitHub integration) and cite the tag or commit. "Available" means an archival repository, not just a GitHub URL. | SOSP 2023 / ACM ("publicly accessible archival repository", DOI, specific version; "Promises of future availability" don't count); EuroSys 2025 (Zenodo); GH Zenodo | Light to moderate: a one-time link. Skip it for throwaway work; worth it for anything cited. |
| M5 | **A claims-to-commands table in the README:** each headline claim with its exact command, expected output, runtime and resources. This turns the Part A number check into something an outsider can rerun. | SOSP 2023 ("the exact commands for each claim", resources per claim); EuroSys 2025 (listing claims is "a necessary step", and gaps should be flagged); NeurIPS item 5 ("exact command and environment") | Moderate: one table. A small project with one or two claims can do it in a few lines. |
| M6 | **A short "getting started" path** (about 30 minutes) separate from the full rerun, and state the hardware as well as the time. | OSDI '26 and ProgJ (basic test in about 30 minutes); EuroSys 2025 (time and hardware); NeurIPS item 8 | Light. For a small project the full rerun may already be the short path. |
| M7 | **Quantify stochastic results, don't just label them.** Give the number of runs or epochs, what the error bar captures (rerun variance vs bootstrap over questions), and SD vs SE. Release prompts, generation settings and raw model outputs. | NeurIPS item 7; Biderman ("Always share your exact prompts", "Always provide model outputs", "Report on Sources of Variance and Error"); TM 2025 (temperature 0 is not deterministic in practice) | Light to moderate. B3 says "in distribution" but not how to describe the distribution. |
| M8 | **A limitations section, and compute including failed runs.** | NeurIPS items 2 and 8 ("Reviewers will be specifically instructed to not penalize honesty concerning limitations") | Light. |
| M9 | **Add the published overclaim taxonomies to the pattern table:** speculation presented as explanation (quarantine it in a labelled section); gains not traced to their source ("say which change produced the gain, or that it is unknown"); mathiness; anthropomorphic or suggestive terms; suitcase words; "human-level"; overloaded technical terms; selective citation; misleading figures. | Lipton & Steinhardt 2018 §3, §5; Boutron & Ravaud 2018 taxonomy; Andaur Navarro 2023 (recommending practice without external validation) | Light: table rows. Running real ablations is heavier, so phrase the rule as disclosure, not a mandatory experiment. |
| M10 | **Tell the second reader where to look and give them the sources.** Abstract, summary, README headline and conclusions come first; the reader gets the results files, not just the text; the reader has no stake in the result. | Boutron & Ravaud 2018 (spin concentrates in abstract conclusions; reviewers missed it in 76% of reports; "dispassionate" interpreters); Borel 2016 (a source note for each fact) | Light. |
| M11 | **Source notes.** An annotated copy, or a table mapping each headline number to its file, line or command. | Borel 2016 (annotate, highlight and link a source to each fact); Sandve 2013 rule 9 | Moderate. Limit it to headline numbers on small projects. |
| M12 | **Apply checklist design to the skill itself.** Mark the killer items, keep the pause-point list short (Gawande's rule of thumb is 5–9 items, roughly 60–90 seconds), say whether it is READ-DO or DO-CONFIRM, and revise it after each use. The long list can stay as reference. | Gawande ("They do not try to spell out everything", "five and nine items", "define a clear pause point", "First drafts always fall apart"); WHO 2009 ("not intended to be comprehensive. Additions and modifications … are encouraged"); Urbach 2014 (a mandate without real use showed no significant effect) | **Lighter**: small projects run only the killer items. |
| M13 | **Pin the whole environment:** an interpreter version check in `reproduce.sh`; a hashed lock (`pip --require-hashes` or `pylock.toml`); the container base by exact tag or digest; periodic rebuilds without cache. | PEP 751 (hashes required); Nüst 2020 rules 2, 5, 10; Turing Way (the interpreter is part of the environment); RB def (build environment) | Light. |
| M14 | **Record random seeds, and log parameters and versions at run time.** | Sandve 2013 rule 6; T&W 2017 rule 10 | Light. |
| M15 | **Version releases** (a tag plus `--version`) and keep old releases available. | T&W 2017 rule 4 | Light. |
| M16 | **Keep the raw data behind each plot, and intermediate results.** | Sandve 2013 rules 5 and 7 | Light to moderate, depending on storage. |
| M17 | **Portability:** no hard-coded paths (including `/tmp/repro` in the template), and no root needed. | T&W 2017 rules 7–8; SOSP 2023 (usable on other machines; no hard-coded IPs) | Light. |
| M18 | **Name an OSI-approved licence, and state third-party licences for code and models too,** not only for dataset sources. | choosealicense; OSI ("comply with the Open Source Definition"); NeurIPS item 12 | Light. |
| M19 | **Prevent link rot instead of only detecting it:** archive snapshots of cited web pages when citing them, and prefer DOIs and stable URIs. | Klein 2014 (a snapshot "needs to be taken close to the time a URI is being referenced"; 1 in 5 articles affected); Berners-Lee 1998 | Light. |
| M20 | **Make byte-for-byte checks robust:** remove embedded timestamps and unstable ordering (`SOURCE_DATE_EPOCH`, stable sort), and use a documented tolerance where floating point can vary. This applies directly to P7's `cmp -s`. | RB SDE; RB def; T&W 2017 rule 10; PyTorch | Light. |
| M21 | **Check every published version,** including a video's final cut and captions, not only the script. | Borel 2016 ("check all versions of the story so corrections carry over") | Light. |

### Inferences
- M1, M2, M12, M13 and M20 each fix a gap that the skill's own principles imply (scanning without a response; warning about floating point but comparing bytes). They should come first.
- M4, M5 and M7 are where the skill trails standard artifact-evaluation and ML-reporting practice most visibly, and a reviewer at an ML venue would expect them.
- M9 and M10 strengthen Part A at almost no cost. M11 and M16 are the only additions that might make small projects noticeably heavier, and both can be limited to headline numbers.

### Gaps
- I found no evidence on the *marginal* value of each item for small (hackathon-scale) projects. The weight notes above are judgement, not measured.
- I found no expert source recommending testing on a different operating system specifically, or running an automated link checker. Both the skill's rules and any additions on these points are judgement calls.
