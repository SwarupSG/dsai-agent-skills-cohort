---
name: write-clear-ai-instructions
description: Turn a short, vague request into a written brief with testable constraints that an AI agent can be held to. Use when the user says "the AI keeps building the wrong thing", "help me write a better prompt", "write a brief for this", "how do I ask for this properly", "it did what I said but not what I meant", "turn this into instructions for the agent", or is about to hand a large task to an assistant and wants the request tightened first.
---

# Write Clear AI Instructions

Convert a one-line request into a brief the agent can be judged against.

## The problem this solves

When an assistant produces the wrong thing, the cause is almost always that the request was not checkable. "Make it look modern and professional" cannot be satisfied or failed, so any output is arguably correct. A brief the agent can be held to lists testable constraints, and an adjective is not a testable constraint.

The conversion looks like this:

| Instead of | Write |
| --- | --- |
| "Make it fast" | "A page loads in under two seconds on a standard home connection" |
| "Clean, modern design" | "One accent colour, no more than two typefaces, all text at least sixteen pixels" |
| "Handle errors properly" | "Every failure shows the user a message saying what happened and what to do next" |
| "Make it secure" | "No secret keys in the source code; every form input is validated on the server" |
| "Simple to use" | "A new user completes signup in under five steps without reading instructions" |

## Process

**1. Get the goal into one sentence** describing the outcome for a person, not the work to be done. *"A visitor can book a table without phoning us"* rather than *"build a booking form"*.

**2. Ask who it is for and what they are doing** when they encounter this. One or two sentences. Skip this only if the answer is genuinely already in the request.

**3. Extract every adjective and vague qualifier from the request and convert it.** Go through the user's words and pull out each one — fast, clean, simple, robust, nice, proper, better, scalable, intuitive. For each, ask the user the question that makes it checkable, or propose a specific value and ask them to confirm. Do not silently invent thresholds and present them as requirements.

**4. Ask what must not change.** This is the most commonly skipped question and the most expensive one to skip. Existing files, working features, the current design, the database structure — name what is off-limits.

**5. Write the definition of done as something observable.** Not "the feature works" but the specific action that can be performed and the specific result that appears.

**6. Write the brief and confirm it with the user before it is used.**

## Output

Write to `ai-workspace/brief-<task-slug>.md`. The user pastes this at the start of the session where the work happens.

```markdown
# Brief: <task name>

## Goal
<one sentence, framed as an outcome for a person>

## Who this is for
<the user of the result, and what they are trying to do>

## Must be true when this is finished
- <a statement that can be checked as true or false>
- <another>

## Explicitly out of scope
- <thing that might reasonably be assumed, and is not wanted>

## Do not change
- <files, features, behaviour or design that must be left alone>

## Definition of done
<the action someone takes, and what they should observe>

## If you are unsure
Ask before choosing. Do not guess at anything in this brief, and do not
expand the scope beyond what is listed above.
```

## Rules

- Every line under "Must be true" is a statement that can be answered yes or no by looking at the result. If it cannot, it is not finished being written.
- The out-of-scope list is not optional. Three items is a reasonable minimum, because unrequested additions are one of the most common ways agent work goes wrong.
- Keep the brief under one page. A long brief is skimmed, and a skimmed brief is no better than the original one-liner.
- Do not start the work in this session. Producing the brief is the whole job.

## Worked example

The user says: *"Build me a page where people can leave feedback on the course."*

The brief that comes out of it turns that into: feedback is submitted without an account; the form has three fields, of which only the comment is required; submissions are stored where the instructor can read them; nothing is shown publicly; the existing site navigation and styling are not modified; and it is done when a person can submit a comment from a phone and see a confirmation message.

## You know it worked when

You can hand the brief to someone who was not part of the conversation, and they can tell whether a finished result satisfies it without asking you anything.
