---
name: plan-build-steps
description: Turn the requirements into an ordered sequence of build steps, each with the instruction to paste and the checks to run before moving on. Use when the user says "what order do I build this in", "make me a build plan", "how do I build this step by step", "I have the PRD, now what", "break this into steps", "what do I build after the first feature", or has requirements and a stack and needs a sequence rather than a pile.
---

# Plan the Build Steps

Turn a requirements document into an ordered list of steps, each one small enough to check before the next begins.

**Step 7 of the pipeline.** Reads `build-docs/02-requirements.md`, `04-first-feature.md` and `05-stack.md`; produces `build-docs/07-build-plan.md`, which `test-ai-generated-app` works down.

## The rule this enforces

A small app of three to five features can be pasted as one instruction, and that is what the class build did. Anything bigger is built one requirement at a time: build requirement one, poke it, then requirement two. The requirements document becomes the to-do list, and every step is the same loop — Brief, Build, Poke, Patch.

That is the whole secret of building something large with AI: a good document, taken one step at a time.

## Process

**1. Decide whether a plan is needed at all.** Count the requirements. Three to five means one paste, and the plan is a single step plus its poke list. Say so rather than manufacturing six steps for a small app.

**2. Put the walking skeleton first.** Step one is always the version from `04-first-feature.md`. It must run end to end before anything else is added, because the AI extends whatever pattern it can already see.

**3. Order the rest by what is uncertain, not by what is easy.** Ask which parts the user has never built before, or which parts might turn out not to work at all — a service that has to be connected, a calculation nobody has checked, data arriving in a shape nobody has seen. Those come early. The tedious but well-understood parts come late.

Building the familiar parts first feels productive and delays the discovery that the unfamiliar part does not work. When the user's instinct puts the risky step last, say what that costs.

**4. Size each step.** One or two requirements, never more. A step that cannot be checked on its own is bundled with the next one and should be merged into it.

**5. Give each step its own poke list**, taken from the acceptance criteria of the requirements it covers. Writing these now rather than at the end is what makes the plan usable — you know before you build what would count as it having worked.

**6. Name the layers each step touches**, using front end, back end, database and services. A step that touches three layers is usually two steps.

**7. Name the riskiest step and the fallback.** Which one is most likely to fail or turn out harder than it looks, and what happens if it does.

**8. Write the plan and stop.** Do not begin building.

## Output

Write to `build-docs/07-build-plan.md`.

````markdown
# Build plan: <app name>

**Starting from:** <scaffold from 05-stack.md>
**Requirements covered:** FR-1 to FR-<n> from 02-requirements.md

## Step 1 — the walking skeleton
**Covers:** FR-<n>
**Layers:** <front end / back end / database / services>
**Paste:** the brief in `06-build-prompt.md`
**Poke before moving on:**
- [ ] AC-<n>: <given, when, then>
- [ ] Refresh the page — does the data survive?
- [ ] Empty state — is there a helpful line rather than a blank area?
**Done when:** <the one observable thing a person can do>

## Step 2 — <name>
**Covers:** FR-<n>
**Layers:** <…>
**Paste:**
```text
<the instruction for this step, written the same way as the brief>
```
**Poke before moving on:**
- [ ] AC-<n>: <given, when, then>
- [ ] Does step 1 still work?
**Done when:** <observable condition>

## Riskiest step
Step <n>, because <reason>. If it fails: <fallback>.

## Not in this plan
- <requirement deliberately left for a later round>
````

## Rules

- Every step ends with a poke list. A step with nothing to check is not a step.
- Every step after the first includes "does the previous step still work?" in its poke list. Applying a patch sometimes improves things nobody asked about, and this is how you notice.
- No step covers more than two requirements.
- The walking skeleton is step one, without exception.
- Write the paste text for each step. A plan that says "then add the export feature" leaves the user to write the instruction under pressure, which is when vague briefs get written.
- Do not build in this session. The plan is the deliverable, and the building happens in the user's AI builder.

## You know it worked when

The user can start step one immediately, and each step tells them what to paste, what to check, and how they will know it is finished.
