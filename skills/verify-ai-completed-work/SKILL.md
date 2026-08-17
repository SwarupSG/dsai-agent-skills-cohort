---
name: verify-ai-completed-work
description: Check whether an AI agent's report of completed work is actually true, by gathering evidence for each claim instead of asking the agent again. Use when the user says "it says it's done — is it", "verify this actually works", "check the AI's work", "did it really do what it said", "the tests supposedly pass", "I don't trust this result", or has just received a completion summary and wants it independently confirmed.
---

# Verify AI-Completed Work

Take an agent's report of finished work, break it into individual claims, and check each one against evidence.

## The principle

An assistant's confidence tells you nothing about whether the work is correct. "I've implemented the feature and all tests pass" is a sentence the assistant can produce whether or not it is true, and asking it "are you sure?" only produces another sentence. Verification means going and looking.

Note also that the assistant that did the work is the worst judge of the work. Where possible, run this in a fresh session.

## Process

**1. Break the report into separate claims.** A completion summary usually contains four or five, bundled into a paragraph. Write them out individually. Typical claims are: a file was created or changed, a function behaves in a particular way, the tests pass, an error case is handled, and nothing else was affected.

**2. For each claim, name the evidence that would settle it**, then go and get that evidence yourself:

| Claim | Evidence |
| --- | --- |
| "I created the file" | Read the file. Check it has real content, not a placeholder. |
| "The tests pass" | Run the test command and read the output. Check how many tests ran — a suite that runs zero tests also reports no failures. |
| "The function handles empty input" | Find the code path that handles it. Run it with empty input. |
| "It works end to end" | Perform the action a user would perform, and observe the result. |
| "I didn't change anything else" | Check what actually changed across the whole project, not just the files that were mentioned. |

**3. Look specifically for the four common failure patterns.**

- *Written but not wired up.* The code exists and is never called.
- *Passing because it does not run.* A test that is skipped, or a suite that matched no files.
- *Handled by suppression.* An error case "handled" by catching the error and doing nothing.
- *Collateral change.* Files edited that the summary does not mention.

**4. Mark each claim** as verified, unverified, or false. "Unverified" is an honest and common outcome, and it is different from false — use it when you could not obtain the evidence, and say why.

**5. Report without fixing.** If the claims fail, say so and stop. Repairing the work is a separate decision the user makes.

## Output

Write to `ai-workspace/verify-<task-slug>.md`.

```markdown
# Verification: <what was claimed to be done>

**Overall:** <verified / partly verified / not verified>

## Claims checked

### <the claim, quoted from the report>
- **Evidence sought:** <what would settle it>
- **What I found:** <what you actually observed, including command output>
- **Verdict:** verified / unverified / false

## Problems found
- <what is wrong, and where>

## Not checked
- <claim you could not test, and what would be needed to test it>
```

## Rules

- Never accept the agent's own restatement as evidence. Asking it again produces text, not proof.
- Quote actual output — command results, file contents, error messages. A verdict with no observed evidence behind it is itself an unverified claim.
- Report failures plainly and without softening. This skill exists because completion reports are optimistic, and a verification report that is also optimistic is of no use.
- If everything checks out, say so clearly and briefly.

## You know it worked when

Every claim in the report carries either a piece of observed evidence or an explicit note that it could not be checked, and the user knows which of the two applies to each one.
