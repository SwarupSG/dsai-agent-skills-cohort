---
name: write-feature-specification
description: Expand one feature from the requirements document into build-ready detail — states, edge cases, empty states, and the layers it touches. Use when the user says "detail this feature", "write the feature document", "expand FR-4", "this feature needs more detail", "what should this screen do", "spec out one feature", or is about to build a single feature that the requirements document only names in one line.
---

# Write a Feature Specification

Take one requirement and expand it until it can be built without a follow-up question.

**Step 3 of the pipeline.** Reads `build-docs/02-requirements.md`; produces `build-docs/03-feature-<name>.md`, which `choose-first-feature-to-build` compares, `plan-build-steps` sequences and `test-ai-generated-app` tests against.

## When you need one

Not every requirement needs its own document. Write one when a requirement is the whole point of the app, when it has more than one screen state, when it is a candidate for the feature that gets built first, or when a first attempt at building it came back wrong. Simple requirements go straight from the requirements document into the build plan.

Write these before choosing which feature comes first. A candidate that looks strong in one line of the requirements document often looks weaker once its error and empty states are written out, and that is exactly the comparison `choose-first-feature-to-build` needs.

## Process

**1. Take exactly one feature.** If the user names two, or names something with an "and" in it, split it and write the first one. Two features in one document means neither can be built or tested cleanly.

**2. Write the user story**, in the form: as a *kind of person*, I want to *do something*, so that *some outcome*. When the "so that" only restates the "I want", the value has not been established, and that is worth raising before it is built.

**3. Restate the requirements it covers**, by their numbers from the requirements document, so the two documents stay connected.

**4. Walk every state.** This section is what separates a feature document from a wish, and it is the one people skip:

| State | The question to ask |
| --- | --- |
| Empty | Nothing has been entered yet — what does the person see instead of a blank area? |
| Partial | Some of it is filled in but not enough to work — what happens? |
| Loading | The result takes a moment — what shows meanwhile? |
| Success | It worked — how does the person know? |
| Error | It failed — what does it say, and what can they do next? |

Ask the user about each. Do not fill them in silently, because the empty and error states are the two that make an app feel finished or abandoned, and they are decisions rather than details.

**5. List the edge cases.** Too little input to be meaningful, far too much, duplicate entries, characters nobody expects, the same action twice in a row, a refresh in the middle.

**6. Name the layers it touches**, using the module's four: front end for what the person sees and touches, back end for the rules and calculations, database for what survives a refresh, services for anything outside the app such as an AI model or an email. Naming the layers now is what lets you aim a patch at the right one later when something breaks.

**7. Write the acceptance criteria** as Given / When / Then, one per requirement covered. These become the poke list.

**8. State what this feature must not change.** Existing behaviour, other screens, stored data.

## Output

Write to `build-docs/03-feature-<name>.md`.

```markdown
# Feature: <name>

**Covers:** FR-4, FR-5 from 02-requirements.md

## User story
As a <kind of person>, I want to <action>, so that <outcome>.

## What the person does
<the sequence, step by step, in the order they do it>

## States
| State | What they see | What they can do |
| --- | --- | --- |
| Empty | | |
| Partial | | |
| Loading | | |
| Success | | |
| Error | | |

## Edge cases
| Case | Expected behaviour |
| --- | --- |
| <too little / too much / duplicate / repeated> | |

## Layers this touches
- **Front end:** <what appears and responds>
- **Back end:** <the rule or calculation>
- **Database:** <what has to survive a refresh>
- **Services:** <anything outside the app, or "none">

## Acceptance criteria
- **AC-4:** Given <situation>, when <action>, then <observable result>.

## Must not change
- <existing behaviour or data this feature leaves alone>

## Open questions
- <question> — <who answers it>
```

## Rules

- One feature per document.
- Every acceptance criterion is checkable by watching someone use the app. If checking it needs the code opened, it is written at the wrong level.
- The error row is never blank. "Shows an error" is not a specification; the message and the recovery are part of the feature.
- The empty row is never blank. Every empty area shows a helpful line, never nothing.
- No technology. Naming a layer is the module's vocabulary and belongs here; naming a library is a decision for `choose-tech-stack`.
- Where the user genuinely does not know, put it under open questions rather than inventing a sensible default and presenting it as agreed.

## You know it worked when

Someone can build the feature from this document without asking a question, and someone else can test it by working down the acceptance criteria and the states table.
