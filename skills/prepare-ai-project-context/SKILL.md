---
name: prepare-ai-project-context
description: Assemble the files, facts and conventions an AI agent needs to see before starting a task, and write them into a single pasteable document. Use when the user says "what should I give the AI first", "it keeps forgetting how the project works", "set up context for this task", "the assistant doesn't understand my codebase", "I keep re-explaining my project every session", or is about to start a substantial task in a fresh session.
---

# Prepare AI Project Context

Gather everything the agent needs to know before it starts, so it does not have to guess or rediscover it.

## Why this exists

An assistant starting a fresh session knows nothing about the project. Left to work it out, it reads whatever it happens to find, infers conventions from a single example, and rebuilds things that already exist somewhere else in the project. A context pack front-loads the answers to the questions it would otherwise have to guess at.

## Process

**1. Establish the task.** One sentence. The pack is assembled for a specific piece of work; a general-purpose pack ends up too long to be read.

**2. Find the files that matter, and sort them into three groups.** Look through the project rather than asking the user to list them.

- *Read to understand.* The files that explain how this part of the project works.
- *Likely to change.* The files the task will probably touch.
- *Do not touch.* Files that look related but are off-limits, and the reason why.

For each file, write one line saying what it is for. A bare list of paths is barely better than no pack at all.

**3. Record the conventions actually in use**, taken from the code rather than from general good practice. How are files named? Where do tests live? What does the project use for formatting dates, handling errors, naming variables? If the project contradicts itself, say which pattern is the current one and which is legacy.

**4. Record the facts the agent cannot see.** This is the part only the user can supply, so ask directly:

- Which parts are fragile or have broken before?
- What has already been tried and rejected, and why?
- Which decisions are settled and not open for reconsideration?
- What runs this — how is it started, tested, and deployed?

**5. Write the pack and stop.** Do not begin the task.

## Output

Write to `ai-workspace/context-<task-slug>.md`.

```markdown
# Context: <task>

## The task
<one sentence>

## How this part of the project works
<a short paragraph in plain language: what it does, what talks to what>

## Read these first
- `path/to/file` — <what it is, and why it matters here>

## Likely to change
- `path/to/file` — <what would change in it>

## Do not touch
- `path/to/file` — <why it is off-limits>

## Conventions in this project
- <observed convention, with the file it was observed in>

## Things you cannot see from the code
- <fragile area, past failure, settled decision, or operational fact>

## How to run and check this
<the actual commands, copied from the project rather than assumed>
```

## Rules

- Every file listed gets a one-line purpose. If you cannot say what a file is for, read it or leave it out.
- Conventions are reported from the code, with the file that demonstrates them. Do not list conventions the project does not follow.
- Keep the pack under two pages. If the task needs more context than that, the task is too large and should go through `break-work-into-small-releases` first.
- Never guess at commands. Read them from the project's configuration or documentation, and if you cannot find them, ask.

## You know it worked when

You can open a new session, paste the pack, and the assistant's first question is about the task rather than about how the project is organised.
