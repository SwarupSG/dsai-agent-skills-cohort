---
name: create-a-new-ai-skill
description: Guide the user through writing a skill of their own, from checking whether one exists already to testing that it actually triggers. Use when the user says "make this a skill", "I keep doing this — can we save it", or "write a skill for X". Also use when they say "how do I create my own skill", "turn this prompt into a skill", or "add this to my skill library". Also use when they have just finished a piece of work they expect to repeat.
---

# Create a New AI Skill

Help the user turn a task they repeat into a skill that their assistant loads on its own.

## What a skill is, in practical terms

A skill is one folder that holds one file called `SKILL.md`. The file starts with a short header, which gives the skill a name and a description. The instructions for the assistant follow the header.

The assistant reads only the name and the description when it decides whether a skill applies. It reads the rest of the file after it selects the skill. The description therefore decides whether the skill is ever used.

## Where the file goes

Write the file to `~/.agents/skills/<skill-name>/SKILL.md`.

This folder is the neutral one. Four of the common assistants read it, which are OpenCode, Codex, Gemini CLI (command line interface) and Copilot in Visual Studio Code. Claude Code does not read it, and `references/skills-from-elsewhere.md` gives the one command that closes that gap.

On Windows the same folder is `%USERPROFILE%\.agents\skills\<skill-name>\SKILL.md`.

If the user names a different folder, write the file to the folder they name.

## When you cannot reach that folder

Some projects are configured to refuse file writing, and to refuse every path outside the project folder. A session started inside such a project cannot list the folder in step 0, and cannot write the file in step 6. Step 0 lists the folder, so the failure appears before the interview starts.

If a read or a write of the skills folder fails, say that this session cannot reach the home directory. Then ask the user to start a new session from their home directory. On macOS and on Linux they reach it with `cd ~`.

Do not write the skill into the project folder instead. A skill in a project folder goes to everybody who copies that project, and a personal skill does not belong there.

## How to run the interview

Ask one question per message. Send the question, then stop and wait for the answer. Do not send a numbered list of questions, because a list lets the user answer only the easy ones.

If the user answers more than one question in one message, accept those answers. Do not ask those questions again.

Do not draft the file before the user has answered steps 2, 3 and 5. Those three answers are the parts you cannot work out for them.

## Process

**0. Check whether the skill already exists.** List the folders in `~/.agents/skills`, and list any skills folder in the project. Read the description of each skill that looks close to the task. If one of them already does the task, name that skill to the user. Then ask whether they still want their own skill, and continue only if they say yes. Two skills for one job compete with each other for selection.

**1. Check that the task repeats.** Ask what the user did, and how many times they expect to do it again. A skill earns its place when the task repeats, keeps the same shape each time, and makes the user explain the same background again. Say so plainly when a task does not repeat, and write no skill for it.

**2. Collect the trigger phrases.** Ask how the user would ask for this task if they had forgotten the skill existed. Collect five or six phrasings in their own words. These phrasings go into the description, and they are the reason the skill loads when it is needed.

**3. Name the output.** Ask what file the skill produces, and where that file goes. A skill that only changes the tone of a reply is hard to tell apart from an ordinary answer. A skill that writes a file gives the user evidence that it ran.

**4. Write the steps as instructions to the assistant.** Number the steps. Use the imperative. Make each step an action. Where a step needs a judgement, state the judgement and give the rule for making it.

**5. Collect the rules that stop it going wrong.** Ask the user what usually goes wrong when they do this task with an assistant. Turn each answer into one rule.

**6. Write the file, then check it.** Make the folder and write the file. The command `skills-ref validate ~/.agents/skills/<skill-name>` checks the header against the standard, so run it if the user has that tool. Then tell the user to open a new session and to type one of the phrasings from step 2. The skill must load without the user naming it.

## The three criteria for the description

Check the description against these three statements before you finish. All three must be true.

1. It says what the skill does.
2. It says when to use it, in the words the user would actually type.
3. It names the thing the user would mention, so the assistant can match their words to the skill.

## The file to write

```markdown
---
name: <the folder name, repeated here exactly>
description: <One sentence on what the skill does. Then "Use when the user says"
  and five or six real phrasings in quotation marks, and the situations where
  the skill applies. Maximum 1024 characters.>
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
- <the rule that stops the known failure>

## You know it worked when
<the result the user can see>
```

The standard enforces four rules on the `name` field. Keep to all four.

- Use 1 to 64 characters.
- Use lowercase letters, numbers and hyphens only.
- Do not start or end with a hyphen, and do not use two hyphens together.
- Make the value the same as the folder name.

## Safety rules for the skill you write

- Put no password, no key and no access token in a skill. A skill is a plain text file, and people copy it into shared folders and into code repositories. Tell the skill to read the value from the environment instead.
- Put no personal data and no client data in a skill. Name the file that holds the data, and let the assistant read that file when it runs.
- Write no instruction that deletes a file, sends a message, pushes to a code repository or spends money on its own. Write the instruction to ask the user first.
- Where the skill runs commands, list those commands in the `allowed-tools` field of the header. This field is new, and not every assistant acts on it. The OpenCode documentation does not list it at all. It still shows the reach of the skill to the person who reads the file.

## A skill that somebody else wrote

Never copy a skill into a skills folder before you have read all of it. A `SKILL.md` file is a set of instructions that your assistant follows, and your assistant can already read your files and run your commands.

`references/skills-from-elsewhere.md` holds the places to look and the checks to run first. Read that file when the user asks where to find skills, or asks about a skill they found somewhere.

## Rules

- The description carries the phrasings. A description that only summarises the skill does not load reliably, however good the body is.
- Keep the body under 500 lines, which is the limit the standard states. Once the body passes about 150 lines, move the detail into a file in a `references` folder, and name that file from `SKILL.md`.
- Write instructions to the assistant, not notes about the skill. Write "Ask the user for the file name" rather than "this skill asks for the file name".
- Give each skill one job. A purpose with the word "and" in it is two skills.
- Do not rename the folder after you write the file. The `name` in the header has to match the folder name.

## You know it worked when

The user opens a new session, describes the task in their own words, names no skill, and the skill loads.
