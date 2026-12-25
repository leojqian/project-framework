# Gates and cuts (<event>, <date>)

Deadline <HH:MM>; we submit by <HH:MM> (15 minutes early). All times local.
Priority words: **must** (before the freeze), **required-late** (after the main run starts), **stretch**.

## Gates
| Gate | Time | Slip limit | Must be true | If not |
|---|---|---|---|---|
| G1 walking skeleton | <HH:MM> | <HH:MM> | the real path runs end to end on the smallest input | <cut to …> |
| G2 pilot, then freeze | <HH:MM> | <HH:MM> | a pilot on the real path passes; tag `<freeze-tag>` | <rule> |
| G3 main run | <HH:MM> | <HH:MM> | main run launched | <fewer repeats (still enough to report uncertainty), not a later deadline> |
| Final sync | <HH:MM> | none | everything on `main` | — |

When a gate passes, append to its row: "Fired: …" or "Did not fire: …", with the time.

## If behind, cut in this order
1. <stretch item>
2. <reduce item to …>
3. <…>

## Never cut
- <the validity tests>
- <the freeze>
- <the submission time>

## Won't do this time
- <out of scope for this event>

Must-haves should fit in about 60% of the building time.

## Kill points
- <"<component> must work by <HH:MM>, or it is dropped">

## Budget
- Total stop: <$X> stops all optional spending, overriding the caps below.
- Caps: <activity: $Y>. Every job has a timeout; teardown after each session: `<command>`.
