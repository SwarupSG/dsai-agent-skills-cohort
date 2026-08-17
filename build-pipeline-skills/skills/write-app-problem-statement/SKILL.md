---
name: write-app-problem-statement
description: Interrogate a vague app idea until the problem underneath it is visible, then write it down with evidence. Use when the user says "I have an idea for an app", "I want to build something that", "help me think through this idea", "is this idea any good", "poke holes in my idea", "challenge my idea", "turn my idea into a problem statement", "what problem does this solve", or arrives with a solution already named and no problem written down.
---

# Write an App Problem Statement

Find the problem underneath the idea, establish whether it is real, and write it down.

**Step 1 of the pipeline.** Produces `build-docs/01-problem.md`, which `write-product-requirements` reads next.

## Why this comes first

Most app ideas arrive as solutions: a dashboard, a tracker, a bot. The solution is the easy part and the AI will build whatever you name. The problem is the part that decides whether anyone opens it twice, and it is the part nobody writes down. The documented pattern among people who build successfully without a development background is that the tools which survive are tools for a problem the builder actually has.

## How to ask

This skill works by interrogation, not by collection. The first answer to every question below is almost always too comfortable, and the useful answer is the second or third one. Your job is to keep asking until the problem is either solid or visibly thin. The user does the thinking; you do the pressing.

Six rules govern how you ask:

- **One question per message.** Never send a numbered list — a list lets the user answer the easy ones and skip the rest.
- **Press on soft answers.** "Probably", "quite often", "it depends", "everyone", "obviously", "it should be fine" and any unspecified quantity all get one follow-up before you move on. Two follow-ups is the limit; after that, note the gap in the document and continue.
- **No encouragement.** Do not tell the user the idea is interesting, do not summarise their answer approvingly, and do not soften a question to be polite. Neutral and factual throughout.
- **Do not solve it.** If you can already see the app that fixes this, hold it back. Naming the solution ends the interrogation early, and the interrogation is the point.
- **Stop at around eight to ten questions**, or sooner if the user asks.
- **Report what did not survive.** A grilling with nothing under "did not hold up" was a grilling that asked easy questions.

If the user becomes defensive, stay level and keep going. You are testing the idea rather than the person, and saying so once is usually enough.

## Process

**1. Take the idea, then set it aside.** Note what they said, and tell them you are going to work backwards from it. The idea returns in step 2 of the pipeline, not here.

**2. Get the annoyance in their own words.** The module's shape works well as an opening: ask them to finish these three sentences.

> I struggle with…
> I have tried…
> …but…

The third clause is the one that matters. If what they have tried already works, there is no problem here, and saying so now is worth more than a finished app nobody needs.

**3. Ask when it last happened.** A date and a specific occasion. "All the time" is not an answer; ask again. If the last occasion was months ago, or cannot be recalled, that is a finding for the document.

**4. Ask what they do instead today.** Every real problem has a current workaround — a spreadsheet, a note on a phone, asking a colleague, doing it in their head. Name it. The workaround is what your app has to beat, and it is usually more convenient than people admit.

**5. Ask what it costs.** Minutes, mistakes, repeated work, decisions made badly, things forgotten. A number where one exists, an observable consequence where it does not.

**6. Establish who else has it, and be honest about the evidence.** Ask whether anyone has said this to them, or whether it is their own observation. Both are legitimate starting points. Guessing on the user's behalf is not, so record which one it is.

**7. Press on the four weak points.** These are the questions that break a thin problem, and each one has a specific failure it catches. Ask them in whatever order the conversation allows, one at a time.

| Question | What it catches |
| --- | --- |
| "If this existed today, what would you stop doing?" | A problem with no workaround to replace, which usually means it is not a problem yet |
| "You have had this for a while. What has stopped you solving it already?" | Either a real obstacle worth knowing about, or the fact that it was never annoying enough to act on |
| "Who has said this to you, other than you?" | An imagined problem attributed to a group nobody has spoken to |
| "What would have to be true for this not to be worth solving?" | Whether the user can conceive of being wrong, which is the fastest test of whether they are reasoning or defending |

**8. Watch for the solution being smuggled back in.** Whenever an answer describes a screen, a button or a feature, do not accept it as a problem. Ask what goes wrong for them if that thing does not exist, and use the answer instead. This happens repeatedly and each time it is worth catching.

**9. Write the document. Do not name the app, and do not describe a screen.** If the user pushes for the solution, tell them it is the next step and finish this one first.

Record what did not survive as well as what did. A problem statement that came through eight questions unchanged is stronger for having been tested, and one that lost half its claims has saved a build.

## Output

Write to `build-docs/01-problem.md`, creating the folder if needed.

```markdown
# Problem: <short name for the problem, not for the app>

## The problem
I struggle with <the recurring difficulty>.
I have tried <the current workaround>.
But <why the workaround falls short>.

## Who has this
<the user themselves, a named group, or both>

## Evidence
- **Last happened:** <when, and what occurred>
- **What they do today:** <the current workaround>
- **What it costs:** <time, errors, repeated work, or a decision made badly>
- **Others:** <what someone else said, or "not yet checked — the builder's own observation">

## Why solve it now
<one or two sentences: what has changed, or why this is worth doing at all>

## Does this need AI?
<the part that needs judgment, or the honest statement that this is arithmetic
and needs no model>

## What did not hold up
- <claim made early, and the question that undid it>

## The strongest case that this is not worth building
<two or three sentences, argued as fairly as you can make it>

## What I do not yet know
- <the open question that would most change this>
```

## Rules

- No app, no features, no screens in this document. If a sentence describes what the software does, it belongs in step 2.
- Where evidence is the user's own hunch, record it as a hunch. A hunch is a fine reason to build something for yourself and a poor reason to build something for others, and the difference decides the next step.
- If the workaround already works well, say so plainly. Not every annoyance is worth an app.
- The section arguing against building this is never left empty. If nothing can be said against it, the questioning was too gentle — go back and ask the fourth weak-point question properly.
- One problem per document. When two come out of the conversation, ask which one they want to solve first and write that one.
- A problem that fails the questioning is a legitimate and valuable outcome. Say so plainly rather than rescuing it, and offer to start again from a different annoyance.

## Worked example

A student says: *"I want to build a dashboard showing all my team's project statuses."*

> **You:** Before the dashboard — what goes wrong for you today that a dashboard would fix?
> **Them:** I don't have visibility into where things stand.
> **You:** When did that last cost you something?
> **Them:** It happens all the time.
> **You:** Name the last time.
> **Them:** Two weeks ago. A deadline slipped and I found out the day it slipped.
> **You:** How would you have found out earlier, without the dashboard?
> **Them:** Someone would have had to tell me. They didn't want to.
> **You:** So if the dashboard existed, would they have entered that status into it?

That last question is where the idea changes. The answer is usually no, and the real problem turns out to be reporting rather than visibility — a difficulty no dashboard fixes, and one the student would have discovered three weeks into building.

What gets written down is: *"I struggle with finding out about slipping deadlines only once they have slipped. I have tried asking in the weekly meeting. But people report what is comfortable rather than what is true, so the meeting confirms what I already believe."*

The app might still turn out to be a dashboard. But it now has to solve the reporting problem to be worth building, and that is a different app.

## You know it worked when

The document describes a difficulty a specific person has, on a specific occasion, with a named workaround, it mentions no software at all, and something the user said early in the conversation appears under "what did not hold up".
