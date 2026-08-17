---
name: debug-one-change-at-a-time
description: Work through a bug methodically by reproducing it, forming one hypothesis at a time, and changing one thing per attempt, keeping a written record. Use when the user says "my code is broken", "my script keeps crashing", "this error keeps happening", "I've tried everything", "why isn't this working", "help me debug this", "it worked yesterday", "I keep changing things and it's getting worse", or is stuck on a failure they have already attempted to fix.
---

# Debug One Change at a Time

Find the cause of a failure by testing one hypothesis at a time and writing down each result.

## Why this exists

The natural response to a bug is to change something plausible and see whether it helps. When it does not, the change usually stays in, and another one goes on top. After an hour the original bug is still there and the code has six unexplained modifications, at least one of which has introduced a second problem. The discipline below is slower for the first ten minutes and considerably faster after that.

## Process

**1. Read the error message completely, from the first line to the last.** Beginners and assistants alike skim to the last line. The first line usually says what went wrong; the middle says where; the last is often the least specific part. Quote the full message into the log.

**2. Reproduce it reliably before changing anything.** Establish the exact steps that make it happen every time. A bug that appears intermittently is a different and harder problem, and knowing which kind you have changes everything that follows. If it cannot be reproduced, stop and work on reproduction alone.

**3. Shrink the reproduction.** Remove everything not needed to make it happen — fewer steps, less data, less code. The smallest reproduction usually points at the cause without further work.

**4. State one hypothesis, in a form that can be wrong.** "I think it fails because the value arrives as text rather than a number" can be tested. "Something is wrong with the data" cannot. Write it down before testing it.

**5. Test it by changing exactly one thing.** One change, then run it, then record the result. Changing two things means learning nothing from either. If the change does not fix it, undo the change before the next attempt. Failed fixes left in place are how a single bug becomes three.

**6. Record every cycle in the log**, including the ones that changed nothing. The record of what has been ruled out is the thing that stops you going round the same loop twice.

**7. After three failed cycles, stop and reconsider.** Continuing past this point rarely works. Ask instead: is the assumption behind all three hypotheses wrong? Is the failure somewhere other than where the error appears? Has anything else changed — a dependency, a configuration file, an environment variable, a different machine? Write the log up to this point before continuing.

## Output

Write to `ai-workspace/debug-<problem-slug>.md`, and update it as you go rather than at the end.

````markdown
# Debug: <what is broken>

## The failure
**What should happen:** <expected>
**What happens instead:** <actual>
**Error message:**
```
<the complete message, not just the last line>
```

## How to reproduce
1. <step>
Reliability: happens every time / sometimes / once

## Smallest reproduction
<the reduced version, once found>

## Attempts
| # | Hypothesis | One change made | Result | Ruled out |
| --- | --- | --- | --- | --- |
| 1 | <what you thought> | <the single change> | <what happened> | <what this eliminates> |

## Ruled out
- <cause that has been eliminated, and by which attempt>

## Cause
<once found: what was actually wrong, and why it produced this symptom>

## Fix
<what was changed, and how it was verified>
````

## Rules

- One change per attempt. This is the rule the whole skill rests on.
- Undo failed attempts before trying the next one.
- Never conclude a bug is fixed without reproducing the original failure and then seeing it not happen. A bug that stops appearing after an unrelated change has usually just moved.
- Do not rewrite the surrounding code while debugging. Tidying and diagnosing at the same time makes it impossible to tell which change mattered.
- If the cause is found, still record it. The same bug recurs, and next time the log answers it in a minute.

## You know it worked when

The cause is written down, the fix is verified by reproducing the original steps and seeing the correct behaviour, and the log shows which explanations were eliminated on the way.
