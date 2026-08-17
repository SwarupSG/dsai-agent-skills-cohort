---
name: create-a-new-ai-skill
description: Guide the user through writing a new skill of their own, from identifying the repeated task to testing that the skill actually triggers. Use when the user says "make this a skill", "I keep doing this — can we save it", "write a skill for X", "how do I create my own skill", "turn this prompt into a skill", "add this to my skill library", or has just finished a piece of work they expect to repeat.
---

# Create a New AI Skill

Help the user turn something they do repeatedly into a skill their assistant loads automatically.

## What a skill is, in practical terms

A skill is one folder containing one file called `SKILL.md`. The file has a short header giving the skill a name and a description, followed by instructions written for the assistant. The description is the only part the assistant reads when deciding whether the skill applies to what the user just said, which makes it the most important part of the file by a wide margin.

Skills live in `~/.claude/skills/<skill-name>/SKILL.md` on macOS and Linux, and in `%USERPROFILE%\.claude\skills\<skill-name>\SKILL.md` on Windows.

## Process

**1. Check it is worth writing.** Ask what they did, and how often they expect to do it again. A skill earns its place when the task recurs, has a repeatable shape, and currently requires the user to re-explain the same context each time. A task done once does not need a skill, and saying so is a legitimate outcome of this conversation.

**2. Name the trigger phrases.** Ask how they would ask for this if they had forgotten the skill existed. Collect five or six real phrasings in their own words. These go directly into the description, and they are the reason the skill will fire when it is needed.

**3. Name the output.** What file does this produce, and where does it go? A skill that only changes the tone of a reply is hard to tell apart from ordinary conversation. A skill that writes `ai-workspace/something.md` produces evidence that it ran.

**4. Write the steps as instructions to the assistant**, in the imperative. Number them. Each step should be an action, not a description of a quality. Where a step involves a judgement call, say what the judgement is and give the rule for making it.

**5. Add the rules that stop it going wrong.** These come from the times the task has previously gone badly — the thing the assistant does too eagerly, the section it always pads, the step it skips. Ask the user directly what usually goes wrong.

**6. Write the file, then test it cold.** Open a new session, use one of the trigger phrases from step two, and see whether the skill loads. If it does not, the description is the problem, not the body.

## The file to write

```markdown
---
name: <lowercase-with-hyphens, matching the folder name>
description: <One sentence saying what it does. Then: "Use when the user says"
  followed by five or six real trigger phrases in quotation marks, plus the
  situations where it applies.>
---

# <Skill Name>

<One or two sentences on what this produces.>

## Process
1. <action>
2. <action>

## Output
Write to `ai-workspace/<name>-<slug>.md` with this structure:
<the template>

## Rules
- <the constraint that stops the known failure>

## You know it worked when
<the observable result>
```

## Rules

- The description carries the trigger phrases. A description that only summarises the skill will not fire reliably, no matter how good the body is.
- Keep the body under about 150 lines. If it is longer, move the detail into a separate file in the same folder and refer to it, so it is read only when needed.
- Write instructions to the assistant, not documentation about the skill. "Ask the user for X" rather than "this skill asks for X".
- One skill, one job. If the skill has an "and" in its purpose, it is two skills.
- Do not write the skill for the user without asking them steps two, three and five. Those answers are the parts you cannot infer, and a skill built without them is a generic template.

## You know it worked when

The user opens a new session, describes the task in their own words without naming the skill, and it loads.
