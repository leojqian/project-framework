# Release checklist

Tick each item with the command that showed it, in the PR or release notes. An item not run is listed as not run.
Starred items (★) are the minimum for a small project; run all of them for a paper, a benchmark or a submission.

## Rerun
- [ ] ★ `bash scripts/reproduce.sh` from a fresh clone prints its success line. Record how long it took.
- [ ] ★ The same from a fresh clone in a clean container, with the base image pinned to a patch version, so no
      untracked local file can leak in. For example:
      `docker run --rm python:3.11.12 bash -c 'git clone <repo URL> /w && cd /w && bash scripts/reproduce.sh'`
      (for an unpushed repo: `git clone . "$(mktemp -d)/w"` first, and mount only that clone).
- [ ] ★ Install from a lock file with exact versions (and hashes where the tool supports them), not loose ranges.
      Pin the interpreter version too.
- [ ] The README has a table mapping each claim (table, figure, headline number) to the command that produces it.
- [ ] The README states what reproduces byte for byte, what only within a tolerance (floating point across
      platforms), what only in distribution (model samples), and what needs keys or paid resources.
- [ ] Stochastic results: the spread over runs is reported, and the prompts and raw outputs are released.
- [ ] A paper's release is archived with a DOI (for example Zenodo's GitHub integration).

## Secrets and personal details
- [ ] ★ Scan the whole history and the working tree: `gitleaks git -v .` and `gitleaks dir -v .` (gitleaks 8.19 or
      later; older versions use `gitleaks detect`). A grep is not a second scanner.
- [ ] ★ If a key is found: revoke or rotate it first, then remove it from history (`git filter-repo`) or republish
      without the history. Removing it from history does not make a published key safe.
- [ ] Turn on the host's secret scanning and push protection, and a pre-commit secret hook, from the start.
- [ ] ★ Grep for emails, absolute home paths and teammates' names.
- [ ] Logs and result files committed for reproducibility are scanned too.

## Names, paths, links (one project)
- [ ] Repo name, visibility and folder layout settled before the last stretch, not during it.
- [ ] After any rename or move, every link checked (a script that lists links and tests each path or URL).
- [ ] Clone commands and badges point at the final repo name.

## Contents
- [ ] ★ Licence file (choosealicense.com). Without one, nobody may reuse the code.
- [ ] For a dataset or benchmark: datasheet, licence of each source, metadata (Croissant with its responsible-AI
      fields), canary string, and whether the held-out split is private (`benchmark-design`).
- [ ] Commands whose defaults overwrite frozen files refuse without `--force` (one project).
- [ ] Frozen files listed by name, with their hashes and the tag.
