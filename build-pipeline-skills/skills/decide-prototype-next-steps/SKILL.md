---
name: decide-prototype-next-steps
description: Work out whether a working prototype has outgrown its scope, and what specifically to add next. Use when the user says "what's next", "my prototype works, now what", "how do I make this real", "can other people use this", "do I need a proper database", "this keeps breaking when I change it", "how do I put this online", or has a finished prototype and is deciding whether to take it further.
---

# Decide the Prototype's Next Steps

Decide whether the prototype is finished, or whether it has outgrown what a prototype can do.

**Step 10 of the pipeline.** Reads everything in `build-docs/`; produces `build-docs/09-whats-next.md`.

The module calls these levels the **rungs of the Builder's Ladder** — prototype, scaffold, then practice.

## The honest first question

Ask whether the prototype is doing its job. If it solves the problem in `01-problem.md` for the person who has it, it may be finished, and finished is a legitimate place to stop. Most personal tools should stay exactly where they are. This skill exists to make the next step deliberate rather than automatic.

## The four signals

A prototype has outgrown its scope when one of these is true. Ask about each directly, and record which apply.

| Signal | What it means | What it needs |
| --- | --- | --- |
| Other people want to use it | Their data is not yours to hold casually | Accounts, and a decision about privacy — the services layer |
| The data matters | Losing it would be a real problem | A real database with backups, rather than browser storage |
| It needs to be reachable reliably | A browser tab is not somewhere it can live | Hosting, and an address that stays the same |
| Changes keep breaking what used to work | You cannot remember everything to re-poke | Automated tests, so the checking happens for you |

If none apply, say so plainly and recommend stopping. Adding accounts to a tool with one user is work that will not be repaid.

## The ladder

The module's three rungs describe what changes as the stakes rise. Each part of the method has a professional descendant, and nothing is abandoned on the way up.

| | Rung 1 · Prototype | Rung 2 · Scaffold | Rung 3 · Practice |
| --- | --- | --- | --- |
| The instruction | A five-part brief | A requirements document with non-goals and testable requirements | Specification, then plan, then tasks |
| Scope control | One job first | Stated non-goals | Tight scoping and do-not-touch zones |
| Quality control | Poke it | The walking skeleton runs | A review checklist and automated tests |
| Your contribution | Taste | Choice | Review |

Your five-part brief does not get thrown away when the app grows. "What is out" becomes non-goals, "what it must do" becomes numbered testable requirements, and "poke it" becomes review and tests.

## Where this leads

The wider practice is called spec-driven development: specifications structured well enough that AI agents execute them directly. [GitHub's Spec-Kit](https://github.com/github/spec-kit) is the emblematic open-source project, and it runs the same sequence this pipeline does — establish the project's rules, specify, plan, break into tasks, then implement. The pipeline you have been using is the entry ramp to that road, and the documents in `build-docs/` are already most of what it asks for.

## Process

1. Read the problem document and ask whether the prototype solves it. Get a direct answer before going further.
2. Ask about each of the four signals in turn.
3. For each signal that applies, name the one specific thing it requires, and what it would cost in effort.
4. Recommend one next step, not four. A prototype that acquires accounts, a database, hosting and tests at once stops working during the transition.
5. Where the recommendation is to stop, say so without softening it.

## Output

Write to `build-docs/09-whats-next.md`.

```markdown
# What comes next: <app name>

## Does the prototype solve the problem?
<direct answer, referring to 01-problem.md>

## Signals
| Signal | Applies? | Evidence |
| --- | --- | --- |
| Other people want to use it | | |
| The data matters | | |
| It needs to be reachable reliably | | |
| Changes keep breaking things | | |

## Recommendation
<one next step — or "stop here, it is finished">

## What that step involves
<what changes, in which of the four layers, and roughly what it costs in effort>

## Deliberately not doing yet
- <the other signals, and why they wait>

## What carries forward
<which documents in build-docs/ become the input to the next round>
```

## Rules

- Recommend one step. A list of four is a way of avoiding the decision.
- "Stop here" is a valid and common recommendation. Say it plainly when it is the right answer.
- Do not recommend accounts, a database or hosting unless a named signal demands it.
- Where the recommendation is more work, say what it costs in effort before the user commits to it.
- Do not start the next step in this session.

## You know it worked when

The user knows whether their prototype is finished, and if it is not, they know the single next thing to do and why that one comes first.
