---
name: choose-tech-stack
description: Choose the scaffold to start from and record the four layers of the resulting stack, turning what and why into how. Use when the user says "what should I build this with", "which stack", "pick a scaffold", "what shape is my app", "which technology do I use", "which framework should I use", "do I need a database", or has requirements ready and needs a starting point rather than a blank page.
---

# Choose the Tech Stack

Choose a proven starting point for the app, and write down the stack it brings with it.

**Step 5 of the pipeline, and the first step where how is allowed.** Reads `build-docs/02-requirements.md` and `04-first-feature.md`; produces `build-docs/05-stack.md`, which `write-ai-build-prompt` and `plan-build-steps` read next.

The module calls the five categories below the **shapes**, and the starting points inside them **scaffolds**.

## Why start from a scaffold

Professionals rarely start from a blank page. They start from a template of the right shape and adapt it — the stack already chosen, the structure already set, the beginner traps already avoided. A scaffold is that starting point, and each one in the course catalogue comes with a ready-made build prompt written by someone who has built that shape before.

The catalogue is Scaffold Studio, at **https://scaffolding-applications.vercel.app/** — twenty-four scaffolds across five shapes. The full catalogue with stacks and use cases is in `reference/scaffold-catalog.md` in this skill's folder; read it when you need to compare options within a shape.

## Process

**1. Name the shape first, not the technology.** Ask what the app fundamentally is. One of these five:

| Shape | What it is | Typical case |
| --- | --- | --- |
| A · AI applications | The model is in the loop, doing judgement work | Document questions and answers, AI generators, tool-calling agents |
| B · Data apps and model demos | A dashboard, or a shareable demonstration of a model | "My analysis is now an app" |
| C · Websites and dynamic web apps | Pages and interaction, no model required | Landing pages, content sites, interactive tools |
| D · No-interface apps | Something that runs without a screen | Command-line tools, chat bots, scheduled jobs, automation |
| E · Teaching and walkthrough repositories | Code written to be read and explained | Lesson repositories, minimal reference examples |

Check the answer against `01-problem.md`. If the problem document concluded that nothing here needs judgement, shape A is the wrong answer no matter how appealing it sounds.

**2. Pick the scaffold within the shape.** Open the catalogue reference and compare. Entries marked ready are backed by a working reference repository today; entries marked soon have the prompt but not yet the repository. For a first build, prefer a ready one.

**3. Read what each part of its stack does.** Do not skip this because the names are unfamiliar — this is the step where the vocabulary from the module attaches to something real. For each technology in the scaffold, write one line saying which of the four layers it serves and what job it does there.

**4. Fill in the four layers for this app.** Every app has the same four, and naming yours is what lets you aim a patch at the right one later.

| Layer | The question | Prototype answer | When it grows |
| --- | --- | --- | --- |
| Front end | What does the person see and touch? | | |
| Back end | Where do the rules and calculations run? | | |
| Database | What survives a refresh? | Often the browser's own storage | A real database |
| Services | What comes from outside the app? | Often empty, deliberately | An AI model, email, payments, sign-in |

**5. Check whether the prototype answers are still enough.** Four signals say they are not, and each one has a consequence for the table above:

- Other people will use it, so accounts and privacy matter, and the services layer gains a sign-in provider.
- The data matters and needs backing up, so the database layer stops being browser storage.
- It has to be reachable reliably rather than living in a browser tab, so hosting becomes a real decision.
- Changes keep breaking things that used to work, which is a signal for tests rather than for a different stack.

If none apply, say so and keep the prototype answers. Adding a database to an app that does not need one is a common way a first build stalls.

**6. Consider the add-ons.** Three toggle onto any scaffold: an assistant configuration carrying the project's rules and skills, a testing setup answering "how do I know it still works", and a set of evaluation questions answering "how do I know my AI app is any good". The third is what separates a demonstration from a product, and it applies only to shape A.

**7. Copy the scaffold's ready-made prompt** into the document, unchanged. `write-ai-build-prompt` layers the user's own five parts on top of it.

## Output

Write to `build-docs/05-stack.md`.

````markdown
# Stack: <app name>

## Shape
<A / B / C / D / E> — <why this shape and not the neighbouring one>

## Scaffold
**<scaffold name and number>** — <ready / soon>
<one line on what it is for>

## The four layers
| Layer | In this app | What it does here |
| --- | --- | --- |
| Front end | | |
| Back end | | |
| Database | | |
| Services | | |

## What the scaffold decided for me
- <technology> — <the layer it serves and the job it does>

## What I still decide
- <the choices the scaffold leaves open>

## Do I need more than a prototype stack?
<which of the four signals apply, or "none — browser storage is enough">

## Add-ons
<assistant configuration / testing / evaluations — which are being taken, and why>

## The scaffold's ready-made prompt
```text
<copied unchanged from Scaffold Studio>
```
````

## Rules

- Shape before technology, always. A user who opens with "should I use React or Python" is being asked the wrong question, and naming the shape answers it for them.
- One line per technology saying what it does. A stack list with no explanation is a list the user cannot use when something breaks.
- Do not add a database, accounts or a model because they seem professional. Each is added when a named signal from step five demands it, and not before.
- Copy the scaffold's prompt unchanged. Editing it here and again in the brief loses track of which decisions came from where.
- If nothing in the catalogue fits, say so plainly and write the four layers from scratch. A forced match to the wrong shape is worse than no scaffold.

## You know it worked when

The user can name their shape, name their scaffold, say what each of the four layers holds in their app, and explain in one sentence what each technology in it is for.
