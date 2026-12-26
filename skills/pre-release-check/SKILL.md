---
name: pre-release-check
description: Use when drafting or revising anything other people will read or run - a results section, README, write-up, paper, blog post, slides, video script, submission form or release notes - and before making a repo public, tagging a release or submitting; also when the user asks whether a project is reproducible, ready to share or safe to publish.
---

# Pre-release check

Two passes before anything goes out: the claims are true as worded, and someone else can rerun the work. The
author's own read does not count for the first. The cases are in `references/cases.md`.

| Going out | Do |
|---|---|
| Any text with claims or numbers | Part A |
| A repo going public, a release, a submission | Parts A and B |
| A video or live demo | Part A on the script, just before recording |

## Part A: claims
1. **A second reader** (a fresh subagent or a teammate who did not write it) checks the text, given the source
   files and `references/overclaim-patterns.md`. Schedule it: a step in the plan with a time, not a hope.
2. **Every number against the file or command that produced it.** One named script produces every reported
   number; a number computed by hand says so.
3. **Every qualifier kept:** sample size, interval, "in simulation", "under the stated model", which subset.
4. **Every number labelled by status:** confirmatory (pre-registered) or exploratory (added after the freeze,
   post hoc, a consistency check, a probe).
5. **Overclaim patterns** (`references/overclaim-patterns.md`): "validated" for a consistency check; a rounded or
   misremembered threshold; "does not survive" for an underpowered null; "every" or "before any" when there was
   an exception.
6. **Fix the claim everywhere it appears:** write-up, README, spec, slides. An overclaim fixed in one file
   survives in the others.

## Part B: release
1. **One command reruns it** (`templates/reproduce.sh`): it prints PASS or FAIL per step, stops at the first
   failure, and needs no keys. The README maps each claim to the command that produces it.
2. **Run it from a fresh clone on a clean machine** of another OS or a container, not only the author's
   machine. Say what ran there and what did not.
3. **Say what reproduces exactly and what only in distribution.** For model outputs and other stochastic
   results, report the spread over runs and release the prompts and outputs.
4. **Pin dependencies** with a lock file.
5. **Scan for secrets and personal details** before going public: files, logs and the whole git history. If a
   key turns up, revoke it first; rewriting history comes after and does not make it safe.
6. **Freeze names, paths and visibility early.** After any rename or move, recheck every link (one project).
7. **A licence**, for a dataset its datasheet (`benchmark-design`), and for a paper an archived release with a
   DOI.
8. **Guard destructive defaults:** a command whose default overwrites a frozen file refuses without `--force`
   (one project).

The full list, with commands, is in `references/release-checklist.md`; for a small project, run its starred
items.

## Red flags
| Thought | Reality |
|---|---|
| "I wrote it carefully; no second reader needed" | Every overclaim in the cases was written carefully and caught by someone else. |
| "It reproduces on my machine" | That is one machine. Floating-point results can differ by platform. |
| "The fact-check can wait until after the video" | The video is the thing judges and readers quote. |
