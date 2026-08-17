---
name: write-product-requirements
description: Draft the eight-section product requirements document with numbered testable requirements, acceptance criteria and explicit non-goals, saying what and why but never how. Use when the user says "write a PRD", "product requirements document", "write the spec", "numbered requirements for this", "what exactly are we building", "write the requirements", "help me scope this properly", or has a problem statement and needs the full picture written down before anything is built.
---

# Write Product Requirements

Draft the document everything else in the pipeline reads: the full picture of what is being built and why.

**Step 2 of the pipeline.** Reads `build-docs/01-problem.md`; produces `build-docs/02-requirements.md`, which `write-feature-specification`, `choose-first-feature-to-build`, `choose-tech-stack` and `plan-build-steps` all read.

This document is usually called a **PRD**, short for product requirements document.

## The golden rule

A product requirements document says what and why, and never how. The technology, the framework, the file structure, the implementation — all deliberately excluded. Those live in `05-stack.md` and `07-build-plan.md`, decided separately.

This separation is the point rather than a formality. It lets you change how the app is built without rewriting what it is, and it keeps the AI working on your intent instead of on its favourite technology. Section eight is where the how would go, and it stays deliberately blank.

## Size it before you write it

Ask how many features the user thinks this has, then pick a size and say which one you are using.

- **Short version, for three to five features.** All eight sections, but brief: one paragraph per section, requirements numbered, acceptance criteria only on the ones that could plausibly come back wrong. Aim for under five hundred words. This is what a personal tool needs, and it is written in one sitting.
- **Full version, for more than five features, or anything other people will use.** Every requirement numbered and paired with an acceptance criterion, the non-goals argued out properly, constraints and open questions filled in.

Both use the same structure. The short version is not a different document; it is the same document written tightly, and it grows into the full one when the app does.

## Process: three prompts, then the structure

You do not write this from a blank page. The division of labour is the familiar one — the AI writes the draft, and the decisions stay with you.

**1. Describe the problem.** Read `01-problem.md` back to the user and confirm it. If they have not run `write-app-problem-statement`, take them through the shape now: I struggle with… I have tried… but…

**2. Discuss the scope, as a conversation rather than an instruction.** This is where the scoping work happens, and it produces sections two and three. Ask the smallest-lovable-version question, propose a boundary, and let them push back. Push specifically on:

- What would still be worth having if half of this were removed?
- What are you assuming will be included that you have not said out loud?
- Who is this for — yourself, or other people? The answer changes what counts as finished.

Everything the conversation excludes becomes a non-goal. Do not let exclusions stay in the conversation; they only work when they are written down.

**3. Draft it, then expand only the requirements.** A first draft that fits on one screen is one the user will actually read and correct.

## The eight sections

| # | Section | What goes in it | Why it is there |
| --- | --- | --- | --- |
| 1 | Problem and why now | One paragraph: who has it, what it costs, why solve it now | If this is weak, nothing below can save the app |
| 2 | Goals and non-goals | Goals as outcomes, not features; non-goals stated bluntly | Non-goals are the first defence against scope creep |
| 3 | Users and key scenarios | "As a role, I want capability, so that benefit" | Forces a real user doing a real thing |
| 4 | Functional requirements | Numbered and testable: FR-1, FR-2 | Numbered so patches and reviews can point at one |
| 5 | Acceptance criteria | One "Given / When / Then" per requirement | The requirement's proof; these become your pokes |
| 6 | Constraints and assumptions | Limits, rules, things that must not change | Unstated constraints get violated, politely |
| 7 | Out of scope and open questions | Unknowns listed honestly | A gap gets filled by the AI's imagination; a listed question gets asked back |
| 8 | Implementation notes | Left blank, deferred to the plan | The wall between what and how, made visible |

## The three rules that make it work with an AI

**Every requirement must be falsifiable.** If you cannot imagine a test for it, it is a wish rather than a requirement. Move each line up this ladder:

| Level | Example |
| --- | --- |
| Wish | "The verdict should feel responsive" |
| Requirement (FR-3) | "Every score or weight change immediately updates both bars and the verdict banner" |
| Acceptance criterion | "Given three or more scored criteria, when any weight changes, then the bars re-scale and the banner re-evaluates, with no page refresh" |

The acceptance criterion is a poke written down in advance. A good requirements document is a pre-written testing plan, which is why this document and the build loop are the same discipline at two different sizes.

**State non-goals explicitly.** An agent cannot infer scope from omission. An unstated "do not add login" gets you a login screen, because adding one is a reasonable thing to do and nothing said otherwise.

**List open questions instead of leaving gaps.** This is the difference between the AI inventing an answer and the AI asking you.

## Output

Write to `build-docs/02-requirements.md`, using the eight sections in order, requirements numbered FR-1 upward, and acceptance criteria labelled to the requirement they prove, so that AC-3 proves FR-3.

## Rules

- No technology anywhere in the document. If a sentence names a language, a framework, a library or a hosting service, move it into section six only when it is a genuine constraint the user is already bound by, and otherwise delete it.
- Section eight stays blank, with the line explaining why. Filling it in is the most common way this document fails.
- Goals are outcomes. "A user can move from going back and forth to a structured comparison in under ten minutes" is a goal; "add a comparison table" is a feature and belongs in requirements.
- Six non-goals is a healthy number. Fewer usually means the scope conversation in step two was too polite.
- Where the user does not know something, it goes under open questions. Do not fill it in with a plausible answer.
- Do not decide which feature gets built first in this document. That is `choose-first-feature-to-build`, and it is a better decision once the whole list is visible.

## The quality test

Could a stranger — a person or an AI — build the right app from this document without asking you a single question? Every question they would need to ask is a hole. Read it back with that question in mind before you call it finished.

## You know it worked when

Every requirement is numbered, every requirement that could come back wrong has a criterion that could fail, the non-goals list is longer than three items, and section eight is empty.
