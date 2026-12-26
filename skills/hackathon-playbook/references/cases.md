# Cases: hackathon-playbook

A dated record of the evidence behind this skill's rules, taken from CapacityBench at the Cornell Frontier AI
Evals Hackathon (Systems track, 2026-12-05; it won the track). File references are to
https://github.com/leojqian/CapacityBench (branch `main`). "Retro" means CapacityBench team retro, 2026-12-25.
Times are EST on 2026-12-05.

## Before the event
- The event ran 10:30–20:00 with a repo, a write-up and a short video as deliverables. The research plan assumed
  building from about 11:15. Source: `docs/process/reports/AI frontier evals hackathon ideas.md`.
- Seven candidate ideas were scored on the judging rubric plus feasibility and sponsor fit (out of 35). Source:
  ideas report "Seven candidates".
- Past winners were studied: a third-place entry "froze and hashed its prompts and scoring constants before scored
  runs, reported random and rubber-stamp baselines with 95% CIs". CapacityBench copied the freeze-and-hash and
  the baseline ladder. Source: ideas report "Modal's brief"; `docs/thesis.md` A3.
- Seven kickoff questions were written, each with a fallback: exact deadline, platform format, cloud credit,
  models and who pays, rules on pre-event code, who judges, whether a public eval already does this. Source:
  ideas report "Settle seven questions at kickoff".

## The schedule
- The build began about 13:30, so "the original 6-hour schedule is compressed into 4.5 hours"; "The schedule, not
  compute, is the main risk". The full run took 11 minutes (15:26–15:37). Source: `docs/process/plan.md`
  Timeline; thesis A8 History "G3", "Full run".
- The repo twice recorded "about an hour behind" (14:46, about 15:00), yet the full run launched at 15:26, before
  the original 15:45 freeze. The slack went to post-freeze models and a sensitivity run. Source: commit 6668db5;
  thesis A8 History.
- "Coding agents do most of the typing, which is what makes that realistic; the gates are what keep it honest."
  Source: `docs/process/plan.md` Timeline.
- The interface file was due by 13:45 so everyone could code against it; it reached `main` at 14:32. Source:
  `docs/process/plan.md` "Shared interfaces"; commit 11c1ca5.

## The pilot
- About 15:00: smoke runs with real models passed. At 15:14 every model in the pilot crashed on a working-directory
  path bug the smoke tests could not hit. Fixed with a test by about 15:17. Source: thesis A8 History "Real-model
  path", "G2 pilot"; commit acd4ee2.
- 15:13–15:22: the pilot (1 epoch, 6 tasks) also gave the API cost estimate for the full run (about $0.09 per
  sample for the largest model, $15–20 in all). Source: thesis A8 History "G2 pilot".

## The team
- At 15:15 a team brief took over the working rules for the rest of the event: never edit frozen files; send
  numbers to the core owner; never push to `main`; report only what you ran. Source: `docs/process/team-brief.md`
  §4.
- The brief carried two timestamps 30 minutes apart (status 16:10, "Now" 16:40), because the repo had gone public
  and been renamed and the cloud apps had stopped in between. Source: team brief §0, §1.
- Two teammates rebuilt the free-form probe from the brief after it had been finished; their versions were kept
  only as cross-checks (the extractors agreed on 15 of 15 pass/fail verdicts). Source: thesis A9 probe
  cross-check.
- An expert review of the simulator rules was assigned (15 minutes, due 17:00) but no result was recorded; the
  2026-12-22 audit lists it as missing. An assigned side-check needs an owner who chases it. Source: team brief
  §3b; methodology-audit report rank 14.

## The end
- The repo went public and was renamed, and files moved, between 16:40 and 17:15; the video was recorded at about
  17:30. Links were rechecked each time (46 links, 0 missing). Source: `git log` on `main`; retro.
- The video script was 1:46 against a 2:00 limit at 16:40; the final guide says "about 1:55". Source: team brief
  §0; `docs/video_script.md`.
- The write-up used the submission form's five headings, and the thesis mapped each judging criterion to its
  evidence. Source: `docs/writeup.md`; thesis A9 "Judging criteria map".
- $7.86 of $280 cloud credit was used, while the realism claim rested on one trace and one run. Source: thesis A9
  Disclosures.
