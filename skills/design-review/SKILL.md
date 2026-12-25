---
name: design-review
description: Use when a project idea, proposal, scope or design has been stated and nothing has been built on it yet, when choosing between candidate ideas, when a design changes (a new target, data source, metric, model or scope), or when the user asks whether an idea is good, novel, feasible or worth building. Use before brainstorming approaches or writing a plan for a new project or phase.
---

# Design review

An author cannot see their own assumptions. Get independent opinions on the idea and its scope before building,
and again whenever the design changes. The cases are in `references/cases.md`.

`superpowers:brainstorming`'s builder check asks whether a design can be built. This review asks whether the
idea and scope are worth building. Run both.

## The review
1. **Write the proposal as one paragraph**, plus the constraints (deadline, budget, team) and, if the work is
   judged or sold, the brief or rubric.
2. **Brief 2–3 reviewers in clean contexts** (fresh subagents, or people who have not heard your pitch). Give
   each the proposal only: never your conclusion, your preferred answer or your worries, or they will confirm
   them. Give each a different seat: the person who will use or judge it, a domain expert, a methodologist.
   The brief is in `references/reviewer-brief.md`.
3. **Ask each for:**
   - the weakest assumption;
   - what would make the results meaningless;
   - the closest prior work, and what is actually new;
   - the inputs the conclusions rest on, and how to measure them early;
   - what to cut or merge;
   - for judged work: how a judge from the sponsor would read it.
4. **Scan prior art** for anything that claims novelty: `anthropic-skills:deep-research` (without it: search
   papers, preprints and repos directly). Read the closest competitors in full, not their abstracts. State the
   search's blind spots and its date with the novelty claim.
5. **Reconcile.** For each finding: accept, reject or defer, with a one-line reason, in `docs/decisions.md`.
   Tell the owner about any change to scope or the main claim.
6. **Schedule the inputs.** Each input the conclusions rest on gets a measurement before anything that depends
   on it is frozen, as a gate in the plan.

## When to run it again
- The design changes: a new target, data source, metric, model or scope.
- Before each expansion of the claim (a paper, a new venue, a v2).
- A reviewer's finding was deferred and its trigger arrived.

## Red flags
| Thought | Reality |
|---|---|
| "I'll give the reviewer my analysis so it's efficient" | It will confirm your analysis. Give it the proposal. |
| "One reviewer is enough" | Reviewers in different seats find different holes. |
| "The idea is obviously fine; review the plan instead" | The costliest assumption (a synthetic input) was in the idea and went unchallenged until after the freeze. |
| "No time for a review at a hackathon" | A review of one paragraph takes minutes and produced five design changes. |
