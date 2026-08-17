---
name: use-git-safely
description: Help the user save, protect and recover their work with git, including undoing mistakes and getting back work that seems lost. Use when the user says "I lost my work", "how do I undo this", "I'm scared to change this", "git is confusing", "I broke something and want to go back", "how do I save my progress", "revert this", "I committed the wrong thing", or is about to attempt something risky in a project under version control.
---

# Use Git Safely

Keep the user's work recoverable, and get it back when something has gone wrong.

## Before anything else

When the user reports a problem, run `git status` and `git log --oneline -10` and read the actual state before offering any advice. Most git panic comes from not knowing what state the project is in, and half of the reported disasters turn out to be nothing.

Then ask the one question that determines everything: **has the work been committed?** Committed work is almost always recoverable. Uncommitted work sometimes is not. The answer changes which of the sections below applies.

## The habit that prevents most of this

Commit whenever something works, not when something is finished. A commit is a save point, and there is no cost to having many of them.

```bash
git add -A && git commit -m "Booking form saves to the database"
```

Before trying anything uncertain, work on a branch. If the experiment fails, the branch is abandoned and nothing is lost.

```bash
git switch -c try-new-approach
```

## Recovery table

Read the situation column, check the state with `git status` first, and confirm with the user before running anything in the last column.

| Situation | What to run | What it does |
| --- | --- | --- |
| Want to see what changed | `git status` then `git diff` | Shows modified files and the changes inside them |
| Changed a file, want the last committed version back | `git restore path/to/file` | **Permanently discards** the uncommitted changes in that file |
| Added a file to the staging area by mistake | `git restore --staged path/to/file` | Unstages it; the changes themselves are kept |
| Last commit message is wrong | `git commit --amend -m "Better message"` | Rewrites the last commit. Only if it has not been pushed |
| Committed too early, want the changes back as unsaved edits | `git reset --soft HEAD~1` | Removes the commit, keeps every change in the files |
| Need to undo a commit that others already have | `git revert <commit-hash>` | Adds a new commit that reverses the old one. Safe on shared branches |
| Want to set the work aside briefly | `git stash` then later `git stash pop` | Stores uncommitted changes and restores the last commit |
| A commit seems to have disappeared | `git reflog` | Lists everything the branch has pointed at, including commits no longer reachable |
| Recover a commit found in the reflog | `git switch -c recovered <hash>` | Puts that commit on a new branch, changing nothing else |

## Rules

- Never run a command that discards uncommitted work — `git restore`, `git reset --hard`, `git clean` — without first showing the user what will be lost and getting explicit confirmation. Git does not keep a copy of uncommitted changes, so this is genuinely irreversible.
- Before any risky operation, offer to take a snapshot first: `git add -A && git commit -m "Snapshot before <operation>"`. An unwanted commit is trivial to remove; lost work is not.
- Never use `git push --force` on a branch anyone else might have. Where history really must be corrected on a shared branch, use `git push --force-with-lease`, and explain what it does before running it.
- Prefer `git revert` to any form of reset once a commit has been pushed.
- Do not offer a rebase, an interactive rebase or a cherry-pick as the answer to a beginner's problem. There is nearly always a simpler command that solves the actual difficulty.
- When work looks lost, check `git reflog` before concluding anything. Commits stay recoverable there for weeks after they stop being visible in the log.

## If work is genuinely gone

Say so plainly rather than suggesting increasingly unlikely recovery attempts. Then check the two places it might still exist: the editor's local history, and any test run or terminal output that captured the content. After that, help reconstruct it, and set up the commit habit above so it does not happen twice.

## Output

This skill usually acts rather than producing a document. Where a recovery took more than a couple of commands, write what happened to `ai-workspace/git-recovery-<date>.md`: the situation, the commands run, and what to do differently next time.

## You know it worked when

The user knows what state their project is in, the work they were worried about is either recovered or confirmed as unrecoverable without ambiguity, and they know which command to run next time before the risky operation rather than after it.
