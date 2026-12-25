# Decision rules set in advance

Under time pressure, people argue about what to do instead of doing it. A rule written before the data arrives
fires mechanically and cannot be tuned to the result.

## Format
One table, in `docs/gates.md` for a hackathon or `docs/decisions.md` otherwise:

| Gate or trigger | When | Condition | Action |
|---|---|---|---|
| G1 | 14:45 | the core path does not run end to end | cut to the small grid and say so in the write-up |

When the gate passes, append the outcome to its row: "Fired: …" or "Did not fire: …", with the time.

## Kinds of rule
- **Gates with clock times and a slip limit.** "Freeze at 15:45, slipping to 16:20 at the latest."
- **Cut list, in order, plus a never-cut list and a won't-do list.** Decide before the build what goes first
  when you are behind, what never goes ("never cut the validity tests or the freeze"), and what is out of scope
  this time. Keep the must-haves to about 60% of the available time.
- **Kill or timebox points.** "The second model must be serving by 16:15, or it is dropped."
- **Degrade rules.** "A run launched after 16:00 uses 2 epochs, after 16:20 uses 1." Cut scope, not the deadline.
- **Budget stop.** A total cap that stops all optional spending and overrides the per-activity caps, set well
  below the real limit because cloud budgets only alert and billing data lags by hours. Automate the stop where
  the provider allows it. Put a startup limit and a timeout on every paid job.
- **Priority words.** must (before the freeze), required-late (after the main run starts), stretch. Each one is
  tied to a gate.

## Writing them
- Conditions are observable and numeric: a measured value against a threshold, or a clock time.
- Write them before the data they depend on exists. Deviating is allowed if it is logged openly: the amendment,
  its time and why.
- A selection rule never uses the scores of the models or variants being compared. Choose by baseline
  difficulty or a pre-set criterion.
- A claim whose only test is a stretch task gets narrowed before the freeze. Left "pending", it becomes the
  first objection a reviewer raises.
- When a rule leaves a gap ("swap the loosest tasks", no count given), decide, write `Ruling: <what> — <why>`,
  and carry on.
