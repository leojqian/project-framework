# How to add a lesson to project-framework

0. **Get the owner's approval first.** A skill, rule or template changes only when the owner pointed out the
   problem or approved the proposed change. Until then it is a proposal; edit nothing. Once approved, edit in a
   clone of https://github.com/leojqian/project-framework, on a branch, never in the installed plugin's folder:
   that is a cache, and `claude plugin update` overwrites it.
1. **Find the skill** whose moment the lesson belongs to: kickoff and working rules (`project-playbook`), idea and
   scope (`design-review`), anything going out (`pre-release-check`), the end (`project-retro`), a time-boxed
   event (`hackathon-playbook`), benchmark or eval design (`benchmark-design`), before a freeze
   (`pre-freeze-audit`).
2. **Write one rule line** in that skill's `SKILL.md`, with a one-line reason. If the skill would pass about 500
   words, move detail to a reference file instead of growing `SKILL.md`.
3. **Add a dated case** to that skill's `references/cases.md`: date, what happened, the exact numbers, the source
   (a public file and section, or "<project> team retro, <date>").
4. **Tag the evidence:** "(one project)" if only one project backs it. Remove the tag when a cited expert source
   backs it, or a later retro finds evidence that the rule prevented a failure (step 6). A second success alone
   does not show the rule caused it.
5. **If the lesson contradicts a rule,** change or delete the rule; do not keep both (one project). Before
   deleting, name the failure the rule guards against.
6. **At the next retro,** check whether this change was made and whether it helped, and record the answer in the
   same case entry.
7. **If it changes a working rule,** update the snapshot in `skills/project-playbook/templates/AGENTS.md` and bump
   its version line. Existing projects keep their own snapshot.
8. **Log it** in the framework's `docs/decisions.md`.
9. **Bump** the version in `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json`, so
   `claude plugin update` picks it up. After the PR merges, tag it (`git tag vX.Y.Z && git push origin vX.Y.Z`):
   the `AGENTS.md` template links to that tag.
10. **Keep the repo public-safe:** roles, not names; no emails, local paths or keys.
11. **Open a PR.**
