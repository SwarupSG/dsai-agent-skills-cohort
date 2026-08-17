---
name: start-app-planning
description: Work out where the user is in the build pipeline and route them to the right next skill and document. Use when the user says "I want to build an app", "where do I start", "help me build something", "what should I do first", "I don't know what step I'm on", "start a new project", or arrives with a build in progress and is unsure what comes next.
---

# Start App Planning

Find out what the user already has, then send them to the one skill they need next.

## Process

**1. Look before asking.** If a `build-docs/` folder exists in the project, read what is in it. The highest-numbered document tells you where they stopped, and you can skip most of the questions below.

**2. Ask what they have right now.** One question, offering these as the choices:

- An idea, not much more than a sentence
- A problem they are sure is real, but nothing written down
- Written requirements, and no idea what to build first
- A decision about what to build first, and no instruction to paste
- An app the AI has built, which they have not tested
- An app that is broken

**3. Ask how big it is, because it changes the size of one document rather than the route.** Three to five features means a short requirements document written in one sitting, and one paste to build the whole thing. More than that means the full document and a build plan that feeds it in one step at a time. When someone is unsure, treat it as small — a working small thing teaches you more about the bigger thing than another week of planning does.

**4. Route them.** The order is the same for everyone; only the size of the documents changes.

| Step | What they have | Next skill | Produces |
| --- | --- | --- | --- |
| 1 | A vague idea | `write-app-problem-statement` | `01-problem.md` |
| 2 | A real problem | `write-product-requirements` | `02-requirements.md` |
| 3 | Requirements, one needing detail | `write-feature-specification` | `03-feature-<name>.md` |
| 4 | Several features, no order | `choose-first-feature-to-build` | `04-first-feature.md` |
| 5 | A chosen first feature | `choose-tech-stack` | `05-stack.md` |
| 6 | A scaffold and a decision | `write-ai-build-prompt` | `06-build-prompt.md` |
| 7 | More features to come after | `plan-build-steps` | `07-build-plan.md` |
| 8 | Something the AI just built | `test-ai-generated-app` | `08-test-log.md` |
| 9 | Something broken | `write-app-fix-prompt` | appends to `08` |
| 10 | A working prototype | `decide-prototype-next-steps` | `09-whats-next.md` |

**5. Say what the next skill will do and what it produces**, then hand over. Do not run the next skill's work yourself inside this one.

## What the pipeline is doing

The first four steps decide what to build and narrow it to one thing. Step five turns that into how. Step six produces the text you paste. Steps eight and nine are the loop you stay in until it works: Brief, Build, Poke, Patch.

A small personal tool passes through every step, just quickly — its requirements document is a page, it has no separate feature documents, and its build plan is one line. Skipping steps is different from doing them briefly, and the ones people skip are usually the two that would have saved them: writing down what is out of scope, and choosing one feature to finish before starting another.

## Rules

- Route to exactly one skill. Listing three options and letting the user choose defeats the purpose of this skill.
- Never skip the problem document because the user sounds confident about their idea. An idea the user can already describe well takes five minutes to convert, and the conversion is where most weak ideas are caught.
- Scale the requirements document to the app rather than skipping it. A four-feature personal tool gets a one-page version, not none.
- Do not let a user jump from the requirements document straight to building. Choosing one feature to finish first is the step that decides whether anything gets finished at all.
- Do not build anything in this session.

## You know it worked when

The user knows the name of the next skill to run, the document it will produce, and why that document comes before building.
