---
name: break-work-into-small-releases
description: Cut a large piece of work into a sequence of small increments, each of which is genuinely usable on its own, ordered so the riskiest unknowns are settled first. Use when the user says "this is too big", "break this down", "split this up", "where do I start with something this big", "I don't know how to begin", "slice this into pieces", "this feels overwhelming", or brings work that cannot be finished in a single sitting.
---

# Break Work into Small Releases

Break a large task into increments that each deliver something a person can use, ordered by what they teach you.

## The rule that makes a slice a slice

A slice goes all the way through: something a person can do from start to finish and get a result. It is not a layer. Building "the database", then "the interface", then "connecting them" is three layers, and nothing works until the third one is finished — which means nothing is learned until the third one is finished, and if the plan was wrong, it was wrong the whole time.

Compare:

| Layers, which do not work | Slices, which do |
| --- | --- |
| Build all the database tables | One person can save one note and see it again |
| Build all the screens | One person can save a note with a title |
| Connect them together | Notes can be searched by title |

The first slice is the walking skeleton: the thinnest path through the whole system that produces a real result. It usually looks disappointingly small, and that is the point — it proves the pieces connect before anything is invested in making them good.

## Process

**1. State the finished thing in one sentence**, so there is something to slice.

**2. List what a person will be able to do when it is finished.** Actions, in their words. This list becomes the raw material for the slices.

**3. Find the walking skeleton.** Take the simplest of those actions and strip it to the minimum that still produces a real result — one item, no formatting, no options, no error handling beyond not crashing. This is slice one.

**4. Order the remaining slices by what is uncertain, not by what is easy.** Ask which parts the user has never done before, or which parts might turn out not to work. Those go early. The parts that are tedious but well understood go late. Building the familiar parts first feels productive and delays the discovery that the unfamiliar part does not work.

**5. Check each slice against the test.** For every slice, ask: after this one is finished, what can a person do that they could not do before? If the answer is "nothing yet", it is a layer and it needs recutting.

**6. Size them.** Each slice should be finishable in one working session. A slice that will not fit gets cut again.

**7. Name what is not in any slice** — the things being left out of this round entirely.

## Output

Write to `ai-workspace/slices-<project-slug>.md`.

```markdown
# Slices: <the finished thing>

**Goal:** <one sentence>

## Slice 1 — the walking skeleton
**A person can:** <the smallest real action, end to end>
**Deliberately missing:** <everything stripped out to get here>
**Proves:** <the connection or assumption this establishes>

## Slice 2 — <name>
**A person can:** <new action, or the same action done better>
**Builds on:** <the previous slice>
**Unknown it settles:** <what is uncertain here, if anything>

## Slice 3 — <name>
...

## Not in any slice
- <capability being left out of this round, and why>

## Order and reasoning
<two or three sentences on why the slices are in this order, particularly
which unknowns are being settled early>
```

## Rules

- Every slice ends with something a person can do. No exceptions, including the first one.
- No slice is named after a technical layer. "Set up the database" and "build the API" are not slices.
- Between three and seven slices. More than seven means the first ones are too small to be worth tracking separately.
- The riskiest slice is not last. If the user's proposed order puts the unknown part at the end, say so and explain what it costs.
- Do not plan the implementation of the slices here. Slice one goes to `plan-build-steps` in the build pipeline when it is time to build it.

## You know it worked when

The user can start on slice one immediately, and finishing it would leave them with something that works, however small.
