---
name: research-topic-with-sources
description: Turn a vague question into a structured, sourced brief that separates what is established from what is contested and what is unknown. Use when the user says "research this", "look into X for me", "what do I need to know about X", "find out whether X", "build me a brief on X", "I need to understand X before deciding", or hands over a broad topic and expects a written answer they can act on.
---

# Research a Topic with Sources

Convert a loose question into a written brief with sources, honest confidence levels, and a stated next step.

## Process

**1. Sharpen the question first.** A vague question produces a vague brief. Before searching anything, restate the question in a form that has an answer, and confirm it with the user. Compare:

- Too vague: *"Research vector databases."*
- Answerable: *"Which vector database should a two-person team pick for a prototype with under one million documents, weighing setup effort against running cost?"*

Ask the user one thing at this stage: what decision will this brief inform? The answer determines what belongs in it. If they do not have a decision in mind, say the brief will be background reading rather than a recommendation, and continue.

**2. State the answer shape.** Before gathering anything, write down what a good answer looks like — a comparison, a yes or no with conditions, a list of options, a timeline. This stops the brief drifting into an undirected summary.

**3. Gather.** Use web search if it is available to you. Prefer primary sources: official documentation, the original paper, the vendor's own pricing page, the maintainer's changelog. Treat blog posts and summaries as pointers to primary sources, not as sources themselves. Record the link for everything you use as you go, not afterwards.

**4. Sort what you found into three buckets**, and keep them visibly separate in the output:

- *Established.* Multiple independent sources agree, or the source is authoritative on its own subject.
- *Contested.* Credible sources disagree. Name who says what and, where you can tell, why they differ.
- *Unknown.* You looked and could not find it, or the question has no public answer yet. Say so explicitly rather than filling the gap with plausible reasoning.

**5. Write the brief and stop.** Do not extend the brief into implementation.

## Output

Write to `ai-workspace/brief-<topic-slug>.md`.

```markdown
# Brief: <sharpened question>

**Decision this informs:** <what the user said, or "background only">

## Short answer
<three to five sentences. If the honest answer is "it depends", say what it depends on.>

## What is established
- <finding> — [source](url)

## What is contested
- <point of disagreement> — <side A and who holds it> vs <side B and who holds it> — [source](url), [source](url)

## What I could not find out
- <question that remains open, and where the answer would come from>

## What would change this conclusion
- <a fact that, if true, would flip or substantially alter the short answer>

## Sources
1. [title](url) — <what it is, and why it can be trusted on this>
```

## Rules

- Every factual claim carries a link. A claim with no source is either removed or moved to a clearly labelled "my reading of this" line.
- Never invent a source, a statistic, a version number or a price. If you are recalling something rather than reading it, mark it as recall and say it needs checking.
- Note the date of anything that goes stale — pricing, model capabilities, library versions, rankings.
- Keep the brief under two pages. If the topic will not fit, narrow the question rather than lengthening the document.
- Expand every abbreviation on first use.

## You know it worked when

Someone who has not read the sources can act on the short answer, and someone who wants to challenge it can go straight to the link that supports the claim they doubt.
