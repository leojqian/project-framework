---
name: design-review
description: Use when a project idea, proposal, scope or design has been stated and nothing has been built on it yet, when choosing between candidate ideas, when a design changes (a new target, data source, metric, model or scope), or when the user asks whether an idea is good, novel, feasible or worth building. Use before brainstorming approaches or writing a plan for a new project or phase.
---

# Design review

An author cannot see their own assumptions. Get independent opinions on the idea and its scope before building,
and again whenever the design changes. The cases are in `references/cases.md`.

`superpowers:brainstorming`'s builder check asks whether a design can be built. This review asks whether the
idea and scope are worth building. Run both. Skip this review when the work is small and the solution is
obvious, and say so.

## The review
1. **Write the proposal as one paragraph,** with the appetite (how much time or money it is worth), what it will
   not do, how success will be judged, and the point at which you would stop. Add the constraints and, if the
   work is judged or sold, the brief or rubric.
2. **Brief 2–3 reviewers in clean contexts** (one project; fresh subagents, or people who have not heard your pitch). Give
   each the proposal only: never your conclusion, your preferred answer or your worries, or they will confirm
   them. Give each a different seat: the person who will use or judge it, a domain expert, a methodologist.
   When the stakes are high, make one reviewer a person or a different model, so the reviewers do not share one
   blind spot. The brief is in `references/reviewer-brief.md`.
3. **Ask each for:**
   - a premortem: it is a year later and the project failed; every reason why;
   - the weakest assumption, and what would make the results meaningless;
   - the closest prior work, and what is actually new;
   - the inputs the conclusions rest on, and how to measure them early;
   - what to cut or narrow;
   - for judged work: how a judge from the sponsor would read it.
4. **Scan prior art** for anything that claims novelty: `anthropic-skills:deep-research` (without it: search
   papers, preprints and repos directly). Read the closest competitors in full, not their abstracts. State the
   search's date and blind spots with the novelty claim.
5. **Reconcile.** Every finding is addressed, though not every one is accepted: accept, reject or defer, each with
   a one-line reason, in `docs/decisions.md`. Show the owner the rejected and deferred findings as well as the
   changes, so the author is not the only judge of their own idea.
6. **Schedule the inputs.** Each input the conclusions rest on gets a measurement, as a gate in the plan, before
   anything that depends on it is frozen.

## When to run it again
- The design changes: a new target, data source, metric, model or scope.
- Before each expansion of the claim (a paper, a new venue, a v2).
- The appetite runs out and the work is being reshaped.

## Red flags
| Thought | Reality |
|---|---|
| "I'll give the reviewer my analysis so it's efficient" | It will confirm your analysis. Give it the proposal. |
| "One reviewer is enough" | Reviewers in different seats find different holes. |
| "The idea is obviously fine; review the plan instead" | The costliest assumption (a synthetic input) was in the idea and went unchallenged until after the freeze. |
| "I'll reject that finding; it's wrong" | Fine, with a reason the owner can see. |
