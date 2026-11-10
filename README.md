# Data Science and AI Skill Library

Eleven reusable skills for working with AI coding assistants: testing an idea before you commit to it, instructing an assistant so it produces the right thing, and keeping your development work under control. A separate set of eleven skills, [the build pipeline](#the-build-pipeline--eleven-skills-that-run-in-order), carries a single app from idea to working code.

## What a skill is

A skill is a folder containing a single `SKILL.md` file. It holds instructions your AI assistant reads when the work you describe matches what the skill covers. You do not run it like a program and you do not need to memorise anything — you describe your task in plain language, and the assistant picks up the matching skill on its own.

Every skill in this library works with plain text. None of them require you to write Python or install packages.

## Install

Clone the repository, then copy the skill folders into your personal skills directory.

The skills live in **two** folders — `skills/` and `build-pipeline-skills/skills/` — and the commands below copy both. Copying only the first gives you eleven of the twenty-two.

Pick the destination that matches the tool you use. The commands are otherwise identical.

| Your tool | Copy the skills into |
| --- | --- |
| OpenCode, Codex, Gemini CLI (command line interface), or Copilot in Visual Studio Code | `~/.agents/skills/` |
| Claude Code | `~/.claude/skills/` |
| More than one of the above | `~/.agents/skills/`, then add one link for Claude Code |

`~/.agents/skills/` is the vendor-neutral folder, and it is the one this course uses. Four of
the five tools read it. Claude Code is the one that does not, and one link reaches it without a
second copy of the files:

```bash
mkdir -p ~/.claude/skills
ln -s ~/.agents/skills/<skill-name> ~/.claude/skills/<skill-name>
```

**macOS and Linux** — shown for the neutral folder; swap the destination if you use one of the others.

```bash
git clone https://github.com/SwarupSG/dsai-agent-skills-cohort.git
```

```bash
mkdir -p ~/.agents/skills
```

```bash
cp -R dsai-agent-skills-cohort/skills/* dsai-agent-skills-cohort/build-pipeline-skills/skills/* ~/.agents/skills/
```

**Windows (PowerShell)**

```powershell
git clone https://github.com/SwarupSG/dsai-agent-skills-cohort.git
```

```powershell
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.agents\skills"
```

```powershell
Copy-Item -Recurse -Force dsai-agent-skills-cohort\skills\*, dsai-agent-skills-cohort\build-pipeline-skills\skills\* "$env:USERPROFILE\.agents\skills\"
```

To confirm the install worked, run the check script in this repository. It prints how many
skills are visible from the folder you are in, and which instruction file your assistant reads
there. It works on macOS, on Linux, and in the Windows Subsystem for Linux.

```bash
sh dsai-agent-skills-cohort/check-skills.sh
```

You should have twenty-two skills. Then start a new conversation with your assistant and say: *"grill me on this idea — a mobile app that reminds people to water their plants."* If the `stress-test-my-thinking` skill loads and starts asking you questions one at a time, the library is working.

To update later, pull the repository and run the copy command again.

## Using a skill

Describe what you want in ordinary words. You do not need the skill's name:

- *"Poke holes in this plan before I commit to it"* → `stress-test-my-thinking`
- *"The assistant says it's done — check whether that's actually true"* → `verify-ai-completed-work`
- *"I keep having to re-explain my project every time I start a session"* → `prepare-ai-project-context`

If you would rather be explicit, name the skill directly: *"use write-decision-record on this."*

## The eleven skills

### Thinking and generative work

| Skill | Use it when |
| --- | --- |
| `stress-test-my-thinking` | You have an idea, plan or draft and want it challenged before you commit |
| `research-topic-with-sources` | You have a vague question and need a structured, sourced answer |
| `write-decision-record` | You are choosing between options and need the reasoning written down |

### Working with AI assistants

| Skill | Use it when |
| --- | --- |
| `write-clear-ai-instructions` | Your one-line request keeps producing the wrong thing |
| `prepare-ai-project-context` | You are starting a task and the assistant needs to see the right material first |
| `verify-ai-completed-work` | The assistant says the work is finished and you want proof |
| `write-work-handover-note` | You are stopping partway and want the next session to resume cleanly |
| `create-a-new-ai-skill` | You have done the same thing three times and want to capture it |

### Planning and coding practice

| Skill | Use it when |
| --- | --- |
| `break-work-into-small-releases` | The thing you want to build is too big to finish in one go |
| `debug-one-change-at-a-time` | Something is broken and you have been guessing at fixes |
| `use-git-safely` | You are afraid of losing work, or you already have |

## The build pipeline — eleven skills that run in order

`build-pipeline-skills/skills/` carries one app from a vague idea through to working code. Unlike the eleven above, these run in a fixed sequence: each one writes a numbered document into a `build-docs/` folder, and the next one reads it.

| Step | Skill | Writes | Use it when |
| --- | --- | --- | --- |
| — | `start-app-planning` | — | You do not know which step you are on |
| 1 | `write-app-problem-statement` | `01-problem.md` | You have an idea and want the problem underneath it |
| 2 | `write-product-requirements` | `02-requirements.md` | You know the problem and need the full picture written down |
| 3 | `write-feature-specification` | `03-feature-<name>.md` | One feature needs states, edge cases and criteria |
| 4 | `choose-first-feature-to-build` | `04-first-feature.md` | You have several features and no idea which comes first |
| 5 | `choose-tech-stack` | `05-stack.md` | You need a starting point rather than a blank page |
| 6 | `write-ai-build-prompt` | `06-build-prompt.md` | You are ready to paste something into an AI builder |
| 7 | `plan-build-steps` | `07-build-plan.md` | There is more to build after the first feature |
| 8 | `test-ai-generated-app` | `08-test-log.md` | The assistant has built something and says it works |
| 9 | `write-app-fix-prompt` | appends to `08` | Testing found something broken |
| 10 | `decide-prototype-next-steps` | `09-whats-next.md` | The prototype works and you wonder what comes after |

Two of these will argue with you. `write-app-problem-statement` presses on the idea until the problem underneath it is visible, and `choose-first-feature-to-build` tests the candidate features against each other before accepting the one you favour. Both ask one question at a time and record what did not survive. That is deliberate — those two steps are where a build goes wrong in a way no amount of later care recovers.

**Writing the documents that come before a build lives entirely in the pipeline.** Requirements, feature specifications and build plans are not duplicated in the eleven general skills, because those documents work best when each one reads the one before it.

## Where the output goes

Every skill writes its result to a file in an `ai-workspace/` folder inside whatever project you are working in. The build pipeline is the exception: its documents go to `build-docs/`, because they are part of the project rather than notes about it. The folder is created if it does not exist. This means the work survives the conversation: you can reread it, edit it, share it, and commit it alongside your code.

If you do not want these files in version control, add `ai-workspace/` to your `.gitignore`.

## Adding your own

Use the `create-a-new-ai-skill` skill. It walks you through the format, checks that your description will actually trigger, and saves the new skill in the right place. Skills you write are yours; if one turns out to be broadly useful, open a pull request against this repository.

## Credits and licence

See [CREDITS.md](CREDITS.md) for the public repositories that informed the design of this library.

Licensed under the [PolyForm Noncommercial License 1.0.0](LICENSE), with an additional grant from the copyright holder: **you may use these skills in your own work, including work you are paid for and work you do for an employer or a client.** What stays reserved is redistributing the library, selling it, or using it to deliver paid training.
