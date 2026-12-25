# Doing well at a time-boxed, judged hackathon: expert guidance, and how hackathon-playbook compares

Researched 2026-12-25. Part 1 was written from web research before any file under `project-framework/skills/` was opened. Part 2 was written afterwards.

**Source key.** Sources are cited inline. The main ones, with their dates:

- **Organisers and platforms:**
  - MLH Organizer Guide, *Judging Plan* and *Rules for your hackathon* (live pages, undated, read 2026-12-25).
  - MLH blog, Gottfried, "How to judge a hackathon" (2014).
  - Nolte et al., *Hackathon Planning Kit*, revised version v3 (March 2025).
  - ETHGlobal, Unite DeFi event rules (2025).
  - Devfolio participant guide (undated, live).
  - Tauberer, hackathon.guide (2014–2017).
- **Judges and winners:**
  - Kurbaitaev, a judge at three hackathons (July 2026).
  - HackMIT 2025 winners interviewed by Northeastern Khoury (February 2026).
  - Esben Kran (Apart Research) and Yixiong (Georgia Tech AI-safety track), on LessWrong (November 2024).
  - Apart "AI Testing Hackathon" results (January 2023).
  - AISI evals bounty write-up (December 2024).
- **Research:**
  - Nolte, Chounta and Herbsleb, CSCW 2020.
  - Pe-Than et al., *Human–Computer Interaction* 2022 (abstract only).
  - BetterBench, Reuel et al., NeurIPS 2024.

---

# PART 1: Recommended practice (independent of our rules)

## Q1. Before the event: rules and rubrics, preparation, fit with the sponsor or track, team formation and roles

### Takeaway
Organisers publish the criteria in advance so that teams aim at them. Most competitive events forbid project-specific code or design work before the start, but allow libraries, starter kits and ideas. Reused work must be declared, and version history is increasingly used to police this. Teams of about 3–4 with complementary skills are the norm. Aiming at a partner or track prize means choosing it deliberately, because that choice is how sponsors find you.

### Cited Findings
- **Criteria are published in advance, and teams optimise for them.**
  - The planning kit says judging criteria should be known before the event. Its example criteria are market appeal, creativity, originality, completeness, polish and difficulty. — [Nolte et al. 2025, planning kit v3](https://arxiv.org/html/2008.08025v3)
  - Esben Kran (Apart Research), writing as an organiser: "People will use your judging criteria to determine what to prioritize in their project." — [LessWrong comment, Nov 2024](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia)
- **Common published rubrics.**
  - ETHGlobal and Devfolio use the same five criteria: Technicality, Originality, Practicality ("How complete and functional is your project? Could it be used by its target audience today?"), Usability (UI/UX/DX) and WOW Factor. — [ETHGlobal Unite rules, 2025](https://ethglobal.com/events/unite/info/details); [Devfolio judging guide](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1)
  - MLH's guide publishes no fixed criteria. It tells judges to favour "learning over profit": hacks are "built as creative solutions to problems or simply for fun, not to make money". — [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)
- **Pre-event work is usually forbidden for code, and seldom regulated for ideas.**
  - MLH's recommended rules:
    - "You may not work on your project before the event."
    - "You should not be reusing code from previous projects."
    - Public frameworks are allowed but must be listed in a readme.
    - Code must be submitted as a public link.
    - AI use must be stated, and "Your project should not be a reskin of an existing AI tool."
    - The page is silent on ideas, planning or design done in advance.

    — [MLH Rules for your hackathon](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon)
  - ETHGlobal's "From Scratch" track:
    - "All work on your project must begin after the hackathon officially starts." Public libraries and starter kits are allowed.
    - "Clearly distinguish between what's new and what's reused."
    - "Submissions with large single commits or missing histories may be disqualified."
    - AI use is allowed with attribution, but spec files, prompts and planning artefacts must be included.

    — [ETHGlobal Unite rules](https://ethglobal.com/events/unite/info/details)
  - Devfolio allows starter kits, open-source libraries and "pre-designed specs", but not modified pre-existing projects. Its line on commits: "Submissions with a single commit or suspicious repo activity may be disqualified unless verified." — [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1)
  - The planning kit tells organisers to stop participants who "simply turn up with solutions that have been built prior to the event". The rules should say "whether they can bring the code they have written with them". Its example timelines include pre-event trainings and cloud credits. — [Nolte et al. 2025](https://arxiv.org/html/2008.08025v3)
  - At a non-competitive community event, Tauberer recommends getting the build environment to spin up "in less than 20 minutes" and listing tasks ahead of time. — [hackathon.guide, 2014–17](https://hackathon.guide/)
- **Fit with the sponsor or track.**
  - ETHGlobal lets a team pick up to 3 partner prizes, and warns that the pick is "the only way for partners to assess your project". — [ETHGlobal](https://ethglobal.com/events/unite/info/details)
  - A judge lists "use of a sponsor API" as a typical rubric line, but says the rubric is not what separates winners. — [Kurbaitaev, Jul 2026](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
  - An older Microsoft blog advises "Know who the judges are, and what's important to them." Seen only in a search snippet; the page was not opened. — [Harrington, MSDN archive, undated](https://learn.microsoft.com/en-us/archive/blogs/matt-harrington/tips-for-winning-hackathons)
- **Team size and composition.**
  - MLH's rules allow teams of 1–4 and say hackers do best with at most 4. — [MLH Rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon)
  - In the planning kit, teams form around ideas, with example rules of 3–6 members (corporate) or 3 or more with diverse expertise (entrepreneurial). — [Nolte et al. 2025](https://arxiv.org/html/2008.08025v3)
  - Kran: "Matching people by ideas trumps by background", and pre-event brainstorming works best. — [LessWrong, Nov 2024](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia)
  - A HackMIT 2025 winner: "We had technical talent, we had good pitchers, and we had a good product at the end." The team also credited knowing each other's work styles. — [Khoury News, Feb 2026](https://www.khoury.northeastern.edu/khoury-undergrads-win-three-categories-at-prestigious-mit-hackathon)
  - At Microsoft's OneWeek hackathon, newly formed "flash" teams used role-based coordination, while pre-existing teams coordinated as in their normal workday. Goal setting traded team familiarity against innovation. — [Pe-Than et al. 2022, HCI journal (abstract)](https://doi.org/10.1080/07370024.2020.1760869)
- **Skills matter for continuation, though not shown for winning.** Skill diversity and skill matching (the team can handle the project's technologies) were associated with long-term continuation. The authors read this as "attempting to learn new skills during a hackathon can make it harder" to continue. — [Nolte, Chounta & Herbsleb, CSCW 2020](https://doi.org/10.1145/3415216) ([full text](https://par.nsf.gov/servlets/purl/10284449))

### Inferences
- "Prepare beforehand" is legitimate only in the forms the rules allow. Generally allowed:
  - learning the tools;
  - setting up accounts, credits and environments;
  - reading the rubric;
  - brainstorming ideas.

  At strict events the project's own code is not allowed. A team that does a lot of pre-event work should check the specific rules and declare it.
- Commit history is now evidence. Small, frequent commits from the start protect a team against disqualification for pre-built work.
- "Role clarity" is weakly evidenced: one case study, plus winner anecdotes. "Skills that match the project" has better support, from the large-sample CSCW data, though that measured continuation, not winning.

### Gaps
- I found no organiser source that explicitly permits or forbids preparing a detailed plan or spec before the event. Only Devfolio ("pre-designed specs" allowed) and ETHGlobal (spec files must be included if used) address it.
- I found no peer-reviewed evidence that aiming at a sponsor or track raises the chance of winning.
- The JetBrains judging write-up (June 2026) returned HTTP 403 and was not read.

## Q2. During the event: scoping, timeboxing, a minimum viable demo, staying demo-able, feature freeze, cutting scope, integration risk, team communication

### Takeaway
Judges and winners agree:
- Cut scope until one path works end to end.
- Prefer narrow and finished over broad and broken.
- Expect to finish only a fraction of what you planned.

Organiser guidance recommends regular checkpoints. A fixed "feature freeze N hours before" rule appears only in practitioner blogs, not in organiser or research sources.

### Cited Findings
- **Cut to one working path.**
  - Judge: "cut scope until one end-to-end path runs". Narrow, well-executed projects beat broad platforms built in 36 hours. Projects with "three features and no center" do not survive the judges' panel discussion. — [Kurbaitaev, Jul 2026](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
  - HackMIT 2025 winner: "Having a successful demo from top to bottom is so rare in hackathons these days … One thing that really made us stand out is how well the demo worked." — [Khoury News, Feb 2026](https://www.khoury.northeastern.edu/khoury-undergrads-win-three-categories-at-prestigious-mit-hackathon)
- **Expect partial completion.**
  - Tauberer: "Most projects will accomplish about 25%" of their intended goals, and "Don't expect to have actually solved a problem by the end of the hackathon." — [hackathon.guide](https://hackathon.guide/)
  - Teams that used many technologies were more likely to keep working after the event. The authors suggest they "might have not reached the state of completion they envisioned during the short duration of a hackathon." — [Nolte et al., CSCW 2020](https://doi.org/10.1145/3415216)
- **Goals and stretch goals.**
  - Clear goals are strongly related to participant satisfaction and outcome quality.
  - Challenging goals motivate more than easy ones, and the kit suggests pairing an easy goal with a stretch goal.

  — [Nolte et al. 2025, citing its refs 25 and 59](https://arxiv.org/html/2008.08025v3)
- **Checkpoints.** The planning kit's example agendas use daily checkpoints, where teams present progress, problems and next steps and get feedback. — [Nolte et al. 2025](https://arxiv.org/html/2008.08025v3)
- **Ship early.** MLH (2014): encourage hackers to "launch early and often" and not to fear the demo "despite lack of polish". — [Gottfried, MLH blog, 2014](https://blog.mlh.com/how-to-judge-a-hackathon-finding-the-chosen-one-05-15-2014)
- **Coordination.**
  - Tauberer: in projects with 4 or more members, the leader should "coordinate, ensuring each team member has something to work on." — [hackathon.guide](https://hackathon.guide/)
  - Flash teams used role-based coordination. — [Pe-Than et al. 2022](https://doi.org/10.1080/07370024.2020.1760869)
- **Feature freeze.** Practitioner blogs suggest stopping new features about 4 hours before the deadline. My search found this only in blog and LinkedIn posts with no data behind it, for example [reskilll blog](https://blogs.reskilll.com/how-to-win-a-hackathon-15-tips-from-92000-team-registrations/). Treat it as folklore, not expert consensus.

### Inferences
- "Always have something demo-able" is implied by the judge and winner sources: one end-to-end path, and launching early. I found no organiser guide that states it as a rule.
- Integration risk shows up only indirectly. The many-technologies finding and the HackMIT remark about over-reaching suggest that each added component lowers the odds of a complete demo.

### Gaps
- I found no organiser or peer-reviewed source on integration practice (when to merge, interface contracts) or on team communication cadence within a single day.
- I found no controlled evidence for any feature-freeze timing.

## Q3. Judging: what judges reward, why good projects lose, demo, pitch and video structure, submission forms, submitting early

### Takeaway
- Judges usually spend only 2–4 minutes of demo per project.
- They reward a working, reproducible demo shown live, not slides.
- They want a one-sentence statement of what the thing does, a narrow and memorable core, and honesty when questioned (naming a known weakness helps).

Platforms require a short demo video that shows the product working. They warn against sped-up, phone-recorded or text-to-speech videos, and they recommend submitting early and updating until the deadline.

### Cited Findings
- **Time per project.**
  - MLH: about 4 minutes of judge time per project (≈2 min presentation and demo, 1 min questions and scoring, 1 min travel). At least 3 judges per project, combined by stack ranking. — [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)
  - ETHGlobal live judging: 4 minutes of demo plus 3 minutes of Q&A. An asynchronous first round passes "typically, only the top 20%". — [ETHGlobal](https://ethglobal.com/events/unite/info/details)
  - Demo-athons give each team "2-5 minutes on stage", and dry runs are recommended. — [Gottfried, MLH 2014](https://blog.mlh.com/how-to-judge-a-hackathon-finding-the-chosen-one-05-15-2014)
- **Demo over slides.**
  - MLH (2014): coach presenters to "Show, not Tell". Expo demos must "function in a reproducible way". Technical panels pick "technologically interesting" projects "regardless of polish". — [Gottfried, MLH 2014](https://blog.mlh.com/how-to-judge-a-hackathon-finding-the-chosen-one-05-15-2014)
  - A live demo beats a more ambitious project shown as slides "almost every time". Slides serve only as a fallback screenshot. Polish beyond clarity, framework choice and team credentials are not scored. — [Kurbaitaev, Jul 2026](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
  - The planning kit's common format is a brief introduction followed by a live demo. — [Nolte et al. 2025](https://arxiv.org/html/2008.08025v3)
- **Problem statement first.** Strong teams said what the product does in the first sentence. Weak teams opened with context and used up their time. — [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
- **Honesty under questions.**
  - Judges asked who the product is for, what was built during the event, and what breaks first at scale. Naming a known weakness "raised scores", and claiming nothing breaks "lose[s] credibility instantly". — [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
  - ETHGlobal's common Q&A prompts are "What inspired your project?", "What tools did you use, and why?" and "What challenges did you solve, and how?" — [ETHGlobal](https://ethglobal.com/events/unite/info/details)
- **Why good projects lose.** Seen across sources:
  - an unclear core ("three features and no center");
  - context before function;
  - a demo that does not run end to end;
  - running over time;
  - for research tracks, "people being confused on what to do", and judges and readers who "do NOT like reading!"

  — [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l); [Khoury News](https://www.khoury.northeastern.edu/khoury-undergrads-win-three-categories-at-prestigious-mit-hackathon); [Yixiong, LessWrong Nov 2024](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia)
- **Video.**
  - MLH: a 2-minute video; "Their video should be a demo of their hack, not a presentation". Teams should "put a lot of love and care into their submission". — [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)
  - ETHGlobal and Devfolio:
    - 2–4 minutes, rejected at upload outside that range;
    - no export below 720p, no speeding up, no music with on-screen text instead of narration, no phone recording, no text-to-speech;
    - backstory of 20 seconds at most, and no more than 4 bullets per slide.

    — [ETHGlobal](https://ethglobal.com/events/unite/info/details); [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1)
  - A judge recommends a "60-second screen capture of the working flow" as insurance against the wifi failing. — [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
- **Submission.**
  - Devfolio: "Submit early. You can update your project until the deadline"; "We recommend submitting even unfinished hacks." — [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1)
  - ETHGlobal: "Late submissions won't be accepted." — [ETHGlobal](https://ethglobal.com/events/unite/info/details)
  - MLH: code goes in as a public link, API keys removed, frameworks and AI use credited. MLH also runs a cheating check on winners before announcing them. — [MLH Rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon); [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)

### Inferences
- A good demo script fits about 2 minutes, opens with one sentence on what the thing does, runs one real end-to-end flow, and keeps a recorded fallback.
- Honesty about limits is rewarded in Q&A, not only in research tracks.
- "Submit early" here means a placeholder submission that is then updated. It does not mean finishing early.

### Gaps
- I could not read an official Devpost help or blog page on judging or submissions. Searches returned only third-party pages, and the Devpost project page cited in search results is user content.
- The Devpost-specific advice above therefore comes from MLH (which uses Devpost) and from comparable platforms (ETHGlobal, Devfolio).

## Q4. Research and AI-evals hackathons: what makes a strong entry

### Takeaway
Research sprints judge on contribution to the field, relevance to safety or impact, and rigour or reproducibility. Reproducibility means that judges can review the code.

Eval-specific guidance asks for:
- a single, realistic capability target;
- graded difficulty;
- the simplest robust scoring;
- reference points (floor, ceiling, human and random);
- uncertainty reporting;
- a replication script;
- a stated limitations section.

### Cited Findings
- **Apart Research criteria.**
  - Apart sprints usually use "a variation on the three criteria: 1) Topic advancement, 2) AI safety impact, and 3) quality / reproducibility". Its methodology question: "Is the project well-executed and is the code available so we can review it?" Kran also asks whether results generalise beyond the cases presented. Apart aims for "original pilot research papers that can stand on their own", with a report template given in advance. — [Kran, LessWrong comment, Nov 2024](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia)
  - Apart's AI × Biosecurity hackathon (April 2026) judged a "research MVP" (short write-up plus code and data) on novelty, impact, rigour and clarity of presentation, with 40+ judges. Seen via search summary only; the PDF was not opened. — [CyberBio26 paper 49](https://cyberbio26.ieee-security.org/resources/abstracts/cyberbio26-paper49.pdf)
  - In Apart's 2023 AI Testing Hackathon results, judges praised generality tests and the replication of prior papers, and criticised work that was "hard to generalize … without creating a new benchmark per task". — [Kran, LessWrong, Jan 2023](https://www.lesswrong.com/posts/kHt9e6hzTnxfm3Em3/results-from-the-ai-testing-hackathon)
- **The AISI evals bounty.**
  - Criteria: relevance, realism, difficulty, scoring, ease of implementation and novelty.
  - Advice:
    - "Keep the scoring as simple as possible so it is easy to interpret."
    - Avoid evals that are "trivially simple for frontier models" or that jump from 0% to 100%.
    - Measure one capability.
  - Mistakes: complex scoring, several capabilities at once, infeasible setups.

  — [TheManxLoiner, LessWrong, Dec 2024](https://www.lesswrong.com/posts/yYGHjmckNMnhhaAvK/how-to-make-evals-for-the-aisi-evals-bounty)
- **BetterBench (NeurIPS 2024), 46 best practices.** Among them:
  - "Including floors, ceilings, human performance levels, and random performance levels";
  - "reporting the statistical significance of results";
  - "A script should be available to replicate initial published results";
  - "a requirements file, a quick-start guide or demo code";
  - "discuss the limitations of their benchmark".

  14 of 24 benchmarks reported no significance or uncertainty, and 17 of 24 lacked easy replication scripts. — [Reuel et al. 2024](https://arxiv.org/abs/2411.12990)
- **Strong vs weak at a research track.** At a 2024 college AI-safety track, 6 of 16 submissions were "solid/relevant", and most were benchmarks or stress tests. The rest were "very noisy". — [Yixiong, LessWrong, Nov 2024](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia)

### Inferences
- For an eval entry, "baselines" in the hackathon sources means reference points (random, human, simple heuristic) that make a score meaningful. BetterBench supplies this explicitly, and the hackathon write-ups imply it through "rigor" and "difficulty".
- Honest limitations are explicitly requested in benchmark best practice (BetterBench), and rewarded in Q&A at general hackathons (Kurbaitaev).

### Gaps
- I found no METR- or AISI-run in-person eval hackathon with published judging guidance; the AISI bounty is an open call, not a time-boxed event.
- Apart's write-up template (an itch.io PDF) and its sprint pages were not retrieved.

## Q5. Peer-reviewed evidence on hackathon outcomes

### Takeaway
The largest quantitative study (Devpost data, CSCW 2020) found:
- Over a third of projects show some activity after the event, but only about 5% continue past 5 months.
- Short-term continuation is associated with technical preparation, the number of technologies used and winning one of a few prizes at a large event.
- Long-term continuation is associated with skill diversity, skill matching and an intent to widen reach.
- Team size and prior hackathon experience showed no strong link.

None of these studies measured what predicts winning.

### Cited Findings
- **Continuation rates.** "More than one third of all hackathon projects demonstrate some form of continuation activity … only about 5% of all projects are continued for more than 5 months." — [Nolte, Chounta & Herbsleb, CSCW 2020](https://doi.org/10.1145/3415216)
- **Short- and long-term predictors.**
  - Short-term continuation is "associated with technical preparation, number of technologies used in a project and winning a hackathon".
  - Long-term continuation is "predicated on skill diversity among team members, their technical capabilities in relationship to the technologies and their intention to expand the reach of a project".
  - "Intensive short-term activity" is associated "with a lower likelihood of long-term project continuation".

  — [CSCW 2020 abstract](https://par.nsf.gov/servlets/purl/10284449)
- **What the preparation link means.** Preparation was measured as commits to a GitHub repository before the hackathon. The authors read it as "a teams' focus on technical project aspects – such as setting up a working space … which may suggest a strong focus on the competitive aspect". — [CSCW 2020, §5.2](https://par.nsf.gov/servlets/purl/10284449)
- **No link with team size or experience.** There was no strong connection between continuation and team size (with little variance: teams were mostly 3–4) or prior hackathon participation. — [CSCW 2020, §5.2](https://par.nsf.gov/servlets/purl/10284449)
- **Code reuse.** In 22,183 Devpost projects, more technologies and more participants raised the probability that code was reused. Seen via search summary. — [Imam et al. 2022, *Empirical Software Engineering*](https://link.springer.com/content/pdf/10.1007/s10664-022-10201-x.pdf)
- **Corporate teams.** Familiarity shaped goal setting and coordination. — [Pe-Than et al. 2022](https://doi.org/10.1080/07370024.2020.1760869)
- **Goal clarity.** Clarity of goals is strongly related to participant satisfaction and to the quality of outcomes. — [Nolte et al. 2025, citing its ref 25](https://arxiv.org/html/2008.08025v3)

### Inferences
- The research supports preparing technically (setting up the workspace before the event) and matching the project to the team's existing skills. It does not directly support any particular judging tactic.
- The CSCW data is correlational, and the authors say they cannot establish causality.

### Gaps
- I found no peer-reviewed study of what predicts winning. A University of Tartu thesis on predicting winners from Devpost data exists but was not read ([dspace.ut.ee](https://dspace.ut.ee/bitstreams/e8f615eb-0c6f-46c2-84cb-ea5487fa81ac/download)).
- An informal blog analysis reports that larger teams won more often. It is not peer-reviewed and is not used here ([Medium](https://medium.com/@kanishktripathi/our-analysis-of-hackathon-projects-part-3-a94637c18b14)).

---

# PART 2: hackathon-playbook checked against Part 1

**Files checked:**
- `skills/hackathon-playbook/SKILL.md`
- `skills/hackathon-playbook/templates/gates.md`
- `skills/hackathon-playbook/templates/submission.md`

**What counts as a rule.** Every bullet, numbered item and red-flag row is one rule. In the templates, so is every table row and every bullet. SKILL.md's First-30-minutes item 4 bundles six separate instructions, so it is split into 4a–4f.

**Verdicts:**
- **agrees**: a cited source says something close to the rule.
- **partly agrees**: a source supports part of the rule, or says something adjacent to it.
- **conflicts**: a source recommends the opposite.
- **ours only**: no source found supports or contradicts the rule.

## Part 2a. Classification of every rule

### Takeaway
None of the 51 rules conflicts outright with an expert source.
- **6 agree.** All six concern working end to end early, following the rules, the hard deadline, a replication command, and removing secrets.
- **26 partly agree.** Usually the core idea is supported, but the specific mechanism, such as a written cut order or the 15-minute margin, is the skill's own.
- **19 are ours only.** These are mostly coordination and budget mechanics that no organiser, judge or researcher addresses.

There are four real tensions:
- "Submit 15 minutes early", where sources say to submit a draft early and keep updating it.
- The video opens on the problem, where judges say to open with what the thing does, and platforms say the video should be a demo, not a presentation.
- "Fewer repeats", against the advice to report uncertainty.
- Pre-event design review, against "from scratch" rules. Rule 1 guards this one.

### Cited Findings

**SKILL.md**

| # | Rule (short quote) | Verdict | Sources | Where the sources differ, they recommend |
|---|---|---|---|---|
| B1 | "Read the rules, including what may be prepared beforehand. Do only what they allow." | agrees | [MLH Rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon) ("You may not work on your project before the event"); [ETHGlobal](https://ethglobal.com/events/unite/info/details); [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1); [Nolte et al. 2025](https://arxiv.org/html/2008.08025v3) | — |
| B2 | "Read the brief and rubric and the sponsor's example problems; study past winners' entries." | partly agrees | [Nolte et al. 2025](https://arxiv.org/html/2008.08025v3) (criteria known in advance); [Kran, Nov 2024](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia) (teams prioritise by the criteria) | Reading the rubric is supported. No source found recommends studying past winners, so that part is ours only. A judge warns that the rubric does not separate winners; a clear one-line core and a working demo do ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)). |
| B3 | "Score candidate ideas on each judging criterion, feasibility and sponsor fit, then run `design-review` on the top one or two." | partly agrees | [Kran](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia); [ETHGlobal](https://ethglobal.com/events/unite/info/details) (partner-prize choice); [Tauberer](https://hackathon.guide/) ("about 25%" of goals get done); [Nolte et al., CSCW 2020](https://doi.org/10.1145/3415216) (skill matching) | Judge feasibility against the team's **existing** skills: skill matching ([CSCW 2020](https://par.nsf.gov/servlets/purl/10284449)), and "no comparative advantage in anything new" ([Yixiong](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia)). Check that the idea has a one-line identity ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)). At "from scratch" events, a pre-event design review of the actual project may count as working on it ([MLH Rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon)), and ETHGlobal requires spec and planning files to be included ([ETHGlobal](https://ethglobal.com/events/unite/info/details)). The `design-review` step itself is ours only. |
| B4 | "Write the kickoff questions, each with a fallback: exact deadline, submission format, credits, which models and who pays, who judges, whether a public project already does this." | partly agrees | [ETHGlobal](https://ethglobal.com/events/unite/info/details) ("Late submissions won't be accepted"; videos outside 2–4 min are rejected at upload); [Harrington, snippet only](https://learn.microsoft.com/en-us/archive/blogs/matt-harrington/tips-for-winning-hackathons) ("Know who the judges are"); Originality criterion ([ETHGlobal](https://ethglobal.com/events/unite/info/details), [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1)); "not a reskin of an existing AI tool" ([MLH Rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon)) | Also ask about the provenance rules: whether pre-existing code is allowed, how AI use must be disclosed, whether commit history is checked, and how many partner prizes a team may enter ([MLH](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon); [ETHGlobal](https://ethglobal.com/events/unite/info/details); [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1)). The questions on credits and models, and the fallbacks, are ours only. |
| F1 | "Settle the kickoff questions." | ours only | — (organisers are told to make requirements explicit before hacking starts, [Kran](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia); consistent with the rule, but not advice to participants) | — |
| F2 | "Roles and owners in `AGENTS.md`; one live `docs/status.md`." | partly agrees | [Pe-Than et al. 2022](https://doi.org/10.1080/07370024.2020.1760869) (flash teams used role-based coordination); [Tauberer](https://hackathon.guide/) (the leader ensures "each team member has something to work on"); [Khoury, Feb 2026](https://www.khoury.northeastern.edu/khoury-undergrads-win-three-categories-at-prestigious-mit-hackathon) ("technical talent … good pitchers") | Winners name a **presenter or pitcher** role explicitly. The skill's roles do not say who demos to the judges. The file names are ours only. |
| F3 | "If code is shared, the interface file is pushed by a set time, and nobody changes it without telling everyone." | ours only | — (no organiser or research source on integration practice; see Part 1 Q2 Gaps) | — |
| F4a | "gates with clock times and slip limits" | partly agrees | [Nolte et al. 2025](https://arxiv.org/html/2008.08025v3) (daily checkpoints where teams present progress, problems and next steps; organiser-run, at multi-day events) | Gates by clock time within a single day are ours only. |
| F4b | "the ordered cut list and the never-cut list" | partly agrees | [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l) ("cut scope until one end-to-end path runs"); [Khoury](https://www.khoury.northeastern.edu/khoury-undergrads-win-three-categories-at-prestigious-mit-hackathon) | Cutting scope is supported. Writing the order in advance is ours only. |
| F4c | "priority words (must, required-late, stretch)" | partly agrees | [Nolte et al. 2025](https://arxiv.org/html/2008.08025v3) (pair an easy goal with a stretch goal, citing its ref 59) | "required-late" is ours only. |
| F4d | "the final-sync time" | ours only | — | — |
| F4e | "the freeze about an hour before the deadline" | ours only | No organiser or research source gives a freeze time. A practitioner blog says ~4 hours ([reskilll](https://blogs.reskilll.com/how-to-win-a-hackathon-15-tips-from-92000-team-registrations/)), with no data behind it. | — |
| F4f | "submission 15 minutes early" | partly agrees | [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1) ("Submit early. You can update your project until the deadline"; "We recommend submitting even unfinished hacks"); [ETHGlobal](https://ethglobal.com/events/unite/info/details) ("Late submissions won't be accepted") | Create a draft submission, even unfinished, **well before** the deadline, and keep updating it. Fifteen minutes is a thin margin if an upload is rejected, for example a video outside 2–4 min or below 720p ([ETHGlobal](https://ethglobal.com/events/unite/info/details)). |
| D1 | "First gate: a walking skeleton, the real path end to end on the smallest input. Keep a demo-able state at every gate after it." | agrees | [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l) ("cut scope until one end-to-end path runs"); [Khoury](https://www.khoury.northeastern.edu/khoury-undergrads-win-three-categories-at-prestigious-mit-hackathon) ("a successful demo from top to bottom is so rare"); [Gottfried, MLH 2014](https://blog.mlh.com/how-to-judge-a-hackathon-finding-the-chosen-one-05-15-2014) ("launch early and often") | — |
| D2 | "Pilot the real path with real models or users before the freeze. Smoke tests passed while the real path crashed." | partly agrees | [Gottfried, MLH 2014](https://blog.mlh.com/how-to-judge-a-hackathon-finding-the-chosen-one-05-15-2014) (demos must "function in a reproducible way"; dry runs); [Khoury](https://www.khoury.northeastern.edu/khoury-undergrads-win-three-categories-at-prestigious-mit-hackathon) | Sources also call for a **timed dry run of the live demo itself**. Piloting with real models is ours only (and specific to evals). |
| D3 | "When behind, cut in the written order. Cut scope, never the freeze or the submission time." | partly agrees | Cut scope: [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l), [Khoury](https://www.khoury.northeastern.edu/khoury-undergrads-win-three-categories-at-prestigious-mit-hackathon). Fixed deadline: [ETHGlobal](https://ethglobal.com/events/unite/info/details), [MLH Rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon) ("You must stop development when submissions are due") | The written order, and protecting the freeze, are ours only. |
| D4 | "When work moves, update `docs/status.md` with the time and message the people affected." | ours only | Adjacent: organiser-run checkpoints ([Nolte et al. 2025](https://arxiv.org/html/2008.08025v3)); "people do NOT check slack/discord announcements" ([Yixiong](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia), said of organiser-to-hacker messages), which favours messaging people directly | — |
| D5 | "Shared services are not isolated by worktrees. Name every shared resource; only its owner tears it down." | ours only | — | — |
| D6 | "Once the musts are safe, spend spare credit where the result's realism is weakest." | ours only | Adjacent: AISI bounty judges scored "How realistic is your set-up" ([LessWrong, Dec 2024](https://www.lesswrong.com/posts/yYGHjmckNMnhhaAvK/how-to-make-evals-for-the-aisi-evals-bounty)), which supports realism as a criterion but not this spending rule | — |
| L1 | "Freeze names, paths and visibility before the last 90 minutes." | ours only | Adjacent: MLH requires a public code link in the submission ([MLH Rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon)) | — |
| L2 | "Write-up: the submission form's headings, each judging criterion mapped to its evidence." | partly agrees | [Kran](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia) (participants should know "exactly what report format they'll submit"); published criteria ([ETHGlobal](https://ethglobal.com/events/unite/info/details)) | Keep it short and lead with what the thing does: "people do NOT like reading!" ([Yixiong](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia)); strong teams state what the product does first ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)). The criterion-to-evidence map is ours only. |
| L3 | "Video: a timed script under the limit; record from it." | partly agrees | [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan) (a 2-min video); [ETHGlobal](https://ethglobal.com/events/unite/info/details), [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1) (2–4 min, rejected outside the range); [Gottfried 2014](https://blog.mlh.com/how-to-judge-a-hackathon-finding-the-chosen-one-05-15-2014) (dry runs) | The video should be "a demo of their hack, not a presentation" ([MLH](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)). It needs human narration, no speeding up, no phone recording and at least 720p ([ETHGlobal](https://ethglobal.com/events/unite/info/details)). Check the **minimum** length as well as the maximum. |
| L4 | "`pre-release-check` Part A on the write-up and script just before recording; Part B before the repo goes public." | partly agrees | Part B: "You should remove any API keys before sharing" ([MLH Rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon)) | Part A is ours only. |
| L5 | "Submit 15 minutes early." | partly agrees | as F4f | As F4f: a draft well before the deadline, updated until then. (This repeats F4f.) |
| RF1 | "We'll decide what to cut if we fall behind" → "Write the order now." | ours only | Cutting is supported ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)), but no source addresses deciding the order in advance | — |
| RF2 | "The smoke tests pass, so the pilot can wait" → "Every model crashed in the first real pilot." | partly agrees | Indirect: run one end-to-end path early ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)); reproducible demos and launching early ([Gottfried 2014](https://blog.mlh.com/how-to-judge-a-hackathon-finding-the-chosen-one-05-15-2014)) | The evidence cited in the row is our own case. |
| RF3 | "Everyone knows the plan; the brief is fine" → "Timestamp them." | ours only | — | — |
| RF4 | "We'll make the repo public at the end" → the rename and move needed every link rechecked. | ours only | Adjacent: a public link is required at submission ([MLH](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon)), but no source says to go public early | — |

**templates/gates.md**

| # | Rule (short quote) | Verdict | Sources | Where the sources differ, they recommend |
|---|---|---|---|---|
| G1 | "Deadline <HH:MM>; we submit by <HH:MM> (15 minutes early)." | partly agrees | as F4f | A draft well before the deadline, updated until then. |
| G2 | "Priority words: **must** … **required-late** … **stretch**." | partly agrees | [Nolte et al. 2025](https://arxiv.org/html/2008.08025v3) (stretch goals) | "required-late" is ours only. |
| G3 | Gate row: "G1 walking skeleton … the real path runs end to end on the smallest input … <cut to …>" | agrees | [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l); [Khoury](https://www.khoury.northeastern.edu/khoury-undergrads-win-three-categories-at-prestigious-mit-hackathon) | — |
| G4 | Gate row: "G2 pilot, then freeze … a pilot on the real path passes; tag `<freeze-tag>`" | partly agrees | as D2 | Add a timed dry run of the demo. The freeze tag is ours only. |
| G5 | Gate row: "G3 main run … <fewer repeats, not a later deadline>" | ours only | — | Caution: BetterBench found that 14 of 24 benchmarks ran no repeated evaluations and reported no significance or uncertainty ([Reuel et al. 2024](https://arxiv.org/abs/2411.12990)). For an eval entry, set the minimum number of repeats needed to report uncertainty **before** using this cut. |
| G6 | Gate row: "Final sync … everything on `main`" | ours only | — | — |
| G7 | "When a gate passes, append … 'Fired: …' or 'Did not fire: …', with the time." | ours only | — | — |
| G8 | "If behind, cut in this order" (numbered list) | partly agrees | as F4b | Pre-ordering is ours only. |
| G9 | Never cut: "<the validity tests>" | partly agrees | Apart's "quality / reproducibility" criterion and "Is the project well-executed and is the code available so we can review it?" ([Kran](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia)); [BetterBench](https://arxiv.org/abs/2411.12990) | Sources treat validity as evidence **shown to judges**: limitations, reference points, uncertainty. Internal tests alone are not enough; see Part 2b. |
| G10 | Never cut: "<the freeze>" | ours only | — | — |
| G11 | Never cut: "<the submission time>" | agrees | [ETHGlobal](https://ethglobal.com/events/unite/info/details) ("Late submissions won't be accepted"); [MLH Rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon) ("You must stop development when submissions are due") | — |
| G12 | Kill points: "<component> must work by <HH:MM>, or it is dropped" | partly agrees | Cut scope ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)); over-reach makes demos fail ([Khoury](https://www.khoury.northeastern.edu/khoury-undergrads-win-three-categories-at-prestigious-mit-hackathon)); teams using many technologies did not reach completion ([CSCW 2020](https://par.nsf.gov/servlets/purl/10284449), the authors' interpretation) | A kill time per component is ours only. |
| G13 | Budget: "Total stop: <$X> stops all optional spending, overriding the caps below." | ours only | — | — |
| G14 | Budget: "Caps … Every job has a timeout; teardown after each session" | ours only | — | — |

**templates/submission.md**

| # | Rule (short quote) | Verdict | Sources | Where the sources differ, they recommend |
|---|---|---|---|---|
| T1 | Form fields table: "Field \| Limit \| Draft \| Checked by" | partly agrees | MLH: "put a lot of love and care into their submission" ([Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)); ETHGlobal: choose partner prizes carefully, since it is "the only way for partners to assess your project" ([ETHGlobal](https://ethglobal.com/events/unite/info/details)) | Add the partner-prize or track selections as fields. "Checked by" is ours only. |
| T2 | "Judging criteria → evidence" table | partly agrees | [Kran](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia); [ETHGlobal](https://ethglobal.com/events/unite/info/details) and [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1) criteria | The rubric does not separate winners; clarity and a single centre do ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)). |
| T3 | "Use the form's headings, in its order. Every number points to the file that produced it." | partly agrees | Headings: report template known in advance ([Kran](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia)). Numbers to files: "A script should be available to replicate initial published results" ([BetterBench](https://arxiv.org/abs/2411.12990)) | Close in spirit for research entries. Linking every number to a file is our own, stricter form. |
| T4 | Video table opens "0:00–0:15 \| <problem> \| <one sentence>" | partly agrees | ETHGlobal: backstory of 20 s at most ([ETHGlobal](https://ethglobal.com/events/unite/info/details)), which is consistent | The first line should say **what the thing does**, then show it working. Weaker teams "opened with context" ([Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)), and the video should be "a demo of their hack, not a presentation" ([MLH](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)). |
| T5 | "Record at <HH:MM>, after `pre-release-check` Part A on this script." | ours only | — | — |
| T6 | Repo: "Public, final name, links rechecked after the last move" | partly agrees | Public code link required ([MLH Rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon)) | Rechecking links is ours only. |
| T7 | Repo: "One-command rerun in the README, and what it does not cover" | agrees | [BetterBench](https://arxiv.org/abs/2411.12990) ("A script should be available to replicate initial published results"; "a requirements file, a quick-start guide"; "discuss the limitations"); [Kran](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia) ("the code is available so we can review it") | — |
| T8 | Repo: "Secrets and personal-details scan done" | agrees (secrets) | "You should remove any API keys before sharing" ([MLH Rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon)) | The personal-details part is ours only. |
| T9 | Repo: "Licence" | ours only | — | — |

**Tally (51 rules):**

| File | Rules | Agrees | Partly agrees | Ours only | Conflicts |
|---|---|---|---|---|---|
| SKILL.md | 28 | 2 | 15 | 11 | 0 |
| gates.md | 14 | 2 | 6 | 6 | 0 |
| submission.md | 9 | 2 | 5 | 2 | 0 |
| **Total** | **51** | **6** | **26** | **19** | **0** |

"Submit 15 minutes early" appears three times (F4f, L5, G1).

### Inferences
- **Strongest part: scope control.** The walking skeleton, staying demo-able and cutting scope are the advice judges and winners repeat most (Kurbaitaev, HackMIT winners, MLH 2014).
- **Most idiosyncratic part: coordination and budget mechanics.** These are the status doc, the interface file, the shared-resource owner, the fired/did-not-fire log, budget stops and timeouts. No source contradicts them; experts simply do not write about them. They come from the team's own cases. They suit a team running AI agents and paid compute, but they are not "expert-aligned" in any cited sense.
- **The main omission is live judging.** At MLH and ETHGlobal events the main channel is a live demo to judges: about 2 minutes plus Q&A at MLH, 4 + 3 minutes at ETHGlobal. The skill covers the written submission and the video in detail, but has no rule on the live demo script, rehearsal, a recorded fallback or Q&A.
- **Two timing rules rest on no external evidence:** the freeze "about an hour" before the deadline, and freezing names 90 minutes before. Neither is contradicted. Calling them house rules would be more honest than presenting them as best practice.
- **The template's "fewer repeats" fallback** can quietly remove the uncertainty reporting that benchmark-quality guidance treats as essential and commonly missing.

### Gaps
- `references/cases.md` and the companion skills (`project-playbook`, `design-review`, `pre-release-check`) were out of scope and not read. Some "missing" practices below, such as limitations or a secrets scan, may already be covered there.
- Verdicts that rest on the Harrington page, the CyberBio26 PDF or Imam et al. come from search snippets, not full reads. Those sources were used only as secondary support.

## Part 2b. Recommended practices the skill is missing

### Takeaway
Seven of the gaps cost a small team little: a short live-demo script with Q&A preparation, a timed dry run, a recorded fallback, video rules, provenance and commit hygiene, an early draft submission, and a one-line identity for the idea. Each is a bullet or a template row. Research and eval entries would also benefit from adding reference baselines, uncertainty and limitations to the criterion-to-evidence table. That costs analysis time, but it is what research judges score.

### Cited Findings

| # | Missing practice | Source(s) | Would it make the skill heavier for a small team? |
|---|---|---|---|
| M1 | **Live demo script for judges.** Fit it to about 2 minutes. The first sentence says what the thing does. Run one real flow. Prepare answers to "who is it for", "what did you build during the event", "what breaks first", and name a known weakness. | [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan) (≈2 min demo + 1 min Q&A, ≥3 judges); [ETHGlobal](https://ethglobal.com/events/unite/info/details) (4 min + 3 min Q&A; standard questions); [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l) (naming a weakness "raised scores") | Light: one bullet in "The last stretch" plus a short table in `submission.md`. |
| M2 | **Timed dry run** of the demo, ideally to someone outside the team. | [Gottfried, MLH 2014](https://blog.mlh.com/how-to-judge-a-hackathon-finding-the-chosen-one-05-15-2014) ("dry runs so presenters understand the time limit") | Light: 5–10 minutes. Could be the G2 pilot's companion. |
| M3 | **Recorded fallback** of the working flow, in case the live demo or the wifi fails. | [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l) ("60-second screen capture of the working flow") | Light: the submission video often serves. |
| M4 | **Video rules.** A demo, not a presentation. Human narration. No speed-up. At least 720p. No phone recording. Within both the minimum and maximum length (uploads outside it are rejected). | [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan); [ETHGlobal](https://ethglobal.com/events/unite/info/details); [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1) | Light: one checklist line in `submission.md`. Specs vary by event, so phrase it as "check the event's video rules". |
| M5 | **Provenance hygiene.** Commit small and often from the start. Clearly separate new from reused work. List frameworks. Declare AI use, including spec, prompt and planning files where required. Expect a cheating check and the question "what did you build here?" | [MLH Rules](https://guide.mlh.com/general-information/judging-and-submissions/rules-for-your-hackathon) (AI use must be stated or the team is disqualified; frameworks listed); [ETHGlobal](https://ethglobal.com/events/unite/info/details) ("large single commits or missing histories may be disqualified"; include spec files); [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1); [MLH Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan) (cheating check on winners) | Light to moderate: a kickoff question plus a repo checkbox. It matters most for an agent-heavy team that prepares designs before the event (rule B3). |
| M6 | **Create the submission early and keep updating it**, instead of a single submission 15 minutes before the deadline. | [Devfolio](https://guide.devfolio.co/docs/guide/participating-in-hackathons/judging-1) ("Submit early. You can update your project until the deadline"; "submitting even unfinished hacks") | Lighter, not heavier: it replaces one rule. Keep the 15-minute final-update margin. |
| M7 | **A one-line identity and a single centre** for the idea, protected through every cut. | [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l) ("three features and no center" do not survive the panel) | Light: one more column when scoring ideas (B3). |
| M8 | **Match the idea to the team's existing skills.** Do not learn a new stack at the event. | [Nolte et al., CSCW 2020](https://par.nsf.gov/servlets/purl/10284449) (skill matching, measured on continuation, not winning); [Yixiong](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia) ("no comparative advantage in anything new") | Light: a feasibility sub-criterion in B3. |
| M9 | **For research and eval entries: show validity to judges.** Report reference points (floor, ceiling, random, human or heuristic baselines), uncertainty or significance, a limitations section, and whether results generalise beyond the cases shown. | [BetterBench](https://arxiv.org/abs/2411.12990) (floors, ceilings, human and random levels; significance; limitations); [Kran](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia) (generalisation; quality and reproducibility); [AISI bounty](https://www.lesswrong.com/posts/yYGHjmckNMnhhaAvK/how-to-make-evals-for-the-aisi-evals-bounty) (graded difficulty; simple scoring) | Moderate: it costs analysis time, but expressed as rows in the criterion-to-evidence table it adds no process. Applies only to research tracks. |
| M10 | **Keep the write-up short and lead with the result.** | [Yixiong](https://www.lesswrong.com/posts/snoXK5yhG4uaCjjmA/college-technical-ai-safety-hackathon-retrospective-georgia) ("people do NOT like reading!"); [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l) | Light: one line in the write-up section. |
| M11 | **Choose partner or track prizes deliberately** (often capped, for example at 3), because that choice is how sponsors find the project. | [ETHGlobal](https://ethglobal.com/events/unite/info/details) | Light: a field in `submission.md`. Partly covered by "sponsor fit" in B3. |
| M12 | **Technical preparation where the rules allow it:** accounts, credits, environment that "can be spun up in less than 20 minutes". | [Tauberer](https://hackathon.guide/); [Nolte et al., CSCW 2020](https://par.nsf.gov/servlets/purl/10284449) (pre-event commits associated with short-term continuation); [Nolte et al. 2025](https://arxiv.org/html/2008.08025v3) (pre-event trainings and credits) | Light: partly implied by the kickoff questions on credits and models; one explicit bullet would cover it. |
| M13 | *(Optional, only if the team wants the project to continue after the event.)* Long-term continuation is associated with skill diversity and an intent to widen reach. Intensive short-term polishing is associated with **lower** long-term continuation. | [Nolte et al., CSCW 2020](https://doi.org/10.1145/3415216) | Heavier and outside the goal of winning; better placed in `project-playbook` than here. |

### Inferences
- Adding M1–M4, M6, M7 and M10 would cost the skill about 6–8 lines and two template rows. They close the largest gap against expert guidance, which is live judging and presentation, without adding process.
- M5 is the most consequential omission for this team. The skill encourages substantial pre-event design work (B3) and heavy AI-agent use. Several events now disqualify entries over undeclared AI use, missing spec files or single-commit histories.
- M9 overlaps the "validity tests" never-cut item, but moves validity from internal tests to evidence that judges can see. That matches how research-sprint judges score.

### Gaps
- I found no source that evaluates the coordination mechanics the skill relies on most (gates, status files, interface contracts), so they can be neither confirmed nor refuted against expert guidance.
- There is no peer-reviewed evidence on what predicts winning, so every "judges reward" claim rests on organiser guides and judge or winner accounts, not on controlled data.
