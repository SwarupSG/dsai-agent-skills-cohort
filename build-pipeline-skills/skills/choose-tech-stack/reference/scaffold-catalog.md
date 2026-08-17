# Scaffold Studio catalogue

Twenty-four scaffolds in five shapes, at **https://scaffolding-applications.vercel.app/**. Open a scaffold to see its stack explained and to copy its ready-made build prompt.

**ready** means a public reference repository backs it today. **soon** means the catalogue entry and prompt exist while the reference repository is still in progress. Prefer a ready scaffold for a first build.

## Shape A — AI applications, where the model is in the loop

| Scaffold | Stack | Use it for |
| --- | --- | --- |
| A1 · FastAPI + Ollama + Postgres [ready] | Local model, no cloud keys | Private or offline AI tools; data that cannot leave the machine, such as health, legal or personnel records |
| A2 · FastAPI + Gemini + Postgres, deployed [ready] | Cloud model, split deployment | Public AI generators with a live address; anything shaped as form, then model, then saved result |
| A3 · Pydantic AI agent + FastAPI [soon] | Tool-calling agent, typed outputs | AI that does things — queries data, calls other services — rather than only answering |
| A4 · FastAPI + pgvector retrieval [soon] | Embeddings stored in Postgres | Document questions and answers inside an app; meaning-based search |
| A5 · n8n + Qdrant + Ollama (Docker) [ready] | Low-code, self-hosted retrieval | Chat with your own documents; knowledge bases where compliance matters |
| A6 · Python Model Context Protocol server [soon] | Model Context Protocol | Extending an AI assistant with your own tools; wrapping an internal service |
| A7 · FastAPI + Gemini vision upload [soon] | Multimodal input plus file storage | Upload a photo or document and have the model read it — receipts, forms, records |
| A8 · FastAPI voice, speech to text and back [soon] | Speech in and out | Voice question-and-answer tools, dictation, language practice |

## Shape B — Data apps and model demonstrations

| Scaffold | Stack | Use it for |
| --- | --- | --- |
| B1 · Streamlit + Postgres [soon] | Python dashboards | Metric views and data exploration; the fastest route from an analysis to an app |
| B2 · Gradio on Hugging Face [soon] | Model demonstration interface | Sharing a model you trained or tuned |

## Shape C — Websites and dynamic web apps

| Scaffold | Stack | Use it for |
| --- | --- | --- |
| C1 · Single-file HTML [ready] | No build step | Landing pages live within the hour, hostable anywhere |
| C2 · Next.js + Markdown content site [ready] | Content written in Markdown | Blogs, documentation and course sites — add a file, push, it is live |
| C3 · FastAPI + HTMX [soon] | Server-rendered, no React | Dynamic data-entry tools and admin panels for people who start from Python |
| C4 · React + Vite single-page app [soon] | Runs in the browser | Rich interactive interfaces on top of any service |
| C5 · Vanilla progressive web app [soon] | Installable, works offline | Phone-installable tools without an app store |
| C6 · FastAPI WebSockets [soon] | Real time | Live chat, streaming AI replies, live dashboards |

## Shape D — No-interface apps

| Scaffold | Stack | Use it for |
| --- | --- | --- |
| D1 · Python Typer command-line tool [soon] | Installable command | Turning a script into a proper command-line tool |
| D2 · Telegram bot [soon] | Chat-channel app | Reminders and question-answering bots — an app in someone's pocket, with no interface to build |
| D3 · Scheduled jobs on GitHub Actions [soon] | Serverless scheduling | "Tell me when this changes" — monitors, scrapers, recurring reports |
| D4 · Slack app (Bolt) [soon] | Workplace bot | Slash commands and daily digests where colleagues already work |
| D5 · Playwright automation [soon] | Browser robot | Automating sites that offer no programmatic access — sign-ins, downloads |
| D6 · Google Apps Script [soon] | No infrastructure at all | Office automation on Sheets and Gmail, with no hosting and no terminal |

## Shape E — Teaching and walkthrough repositories

| Scaffold | Stack | Use it for |
| --- | --- | --- |
| E1 · Single-file FastAPI [ready] | One file, around sixty lines | The complete mental model of a web service; stand-in services; teaching demonstrations |
| E2 · Jupytext module repository [ready] | Numbered lesson folders | Algorithm walkthroughs that build towards a working artefact |

## Add-ons, which toggle onto any scaffold

| Add-on | What it gives you |
| --- | --- |
| Assistant configuration | Rules and skills for your AI coding assistant, adapted to this project |
| Testing setup | Automated tests and a check that runs on every change, answering "how do I know it still works?" |
| Evaluations | Reference questions plus expected answers for an AI app, answering "how do I know it is any good?" — the question that separates a demonstration from a product |

## Where the catalogue does not reach

Four kinds of project point at maintained community starters instead of a scaffold: software-as-a-service products with sign-in and payments, browser extensions, native mobile apps, and desktop applications. If an idea lands in one of those, the honest answer is that this catalogue is not the right starting point.
