---
name: write-decision-record
description: Write a one-page memo that records a choice between options, the reasoning behind it, and what would justify reversing it. Use when the user says "help me decide between", "write this up as a decision", "which option should we pick", "I need to justify this choice", "document why we chose X", "decision record", or is weighing two or more approaches and wants the reasoning captured rather than lost in conversation.
---

# Write a Decision Record

Produce a short written record of a decision: the options considered, the choice made, and the conditions under which it should be revisited.

## Why this exists

Decisions made in conversation are forgotten within weeks, and the reasoning goes first. Three months later someone asks why the project uses one approach rather than another, and nobody can reconstruct it, so the argument runs again from the start. A memo costs fifteen minutes and settles that question permanently.

## Process

**1. Establish the decision.** Get it into a single sentence starting with a verb: *"Choose the database for the customer records service."* If the user's framing contains two decisions, split them and write two memos. A memo covering multiple choices cannot be reversed cleanly later.

**2. Establish who decides and by when.** Ask if it is not obvious. A memo with no owner is a discussion document.

**3. Draw out the constraints before the options.** What is fixed — budget, deadline, existing systems, team skills, compliance obligations? Constraints usually eliminate more options than analysis does, and doing this first prevents a long comparison of things that were never viable.

**4. Lay out two to four real options.** Every option must be one someone would actually choose. Do not pad the list with a straw option that exists only to make the preferred one look good. Always include the option of doing nothing, or of deferring, where that is genuinely available.

**5. Compare on the criteria that matter for this decision**, not on a generic list. Typically: effort to build, cost to run, how it fails, who can maintain it, and how hard it is to undo.

**6. Recommend one option and name what is being given up.** A recommendation that has no downside is a recommendation that has not been examined.

**7. State the reversal cost.** Decisions that are cheap to reverse deserve less deliberation than decisions that are not, and saying which kind this is tells the reader how much to worry.

## Output

Write to `ai-workspace/decision-<topic-slug>.md`.

```markdown
# Decision: <the decision, in one sentence>

**Owner:** <name> · **Status:** proposed / decided · **Date:** <date>

## Context
<three to five sentences: what prompted this, and what happens if it is not decided>

## Constraints
- <fixed thing that limits the options>

## Options

### Option A — <name>
<one-line description>
- **Effort:** <what it takes to build>
- **Running cost:** <money, time, attention>
- **Main risk:** <the way this goes wrong>
- **Reversal:** <easy / moderate / hard, and why>

### Option B — <name>
<same structure>

## Recommendation
<which option, and the two or three reasons that decided it>

## What we give up by choosing this
<the strongest thing the rejected options offered>

## What would make us revisit
- <a specific, observable trigger — a threshold crossed, a cost exceeded, a need that appears>

## Open questions
- <anything unresolved, and who can resolve it>
```

## Rules

- One page. If the comparison will not fit, the criteria list is too long — cut it to the three that actually differentiate the options.
- Comparisons are concrete. "Cheaper" becomes an amount or a ratio; "faster to build" becomes a number of days; "more scalable" becomes a load figure or is deleted.
- If the user has already decided and wants the memo as justification, write it honestly anyway, including the case against. A memo that only argues one side is of no use to the person who reads it later.
- Where a claim in the memo is a guess, mark it as an estimate rather than presenting it as known.

## You know it worked when

Someone joining the project in six months can read the memo, understand why the choice was made, and tell whether the conditions that justified it still hold.
