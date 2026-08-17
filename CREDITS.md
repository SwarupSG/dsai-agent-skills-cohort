# Credits

Every skill in this library was written from scratch for this cohort. No files were copied from the repositories below. They are listed because their published work shaped the format, the conventions and, in several cases, the underlying idea.

| Repository | What we took from it |
| --- | --- |
| [anthropics/skills](https://github.com/anthropics/skills) | The `SKILL.md` file format, the frontmatter convention, and the practice of keeping the main body short and moving detail into supporting files loaded only when needed |
| [google-gemini/gemini-skills](https://github.com/google-gemini/gemini-skills) | Confirmation that the format travels across assistants, which is why nothing here depends on a single vendor's features |
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | The shape of the engineering-practice skills, particularly the idea that a plan should name files and a stopping condition rather than describe intentions |
| [mattpocock/skills](https://github.com/mattpocock/skills) | The demonstration that a personal, version-controlled skill set is worth maintaining, which is the argument behind `create-a-new-ai-skill` |
| [obra/superpowers](https://github.com/obra/superpowers) | The composability principle: small skills that call on each other beat one large skill that tries to do everything |
| [OthmanAdi/planning-with-files](https://github.com/OthmanAdi/planning-with-files) | The central convention of this library, that a skill's output is a file on disk rather than a message in a conversation |
| [snarktank/compound-product](https://github.com/snarktank/compound-product) | The idea that documents produced during a build should feed back into the next round of work |

If you extend this library, keep this file current. Recording where an idea came from costs one line and saves an argument later.
