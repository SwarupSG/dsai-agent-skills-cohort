---
name: write-app-fix-prompt
description: Write one fix prompt aimed at one named layer, apply it, and re-test before making the next change. Use when the user says "the app is broken", "this button does nothing", "fix this", "the data disappears when I refresh", "write me a fix prompt", "it looks wrong on my phone", "the AI made it worse", or has a poke log with failures in it and needs them repaired one at a time.
---

# Write an App Fix Prompt

Repair one thing at a time, aiming each change at a named layer, and re-test after each one.

**Step 9 of the pipeline.** Reads `build-docs/08-test-log.md` and appends the results back to it.

In the module this step is called **patching** — the fourth move in Brief → Build → Poke → Patch.

## The pattern

Name the layer, describe the symptom, say what fixed looks like.

Batch three requests together and you cannot tell what caused what. One change, then poke, then the next change. A fix prompt that locates the symptom repairs faster than one that vents about it.

## The patch library

Most prototype failures are one of these. Adapt the wording; keep the structure.

| Symptom | Layer | Paste this |
| --- | --- | --- |
| A button does nothing | Front end | "The [X] button doesn't do anything when I click it. Fix it." |
| Broken on a phone | Front end | "The layout is broken on my phone. Make it mobile-responsive." |
| Numbers or bars do not update | Back end | "The bars don't update when I change a score. Make every score change update the bars immediately." |
| Data vanishes on refresh | Database | "My data disappears when I refresh. Save everything to local storage and load it on startup." |
| Nothing shows in an empty area | Front end | "When there are no entries yet, show a short helpful line instead of a blank area." |
| It fails silently when something goes wrong | Front end plus back end | "When [X] fails, show the person a message saying what happened and what they can do next." |
| You made it worse | — | "Undo the last change — go back to the previous version." |

The undo prompt matters beyond repairs. Knowing that changes are reversible is what gives you permission to experiment.

## Process

**1. Take one failure from the poke log**, the most severe first.

**2. Confirm the layer.** Front end for what is seen and touched, back end for rules and calculations, database for what should survive a refresh, services for anything outside the app. If the poke log named it, check it rather than assuming, because the symptom sometimes appears in a different layer from the cause. Data that vanishes on refresh looks like a front-end problem and is almost always a database one.

**3. Write the fix prompt with three parts**, in this order: what you see happening, which layer it belongs to if you are confident, and what "fixed" would look like. The third part is the one people leave out, and without it the AI decides what fixed means.

**4. Apply exactly one prompt.** Then stop.

**5. Re-poke.** Check the thing you fixed, then check the things near it. AI builders sometimes improve what you did not ask about while applying a patch — a small price at this scale, and the exact reason professionals scope changes and review differences later on.

**6. Record the result in the poke log**, whether it worked or not. Failed patches are worth as much as successful ones, because they stop you trying the same wording twice.

**7. If two patches in a row fail on the same symptom, stop patching.** Say so. Either the symptom is in a different layer than assumed, or the requirement was never specified clearly enough to build. Go back to the feature document rather than trying a third wording.

## Annotation mode

If the AI builder offers annotation mode, use it for anything visual. Click directly on the element and describe the change in plain words. It removes the need to know what anything is called, which is the main obstacle to writing a good front-end fix prompt.

## Output

Append to `build-docs/08-test-log.md`.

```markdown
## Patches

### Patch 1 — <symptom in plain language>
- **Layer:** <front end / back end / database / services>
- **Prompt used:**
  > <the exact text pasted>
- **Result:** fixed / not fixed / fixed but broke something else
- **Re-poked:** <what was checked afterwards, and what happened>
```

## Rules

- One change per patch. This is the rule the whole skill rests on.
- Always say what fixed looks like. Without it the AI chooses, and it will choose something reasonable that is not what you wanted.
- Re-poke after every patch, including the things you did not change.
- Never batch a repair with an improvement. "Fix the button and also make it blue" produces a change you cannot evaluate.
- Record failed patches with their exact wording.
- After two failed attempts on one symptom, stop and go back to the specification rather than trying a third phrasing.

## You know it worked when

The symptom is gone when you repeat the original poke, the things around it still work, and the log shows which prompt did it.
