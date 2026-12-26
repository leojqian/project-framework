# project-framework

A Claude Code plugin with a playbook for starting and running projects well. It covers independent design review,
a docs change log, decision rules set in advance, a fact-check before release, and a retro that feeds lessons
back. Add-ons cover hackathons and research or benchmark work.

It is distilled from [CapacityBench](https://github.com/leojqian/CapacityBench), which won the Systems track at
the Cornell Frontier AI Evals Hackathon (2026-12-05), and from its follow-up research. That is one project, so
rules backed only by it are tagged "(one project)" until an expert source backs them or a later project shows they
prevented a failure. Not every such rule is tagged yet: the 56 rules with no outside source are listed in
`docs/research/2026-12-25-expert-alignment/notes/`. The evidence behind every rule is in each skill's
`references/cases.md`.

## Install

```
/plugin marketplace add leojqian/project-framework
/plugin install project-framework@project-framework
```

From a shell: `claude plugin marketplace add leojqian/project-framework`, then
`claude plugin install project-framework@project-framework`.

Recommended alongside it: [superpowers](https://github.com/obra/superpowers). The skills point to its
brainstorming, planning, worktree and verification skills rather than repeating them. Each pointer has a one-line
fallback, so every skill also works without it.

## Skills

| Skill | Use it for |
|---|---|
| `project-playbook` | **Start here** for a new project or phase: sizing, steps, kickoff files, working rules |
| `design-review` | Independent, clean-context review of an idea or design, at kickoff and at each design change |
| `pre-release-check` | Before anything goes out: claims checked against their sources; a one-command rerun on a clean machine; a secrets scan |
| `project-retro` | At the end of a project or phase: lessons with evidence, turned into rule changes here |
| `hackathon-playbook` | Time-boxed, judged events: gates, cut list, team status, pilot, submission |
| `benchmark-design` | Evals and benchmarks: construct, ground truth, splits, baselines, robustness, harness |
| `pre-freeze-audit` | Before a scored run: preregistration, statistics, methodology audit |

In a session they are namespaced, for example `project-framework:project-playbook`. To start one, see
[STARTING-A-NEW-PROJECT.md](STARTING-A-NEW-PROJECT.md).

## How it is organised

- Each `SKILL.md` holds short rules with one-line reasons, aiming at about 500 words. At v0.1 they run 508 to
  614 words; detail moves to `references/` rather than growing them.
- Long worked cases and numbers go in that skill's `references/cases.md`, dated and sourced.
- Templates that a skill writes into a new project live in its `templates/`.
- The framework keeps its own decision log in [docs/decisions.md](docs/decisions.md) and its research rounds in
  [docs/research/](docs/research/README.md).

## Adding a lesson

At the end of a project, `project-retro` turns lessons into changes here. A new lesson becomes one rule line in
the right `SKILL.md` plus a dated case; a rule that did not help is softened or deleted. Long stories never go in
`SKILL.md`. The steps are in
[skills/project-retro/references/how-to-add-a-lesson.md](skills/project-retro/references/how-to-add-a-lesson.md).
Bump the version in `.claude-plugin/plugin.json` and `marketplace.json` with each change, and tag the merged
release `vX.Y.Z`: the `AGENTS.md` template links to the tag.

Skills and rules change only when the owner points out a problem or approves a proposed change. Claude proposes
changes and does not make them on its own, even after a retro or a failing eval.

## Licence

MIT.
