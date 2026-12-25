# Release checklist

Tick each item with the command that showed it, in the PR or release notes. An item not run is listed as not run.

## Rerun
- [ ] `bash scripts/reproduce.sh` from a fresh clone prints its success line. Record the time it took.
- [ ] The same in a clean container or on another OS, for example
      `docker run --rm -v "$PWD":/w -w /w python:3.11 bash scripts/reproduce.sh`.
- [ ] Install from the lock file, not from loose version ranges.
- [ ] The README states what reproduces byte for byte, what only in distribution, and what needs keys or paid
      resources.

## Secrets and personal details
- [ ] Scan the tree and the history, for example `gitleaks detect --source . --log-opts="--all"`, or
      `git log -p --all | grep -nE '(sk-|api[_-]?key|token|BEGIN [A-Z ]*PRIVATE KEY)'`.
- [ ] Grep for emails, absolute home paths (`/Users/`, `/home/`) and teammates' names.
- [ ] Logs and result files committed for reproducibility are scanned too.

## Names, paths, links
- [ ] Repo name, visibility and folder layout settled before the last stretch, not during it.
- [ ] After any rename or move, every link checked (a script that lists links and tests each path or URL).
- [ ] Clone commands and badges point at the final repo name.

## Contents
- [ ] Licence file.
- [ ] For a dataset or benchmark: datasheet, licence of each source, metadata, canary string, and whether the
      held-out split is private (`benchmark-design`).
- [ ] Commands whose defaults overwrite frozen files refuse without `--force`.
- [ ] Frozen files listed by name, with their hashes and the tag.
