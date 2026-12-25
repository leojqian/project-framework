
# Expert alignment of the seven skills (2026-12-25)

## Question
Do the rules in project-framework's seven skills (project-playbook, design-review, pre-release-check, project-retro, hackathon-playbook, benchmark-design, pre-freeze-audit) agree with what recognised experts recommend in each area? Which rules conflict with expert guidance, or rest only on CapacityBench evidence ("ours only")? Which expert practices are missing, and could be added without making small projects heavier?

## Method
Five researchers each covered one area:
- docs and coordination (project-playbook);
- idea vetting and retros (design-review, project-retro);
- verification and release (pre-release-check);
- hackathons (hackathon-playbook);
- benchmark methodology (benchmark-design, pre-freeze-audit).

Each researcher first wrote a summary of expert practice from web sources, before opening any skill file, to avoid anchoring. Only then did they classify every rule (bullet, numbered step, red-flag row, template line) as agrees / partly agrees / conflicts / ours only, and list missing practices with their weight for a small project. They read the skills as committed at `5f3ba9a`, and did not read the `references/cases.md` files. The five notes were then synthesised into [report.md](report.md).

Notes: [docs and coordination](notes/docs-and-coordination.md), [idea vetting and retros](notes/idea-vetting-and-retros.md), [verification and release](notes/verification-and-release.md), [hackathons](notes/hackathons.md), [benchmark methodology](notes/benchmark-methodology.md).

## Findings

| Area | Skills | Rules | Agrees | Partly agrees | Conflicts | Ours only |
|---|---|---|---|---|---|---|
| [Docs and coordination](notes/docs-and-coordination.md) | project-playbook | 80 | 45 | 28 | 2 | 5 |
| [Idea vetting and retros](notes/idea-vetting-and-retros.md) | design-review, project-retro | 62 | 22 | 26 | 1 | 13 |
| [Verification and release](notes/verification-and-release.md) | pre-release-check | 58 | 35 | 15 | 1 | 7 |
| [Hackathons](notes/hackathons.md) | hackathon-playbook | 51 | 6 | 26 | 0 | 19 |
| [Benchmark methodology](notes/benchmark-methodology.md) | benchmark-design, pre-freeze-audit | 81 | 47 | 22 | 0 | 12 |
| **Total** | 7 skills | **332** | **155 (47%)** | **117 (35%)** | **4 (1%)** | **56 (17%)** |

Researchers split rules differently, and a few rules are counted more than once, so the percentages compare areas only roughly. Counts per skill are in [report.md](report.md).

**Conflicts** (4 rows, 3 issues):
- **project-retro:** "turn each lesson into one change". Experts pick one or two changes and make fixes optional (Derby & Larsen; Etsy).
- **project-playbook (2 rows):** the working-rules snapshot is copied into each project. Experts link to one pinned canonical source (Google documentation guide).
- **pre-release-check:** the "clean container" example mounts the author's working tree, so it is not a fresh-clone test (EuroSys 2025 packaging guide).

**Most important partial disagreements:**
- **project-playbook:**
  - It scales process by team size. Experts scale it by ambiguity and significance, and skip the design doc for clear problems (Ubl; Rust RFCs).
  - It states must-never rules as prose. Current agent guidance enforces them with hooks, deny rules or CI (Claude Code docs).
  - It logs every decision in one file. ADR practice keeps one file per significant decision, with status, alternatives and supersession (Nygard; Fowler).
  - Its budget stop assumes spend data arrives in time. Cloud billing lags by hours and budgets do not cap spend, so set the stop below the limit and set a hard limit (AWS; GCP).
- **design-review:**
  - The author can reject findings without the owner seeing them. A non-advocate should judge dismissals (RFC 7282).
  - It asks for "the weakest assumption", where a premortem asks for every reason the project failed (Klein).
- **project-retro:** it lifts the "(one project)" tag after a second success, but a second success still undersamples failure (Denrell).
- **benchmark-design:** it equalises generation settings. For a capability claim, experts elicit each model at its best (METR; AISI).
- **pre-freeze-audit:** it gives post-freeze results a corrected "family". They should be exploratory, with no confirmatory p-values (Nosek).
- **hackathon-playbook:** it submits 15 minutes early and has no live-demo rule. Platforms advise an early draft, updated until the deadline, and judges score the live demo (Devfolio; MLH).
- **pre-release-check:** it compares outputs byte for byte despite its own warning that floating point varies by platform, and gives no response to a found secret. Experts say to revoke the secret first (Taschuk & Wilson; GitHub; OWASP).

**Missing practices:** 99 listed, with some overlap between areas. Most cost a line or a column, and 13 make small projects lighter, for example:
- skip review or spec when the problem is unambiguous;
- state an appetite;
- cap a retro at one or two changes;
- keep full decision records for significant decisions only;
- keep AGENTS.md short, and link to shared rules instead of copying them;
- bound review prompts and scale subagent use to the task;
- create an early draft submission;
- mark the killer items on the release checklist.

## Verdict
The rules match experts on substance but are heavier than experts in form. Only 1% of rules conflict, each conflict is a one-line fix, and 82% agree at least in part. The gap that matters is proportionality and follow-through: experts scale process to ambiguity, cap retro changes, keep checklists short, enforce must-never rules in code, and check whether earlier changes helped. The 56 "ours only" rules are house practice, not errors, and should be labelled as such.

This is the first research round, so it overturns no earlier finding. (Note added after the round: the edits
described next were committed as `bd05ad6` and are logged as D11–D17 in `docs/decisions.md`.) Uncommitted edits to all seven skills, saved after the notes were written, already adopt many of these fixes. They have not been re-classified.

## Open questions this round did not settle
- **Is a fresh subagent of the same model an independent reviewer?** No source tests it. Every expert source on independent review concerns humans. Fresh context guards against anchoring, but nothing shows that it guards against errors that same-model reviewers share. Five skills rely on it, and so does this round's own method.
- **Do the "ours only" rules rest on CapacityBench evidence?** The researchers did not read `references/cases.md`, so nobody has checked whether each house rule carries its case and its "(one project)" tag.
- **Do the edited skills still agree?** The working-tree edits made after the notes have not been classified.
- **What evidence does the field lack?** None of the sources measured:
  - what predicts winning a hackathon;
  - whether gates, status files or interface contracts help;
  - whether premortems improve project outcomes (the "30%" figure rests on one 1989 study);
  - whether retro action items get done;
  - how to retire a rule formally;
  - any of these practices at solo or three-person scale;
  - testing on a different operating system;
  - automated link checks.
- **Which sources could the researchers not fetch?**
  - HTTP 403: ACM's current badging policy, the GIJN fact-checking guide, Lakens 2024 and the JetBrains judging write-up.
  - HTTP 404: Cockburn's walking-skeleton page and GitLab's async page.
  - Other failures: a NASA checklist-design report (timeout); TC 25-20 (DTIC blocked automated access); the Atlassian incident handbook and the Derby & Larsen excerpt (fetch failed, snippets only); the live OSF form (did not render).
  - Not obtained: the *Noise* text, the *Chicago Guide to Fact-Checking* chapters, Degani & Wiener's checklist guidelines, Devpost's official judging pages, Apart's report template, Rigby & Bird's reviewer-count figure, the full texts of the ECSA 2024, Chalmers 2023 and IEEE Access 2023 ADR studies, Cooper's Stage-Gate, and CONSORT or the ASA p-value statement.
  - Cited from the researchers' knowledge, not re-read: Holm, Benjamini–Hochberg, Altman & Bland, Greenland, and Hoenig & Heisey.
  - Not tested: whether `gitleaks detect` still works, because gitleaks is not installed.

