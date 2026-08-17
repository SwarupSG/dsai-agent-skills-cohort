---
name: write-work-handover-note
description: Write a handover note capturing the state of unfinished work so a later session, or another person, can resume without rediscovering everything. Use when the user says "I'm stopping here", "write a handover", "save the state of this", "pick this up tomorrow", "I'm running out of context", "hand this off to someone else", or is ending a working session partway through a task.
---

# Write a Work Handover Note

Capture the state of in-progress work in a file that lets the next session start where this one stopped.

## Why this exists

Conversations end, and everything held only in the conversation ends with them. The next session starts blind: it does not know what was tried, what failed, which decisions were already settled, or which of the half-finished files are intentional. Without a handover, the first hour of the next session is spent reconstructing the last hour of this one, often by repeating work that was already ruled out.

## Process

**1. Review what actually happened in this session.** Work from the files that changed and the commands that ran rather than from your summary of your own work. Where you are unsure whether something was finished, check.

**2. Separate finished from in-progress from broken.** These three need different treatment by the next session, and blurring them is the most damaging thing a handover can do. A half-written file described as "done" costs the next session more than no handover at all.

**3. Write down the decisions and the reasons.** Anything settled during the session — an approach chosen, a library rejected, a structure agreed. Without the reason, the next session reopens the question and may decide differently, leaving the project half in each approach.

**4. Record what was tried and did not work.** This is the highest-value section and the one most often left out. A failed approach with no record is an approach the next session will try again.

**5. Name the exact next step.** Not "continue the feature" but the specific file, the specific change, and how to tell it worked. The next session should be able to act on the first line of this section without deciding anything.

**6. Note what a fresh session would get wrong.** Anything surprising, misleading, or contrary to appearances: a file that looks unused but is not, a test that fails for an unrelated reason, a naming pattern that has an exception.

## Output

Write to `ai-workspace/handover-<topic-slug>.md`. If a handover for this topic already exists, add a new dated section at the top rather than overwriting the earlier one — the history of attempts is part of the value.

```markdown
# Handover: <what is being worked on>

**Date:** <date> · **Status:** <one line: where this stands>

## The goal
<what the finished work looks like, in one or two sentences>

## Done and verified
- <what is finished, and how it was confirmed>

## In progress
- `path/to/file` — <what is half-done, and what state it is in>

## Broken right now
- <what does not work, the error, and whether it was caused by this session>

## Decisions made, and why
- <decision> — <the reason, so it does not get reopened>

## Tried and rejected
- <approach> — <why it failed, so nobody repeats it>

## Next step
<the specific file, the specific change, and how to tell it worked>

## What a fresh session would get wrong
- <anything misleading about the current state of the project>

## How to run and test this
<the actual commands>
```

## Rules

- Never describe unverified work as done. If you did not confirm it, it goes under "in progress" with a note saying it was not checked.
- Name real file paths. "The main component" is not resumable.
- Include the failures. A handover that reads as though everything went smoothly is hiding the useful part.
- Keep it under two pages. The next session has to read all of it.

## You know it worked when

A session that has never seen this project can read the note and take the next step without asking a question.
