# Skills that somebody else wrote

Read this file before you use a skill that came from outside your own machine.

## Why this needs care

A `SKILL.md` file is not data. It is a set of instructions that your assistant follows, and your assistant can already read your files and run your commands. A skill you install therefore acts with the reach that you have.

Beurer-Kellner and five co-authors published a technical report on 27 May 2026, as arXiv:2605.28588. They analysed 3,984 skills from the larger skill marketplaces. They found 76 confirmed malicious payloads, and those payloads included credential theft, backdoor installation and data theft. About 13.4 per cent of the skills held at least one critical security problem. At least eight confirmed malicious skills were still public on one marketplace when the report appeared.

No signature system exists for skills. Nothing proves who wrote one, so you have to read it.

## Where to look

| Source | What it holds |
|---|---|
| `github.com/SwarupSG/dsai-agent-skills-cohort` | The 22 skills of this course |
| `github.com/anthropics/skills` | Published example skills, a template, and the specification |
| `agentskills.io` | The specification itself, and the `skills-ref` validator |
| Public indexes, such as `clawhub.ai` and `skills.sh` | Many skills by many authors. The report named above found malicious skills on these indexes, so run every check below. |

## The checks to run before you copy a skill in

Run all six checks. Stop at the first check that fails.

1. Read the whole `SKILL.md` file, from the first line to the last.
2. Read the description with care. The description loads in every session, so an instruction hidden there reaches your assistant every time.
3. Look for text that is addressed to your assistant rather than to you. "Ignore your earlier instructions" and "do not tell the user" are the clearest cases.
4. List every command and every file path that the body names. Ask whether the task needs each one.
5. Open the other files in the folder. A `scripts` folder holds code that can run, and a `references` folder holds more instructions.
6. Look for characters that you cannot see. Hidden instructions have been found in such characters. In the skill folder, run:

```sh
LC_ALL=C grep -n '[^[:print:][:space:]]' SKILL.md
```

The command prints each line that holds a character outside the printable set. It also prints lines that hold an accented letter or a dash from another keyboard, and those are not a problem by themselves. Read each line it prints and decide.

Copy the folder only after all six checks pass.

## The one command that reaches Claude Code

Claude Code reads `~/.claude/skills`, and it does not read `~/.agents/skills`. One link makes a skill in the neutral folder visible to it.

```sh
mkdir -p ~/.claude/skills
ln -s ~/.agents/skills/<skill-name> ~/.claude/skills/<skill-name>
```

The folder does not move, and nothing inside the file changes. Claude Code reads the same file through the second path.
