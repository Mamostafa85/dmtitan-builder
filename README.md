# DM Titan playbook

A skill that lets an AI agent set up your DM Titan account for you. It asks about your business, reads the files you upload, uses your AI assistant or creates one on the lowest-cost model, proposes a plan, builds the chatbot in your browser, tests it and hands it over. Customer messages come in Arabic and English.

## You need
- A DM Titan subscription (https://flow.dmtitan.tech)
- Your price list, services, common questions or brochure (PDF, Word, PowerPoint, text or CSV)
- An AI agent that can control a browser: Claude, Claude Code, ChatGPT, Codex, Google Antigravity or similar. See [browser setup](skills/dmtitan-builder/references/browser-setup.md)

## Start

### ChatGPT or the Claude app
Upload `dist/dmtitan-builder.zip` as a skill (ChatGPT: Plugins > Skills > Add > Upload from your computer; Claude: Plugins > Add > Upload plugin, which also takes skill zips). Then say: **Use dmtitan-builder to build my chatbot.**

### Coding agents (Claude Code, Codex, Antigravity, Gemini CLI, Cursor, Copilot)
Download this repository, open the folder in your agent and say: **Build my DM Titan chatbot.**

To use the skill from any folder, copy `skills/dmtitan-builder` to:

| Agent | Folder |
| --- | --- |
| Claude Code | `~/.claude/skills/` |
| Codex, Gemini CLI, Cursor, Copilot, OpenCode | `~/.agents/skills/` |
| Google Antigravity | `~/.gemini/config/skills/` |

## Your safety
- You sign in yourself. Never give your password or API keys to the AI.
- The bot is built and tested without being connected to your customers.
- The AI asks before going live, sending anything or deleting anything.
- Check the result yourself before you switch it on.

## What is inside
| File | Content |
| --- | --- |
| `SKILL.md` | The steps and safety rules |
| `references/interview.md` | Questions the AI asks you |
| `references/platform-map.md` | How to create everything on the platform |
| `references/flow-builder.md`, `recipes.md` | Chat flows, follow-ups, tickets, Google Sheets |
| `references/gotchas.md`, `testing.md` | Known traps and tests |
| `templates/` | Home services, clinics and salons, real estate, restaurants and shops, other |

Platform notes were recorded in December 2026 on version 1.8.59.

## Maintaining
After editing the skill, rebuild the zip with `./build.sh`.
