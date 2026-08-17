---
name: write-ai-build-prompt
description: Assemble the paste-ready five-part build instruction from the requirements, the chosen feature and the scaffold's own starting prompt. Use when the user says "write the brief", "what do I paste into AI Studio", "turn this into a prompt", "write the build prompt", "I'm ready to build this", "give me the instruction for the AI", or has decided what to build first and needs the text that produces it.
---

# Write the AI Build Prompt

Assemble the single instruction the AI builder turns into working software.

**Step 6 of the pipeline.** Reads `build-docs/02-requirements.md`, `03-feature-<name>.md`, `04-first-feature.md` and `05-stack.md`; produces `build-docs/06-build-prompt.md`, which the user pastes into their AI builder.

In the module this document is called the **five-part brief** — the first move in Brief → Build → Poke → Patch.

## What the brief is at this point

Everything before this step decided what to build. The brief is where those decisions become one piece of text an AI builder can act on. It is layered rather than written from nothing: the scaffold chosen in `choose-tech-stack` came with a ready-made starting prompt written by someone who has built that shape before, and your five parts go on top of it.

How much the brief covers depends on the size of the requirements document:

- **Three to five features.** The brief covers the whole app, and one paste produces all of it.
- **More than that.** The brief covers the walking skeleton from `04-first-feature.md` and nothing else. The rest arrives one step at a time through `plan-build-steps`, each step getting its own brief written the same way.

## The five parts

| Part | What it holds | Skipping it costs you |
| --- | --- | --- |
| 1 · What it is | One sentence | A meandering app that is several half-things |
| 2 · Who it is for | The person and their problem | A generic app nobody chooses |
| 3 · What it must do | Numbered and specific | The AI decides for you, often wrongly |
| 4 · What it looks like | One real worked example | Placeholder emptiness you cannot judge |
| 5 · What is out | Stated exclusions | Logins and features you never asked for |

## The principle underneath all five

What you do not specify, the AI decides for itself. The tools' own documentation says so plainly — they do not infer intent. Vague lines do not produce vague apps; they produce confident apps that guessed.

So the work of this skill is conversion. Go through every line of part three and replace anything unmeasurable:

| Vague, five guesses | Specific, no guesses |
| --- | --- |
| "Users can manage their criteria" | "An input with an Add button; each criterion is one row with a delete button, a weight dropdown from 1 to 5 defaulting to 3, and two score dropdowns" |
| "Show the results clearly" | "Two horizontal bars labelled with the option names and totals, scaled relative to the larger total" |
| "Make it easy to use" | Delete this line. It is a wish, not an instruction |

## Two habits that mark a professional brief

**Specify the edge cases.** What happens when there is too little to work with? The module's own example: with fewer than three criteria, show a message rather than a broken chart.

**Specify the empty states.** Every area that can be empty shows a helpful placeholder line, never a blank space. Ordinary users never think about the empty case; builders always do, and handled empty moments are most of the difference between an app that feels finished and one that feels abandoned.

## Process

1. Read the requirements document, the feature documents, the lovable-feature decision and the stack document. Decide from the size rule above what this brief covers, and say so.
2. Take the scaffold's ready-made prompt from `05-stack.md` as the opening of the paste block, if there is one.
3. Write parts one and two from `01-problem.md` and `02-requirements.md`. They are close to a straight copy.
4. Draft part three from the requirements and feature documents in scope, numbered, walked through in the order a person moves through the app.
5. Convert every vague phrase in part three. Ask the user when the specific answer is a real decision; propose one and confirm it when it is not.
6. Add the edge cases and the empty states, taken from the states table in the feature document.
7. Write part four as one worked example with real values rather than placeholders. This is what makes the app explain itself the first time it opens.
8. Write part five from the non-goals in the requirements document, plus anything the walking skeleton deliberately leaves for later, plus the standard exclusions — accounts, login, payments, notifications, exporting — that AI builders add uninvited.
9. Assemble the paste block and show it to the user before they use it.

## Output

Write to `build-docs/06-build-prompt.md`.

````markdown
# Brief: <what this build covers>

**Covers:** <the walking skeleton from 04-first-feature.md, or FR-1 to FR-5>
**Starting from:** <scaffold name from 05-stack.md, or "a blank project">

## 1 · What it is
## 2 · Who it is for
## 3 · What it must do
## 4 · What it looks like
## 5 · What is out

---

## Paste this

```text
<the scaffold's ready-made prompt, then your five parts as continuous prose>
```

## Poke this when it comes back
- <the acceptance criteria covered by this brief, as a checklist>
````

## Rules

- Part three is numbered. Numbering is what lets you point at one line when you patch, and what lets you check them off when you poke.
- Every line in part three describes something observable. If you cannot picture it on screen, it is not specific yet.
- Part five is never empty. Three exclusions is the minimum, and "no accounts, no login" belongs in almost every prototype brief.
- Aim for two hundred to four hundred words in the paste block. That is longer than most first attempts, and it is the length that works.
- Do not name a technology except as an exclusion. "No charting library — build the bars from styled page elements" is a legitimate constraint; the positive stack choices came from the scaffold and are already in `05-stack.md`.
- Do not exceed what `04-first-feature.md` chose. If the brief starts covering the second feature, it has stopped being a walking skeleton.
- Show the user the brief and stop. The building happens in their AI builder, not in this session.

## You know it worked when

You can hand the paste block to someone who was not in the conversation, and they can tell you what the finished result looks like without asking a question.
