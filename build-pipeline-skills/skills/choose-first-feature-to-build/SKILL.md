---
name: choose-first-feature-to-build
description: Settle which single feature gets built first — the one that would make someone choose the app rather than tolerate it — then strip it to a walking skeleton. Use when the user says "which feature first", "which feature should I build first", "what do I build first", "pick the lovable feature", "the choose-it feature", "challenge my choice of first feature", "what's the walking skeleton", or has several features and no build order.
---

# Choose the First Feature to Build

Decide which one feature gets built first, and strip it to the thinnest version that still works end to end.

**Step 4 of the pipeline.** Reads `build-docs/02-requirements.md` and any `03-feature-<name>.md`; produces `build-docs/04-first-feature.md`, which `choose-tech-stack` and `write-ai-build-prompt` read next.

The module calls this the **lovable feature**, or the **choose-it feature**.

## Why this comes after the requirements, not before

You cannot pick the feature that matters most until you can see the candidates side by side. Choosing it early is guessing; choosing it once the requirements are written is a judgement made against a full list. This is the moment the whole document narrows to one thing.

## The rule this enforces

No feature two until feature one works from end to end. The AI's signature failure is abundance: ask for five features and you get five at eighty percent, none of them finished, and the app dies in a browser tab. One complete job always knows what its next step is.

The one-job version has a professional name — the walking skeleton, thin but standing. It wins twice over when you are building with AI. You find out in minutes whether the core idea works, and the AI extends whatever pattern it can already see, so a clean core gets cleanly extended while a tangle only gets more tangled.

## Process

**1. List the candidate features** from the requirements document, by their numbers. Five to ten lines, each one phrased as something a person can do.

**2. Take the fork: who is this for?** The answer decides how the choice is made.

- *For yourself.* Build the job you actually need. Convenience wins, appearance can wait, and this is the honest default for a first app. The lovable feature is simply the one that removes your annoyance.
- *For other people.* Working is not the bar. Find the feature that would make someone choose this rather than tolerate it, and build that first rather than last.

**3. Apply the choose-it test.** Ask the user: what is the sentence someone says when they recommend this app to a colleague? Whatever that sentence describes is the lovable feature. Everything else is scaffolding around it.

Work through the examples if the user finds this hard, because naming it is a learnable move rather than an instinct:

| The app | Not the choose-it feature | The choose-it feature |
| --- | --- | --- |
| A two-option decision helper | The list of criteria | The two bars — the whole decision visible at a glance |
| An expense splitter for a group | The table of expenses | Who owes whom, settled in the fewest transfers |
| A team leave planner | The calendar grid | Who is away the same week as me |

Notice the pattern: the losing answer is always the data-entry part, and the winning answer is always the moment the app tells you something you did not already know.

**4. Grill the choice before accepting it.** The first answer is usually wrong in a predictable way: people name the feature they most want to build, or the one that is most interesting to build, and then reason backwards to why it is also the important one. This questioning separates the two. Ask one question at a time, and press when an answer is soft.

*The subtraction pair does most of the work, and the two questions are asked together:*

- **"If I removed this feature and left everything else, would anyone still use the app?"**
- **"If I removed everything else and left only this, would anyone still use it?"**

The lovable feature is the one where the first answer is no and the second is yes. If both answers are yes, the feature is not carrying the app. If both are no, either it has been stripped too far already or the app has no centre, and that is worth knowing now.

*Then the other four:*

| Question | What it catches |
| --- | --- |
| "Say the recommendation sentence out loud. Does this feature deliver that sentence, or only make it possible?" | A supporting feature promoted into the lead role |
| "Is this the one that makes someone choose it, or the one you most want to build?" | The most common error, asked directly |
| "What does this do that the workaround in `01-problem.md` does not?" | A feature that reproduces the spreadsheet people already have |
| "Argue for the feature you rejected. Why is it not the one?" | Whether a choice was made, or merely landed on |

Do not soften these, do not send them as a list, and do not accept "probably", "kind of" or "it depends" without one follow-up.

**5. Settle it explicitly.** Say which feature you now think it is and why, then ask the user to confirm or overrule. If they overrule you, record their reason in the document rather than yours — this is their decision, and the questioning exists to make it considered rather than to win it. If the questioning changed the answer, say so plainly; that is the skill working rather than the user having been wrong.

**6. Confirm the choice against the problem document.** The lovable feature should point directly at the difficulty in `01-problem.md`. When it does not, either the wrong feature has been chosen or the problem statement was never right, and it is worth stopping to find out which.

**7. Strip it to a walking skeleton.** Take the chosen feature and remove everything that is not needed for it to produce a real result: one item instead of many, no options, no formatting, no accounts, no settings. It should feel uncomfortably small. That feeling is the signal that you have cut far enough.

Then ask the stripping question: **is the skeleton still the choose-it feature?** Cutting sometimes removes the exact thing that made the feature worth choosing, leaving a skeleton of the scaffolding instead. If it has, put one piece back and cut somewhere else.

**8. Put everything else in order behind it.** The remaining features, ranked by what they add. This ordering becomes the input to `plan-build-steps`.

## Output

Write to `build-docs/04-first-feature.md`.

```markdown
# The first thing to build

## Who this is for
<myself / a named group> — and what that decided

## The lovable feature
**FR-<n>: <the feature>**

The sentence someone would say when recommending this app:
> <the sentence>

## Why this one
<two or three sentences connecting it to the problem in 01-problem.md>

## How it held up under questioning
- **Remove it, keep the rest:** <would anyone still use the app? and why>
- **Remove the rest, keep it:** <would anyone still use it? and why>
- **What changed during the questioning:** <the first answer, and what replaced it —
  or "nothing; the first answer survived">

## The walking skeleton
<the thinnest version of that feature that still produces a real result>

**Stripped out to get there:**
- <what was removed, and which step it returns in>

**This is finished when:** <the one observable thing a person can do>

## What comes after, in order
1. FR-<n> — <feature> — <what it adds>
2. ...

## Rejected as the first feature
- FR-<n> — <feature> — <why it is not the one that makes someone choose this>
- **The best case for the runner-up:** <the argument, stated fairly>
```

## Rules

- Exactly one lovable feature. If the user names two, ask which one they would keep if they could only have one, and put the other at the top of the ordered list.
- Ask the subtraction pair for every serious candidate, not only the one the user favours. Asking it once, about the preferred answer, is a way of confirming rather than choosing.
- One question per message during the questioning. A list lets the user answer the comfortable ones.
- The user decides. Say what you think and why, then accept their answer and record their reasoning rather than yours.
- The walking skeleton is not a feature list. If the description of it contains "and", cut again.
- Do not let it grow during this session. Every addition proposed goes into the ordered list behind it.
- Record the rejected candidates, the reason, and the fairest case that could be made for the runner-up. Six weeks later, when the user wonders why they did not start with the obvious one, the reasoning is written down.
- No technology decisions here. The stack is chosen in `choose-tech-stack`, which comes next.

## You know it worked when

The user can name one feature, answer both subtraction questions about it without hesitating, describe the smallest version of it in a sentence with no "and" in it, and say what a person will be able to do once it works.
