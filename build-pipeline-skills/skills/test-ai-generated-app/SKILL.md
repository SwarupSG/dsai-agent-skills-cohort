---
name: test-ai-generated-app
description: Test what the AI just built against the acceptance criteria and the standard failure moves, and record what actually happened. Use when the user says "the AI finished building", "is this app actually working", "poke it", "test this app", "how do I check this app", "I haven't tested what it built", "what should I test", or has a generated app in front of them that has not been deliberately tested.
---

# Test an AI-Generated App

Test the app before trusting it, and write down what you found.

**Step 8 of the pipeline.** Reads `build-docs/02-requirements.md` and `06-build-prompt.md`; produces `build-docs/08-test-log.md`, which `write-app-fix-prompt` works from.

In the module this step is called **poking** — the third move in Brief → Build → Poke → Patch.

## Why this is not optional

Two findings from the research make the case, and they point the same way.

The first is that AI output looks more finished than it is. Large-scale analyses of AI-assisted code measure rising duplication and defect rates while the code reads clean and confident. Polish is not evidence of correctness.

The second is that the feeling of speed is not evidence of speed. In a 2025 randomised controlled trial, experienced developers using AI tools believed they were around twenty percent faster and measured around nineteen percent slower. That trial studied experienced developers on mature codebases, so the number does not transfer directly to a prototype — but the lesson does. Measure by poking, not by how it feels.

At prototype scale, poking is the entire quality system. Later it matures into code review and automated tests, and it is the same instinct either way.

## Process

**1. Take the acceptance criteria as the first list.** Every "Given / When / Then" in the requirements document and the feature documents is a poke someone already wrote down for you. Work through them one at a time and record what actually happened, not what should have happened.

**2. Then run the standard moves.** These catch what the criteria miss, and they are the same for every app:

| Move | What it catches |
| --- | --- |
| Click every control on the screen, including the ones you did not ask for | Buttons that do nothing |
| Type a very long answer into every text field | Layouts that break under real input |
| Leave everything empty and look at what shows | Blank areas where a helpful line should be |
| Delete everything you entered | Empty states that were never designed |
| Refresh the page in the middle of a task | Data that was never saved |
| Enter the same thing twice | Duplicates nobody guarded against |
| Make the window narrow, or open it on a phone | Layouts that only work on a laptop |
| Do the main action, then immediately do it again | State that was not reset |

**3. Record every result, including the ones that passed.** A poke that passed is information — it is the thing you will not re-test after the next patch, and it is what tells you whether a later change broke something that used to work.

**4. Name the layer for every failure.** Front end for what is seen and touched, back end for rules and calculations, database for what should have survived the refresh, services for anything outside the app. Naming the layer is what makes the repair aimable, and `write-app-fix-prompt` needs it.

**5. Do not fix anything in this session.** Finding and repairing at the same time makes it impossible to tell how much was actually wrong. Finish the list first.

## Output

Write to `build-docs/08-test-log.md`.

```markdown
# Poke log: <app name>

**Built from:** <06-build-prompt.md, or step <n> of 07-build-plan.md>

## Acceptance criteria
| Criterion | What should happen | What happened | Verdict |
| --- | --- | --- | --- |
| AC-3 | <given, when, then> | <what you observed> | pass / fail |

## Standard moves
| Move | What happened | Verdict |
| --- | --- | --- |
| Long text in every field | | |
| Refresh mid-task | | |
| Everything empty | | |
| Narrow window | | |

## Failures found
| # | Symptom, as a person would describe it | Layer | Severity |
| --- | --- | --- | --- |
| 1 | <what the person sees going wrong> | front end / back end / database / services | blocks use / annoying / cosmetic |

## Passed, and not to be re-tested unless something near it changes
- <what worked>
```

## Rules

- Record what happened, not what should have happened. "Works as expected" is not an observation; describe what you saw.
- Never mark a criterion as passing without performing it. Reading the code and concluding it would work is not a poke.
- Describe failures as a person would describe them, not as a diagnosis. "The bars do not move when I change a score" is usable; "the state update is not propagating" is a guess about the cause, and guesses about the cause belong in `write-app-fix-prompt`.
- Order the failures by severity, because the next skill fixes them one at a time and the order matters.
- Do not patch anything here.

## You know it worked when

Every acceptance criterion has an observed result, the standard moves have all been run, and every failure has a symptom in plain language and a named layer.
