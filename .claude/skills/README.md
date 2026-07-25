# Vendored Claude Skills

Skills in this directory are picked up automatically by Claude Code for this
project. They are vendored (committed directly) rather than installed via
`/plugin`, so they survive ephemeral sessions and are versioned with the repo.

## Sources

| Source | Commit | Skills |
| --- | --- | --- |
| [anthropics/skills](https://github.com/anthropics/skills) | `b29e7cf` | 10 |
| [obra/superpowers](https://github.com/obra/superpowers) v6.2.0 | `3dcbd5c` | 14 |

## Official (anthropics/skills)

| Skill | Purpose |
| --- | --- |
| `algorithmic-art` | Generative art with p5.js — flow fields, particle systems, seeded randomness |
| `brand-guidelines` | Apply consistent brand identity across generated output |
| `canvas-design` | Visual design to `.png` / `.pdf` (bundles fonts — ~5.6 MB) |
| `doc-coauthoring` | Collaborative long-form document drafting and revision |
| `internal-comms` | Internal announcements, updates, and org communications |
| `mcp-builder` | Build MCP servers that wrap external APIs |
| `slack-gif-creator` | Animated GIFs within Slack's size constraints |
| `theme-factory` | Generate and apply cohesive UI themes |
| `web-artifacts-builder` | Complex HTML artifacts with React, Tailwind, shadcn/ui |
| `webapp-testing` | Drive and test web apps via browser automation |

## Community (obra/superpowers)

| Skill | Purpose |
| --- | --- |
| `brainstorming` | Structured idea generation before committing to an approach |
| `dispatching-parallel-agents` | Fan work out across multiple concurrent agents |
| `executing-plans` | Work through a written plan step by step |
| `finishing-a-development-branch` | Wrap up a branch: cleanup, checks, merge prep |
| `receiving-code-review` | Process and act on review feedback |
| `requesting-code-review` | Prepare a change for effective review |
| `subagent-driven-development` | Delegate implementation chunks to subagents |
| `systematic-debugging` | Disciplined root-cause debugging over guess-and-check |
| `test-driven-development` | Red/green/refactor discipline |
| `using-git-worktrees` | Parallel branches via worktrees |
| `using-superpowers` | Entry point explaining the superpowers workflow |
| `verification-before-completion` | Verify work actually functions before calling it done |
| `writing-plans` | Author implementation plans worth executing |
| `writing-skills` | Author new skills |

## Not vendored

Seven official skills — `docx`, `pdf`, `pptx`, `xlsx`, `frontend-design`,
`skill-creator`, `claude-api` — already ship with the Claude Code environment.
Vendoring them here would shadow the built-in versions, so they were skipped.

The superpowers **hooks** (`hooks/` in the upstream repo) were also skipped.
They alter harness behavior and require wiring into `settings.json`; the skills
work without them.

## Updating

```bash
git clone --depth 1 https://github.com/anthropics/skills.git /tmp/upstream-official
cp -r /tmp/upstream-official/skills/<name> .claude/skills/
```

## A note on trust

Skills can execute code in Claude's environment. The superpowers skills are
third-party. At vendoring time the 18 bundled scripts were scanned and none
made outbound network calls, but re-check the diff when updating.
