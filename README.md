# 4humans

The anti-meat-proxy skill set. Everything you need to be productive, continue to learn things yourself, and stay in the loop.

## Skills

| Skill | What it does | Claude Code | opencode | Pi |
| --- | --- | --- | --- | --- |
| [agent-topics](claude/agent-topics/skills/agent-topics/SKILL.md) | Keep conversations manageable and profound. Go as far as you want to go on each topic until you have a precise decision. Split a discussion into topics, one subagent per topic. Chat with each agent directly; they idle between messages and report back only when told to wrap. | ✅ | 🚧 in progress | 📝 planned (needs an extension) |
| [walk-me-through](claude/walk-me-through/skills/walk-me-through/SKILL.md) | Teach a senior developer one subject (architecture, data, business rules, a ticket or a PR) in 3-5 short turns, with a quiz before each new turn and pickable teaching frameworks. | ✅ | 🚧 in progress | ✅ |
| [polyglot](claude/polyglot/skills/polyglot/SKILL.md) | Chat in your language. Write to each environment (Jira, Slack, GitHub, code) in the language its readers use. Set two languages once; rules load in every session and learn each new environment with no extra fetches when possible. | ✅ | 🚧 in progress | ✅ |
| [plan-epic](pi/skills/plan-epic/SKILL.md) | Turn a placeholder ticket and a prototype into an epic you can estimate. It researches the tracker, the prototype and the code, asks you to calibrate its estimation criteria before estimating, checks its assumptions against the code, and drafts 1-3 day tickets with regression lists, rollout and observability tickets, before posting anything. | — | — | ✅ |
| [nickname](claude/nickname/skills/nickname/SKILL.md) | Stay oriented in long sessions. Every commit SHA, ticket key or PR number in prose gets a short nickname that says what it is and where it came from, and the nickname stays the same for the whole conversation. | ✅ | — | — |
| [skill-recording](claude/skill-recording/skills/skill-recording/SKILL.md) | Do a long process once, and make the second time better. Records the goal, tools, setup, caveats and your decisions in one short file while you work, then turns them into a skill that you review. You decide and understand each step. | ✅ | — | — |
| [backlog-planner](claude/backlog-planner/skills/backlog-planner/SKILL.md) | Empty your in-progress and in-review columns. One table by theme with the real state of each ticket and PR, a recommended order, and help with each step. You approve every merge, message and ticket change. | ✅ | — | — |
| [restore-sessions](claude/restore-sessions/skills/restore-sessions/SKILL.md) | Restart your machine without losing your place. Saves every open Claude Code session before the restart and reopens all of them after it, each in its own terminal tab. You see the list before you restart. | ✅ | — | — |

## Install — Claude Code

Add this repo as a plugin marketplace and install the skill:

```sh
claude plugin marketplace add codechriscode/4humans
claude plugin install agent-topics@4humans
claude plugin install walk-me-through@4humans
claude plugin install polyglot@4humans
claude plugin install nickname@4humans
claude plugin install skill-recording@4humans
claude plugin install backlog-planner@4humans
claude plugin install restore-sessions@4humans
```

Or from inside a session:

```
/plugin marketplace add codechriscode/4humans
/plugin install agent-topics@4humans
```

The skill loads as `agent-topics` (prefixed `agent-topics:` in plugin context). Restart your session or run `/reload-plugins` if it doesn't show up right away.

### Manual install (no marketplace)

Copy the skill folder into your personal skills directory:

```sh
git clone https://github.com/codechriscode/4humans
mkdir -p ~/.claude/skills
cp -r 4humans/claude/agent-topics/skills/agent-topics ~/.claude/skills/
```

## Install — opencode (in progress, being tested)

The opencode flavor ships two files per skill, and opencode keeps skills and commands in separate directories, so both get copied:

```sh
git clone https://github.com/codechriscode/4humans
for skill in agent-topics walk-me-through polyglot; do
  mkdir -p ~/.config/opencode/skills/$skill ~/.config/opencode/command
  cp 4humans/opencode/$skill/SKILL.md ~/.config/opencode/skills/$skill/
  cp 4humans/opencode/$skill/command/$skill.md ~/.config/opencode/command/
done
```

`/agent-topics <topics>`, `/walk-me-through <subject>` and `/polyglot <languages>` then work as literal slash commands, and both skills also trigger by phrase.

> Both flavors share the skill name. Install only the flavor for your harness: opencode also reads `~/.claude/skills/`, so having both flavors in directories it scans causes a name collision.

## Install — Pi

The Pi flavor is a Pi package: the repo root `package.json` points Pi at `pi/skills/`, `pi/prompts/` and `pi/extensions/`.

```sh
pi install git:github.com/codechriscode/4humans
```

Run `/reload` in an open session. `/polyglot <languages>`, `/walk-me-through <subject>` and `/plan-epic <epic>` then work as literal slash commands, and the skills also trigger by phrase or with `/skill:<name>`.

plan-epic is Pi-only for now. It needs a tracker the agent can read and write (through an MCP server or a CLI), and drafts everything as local markdown until you ask it to post.

polyglot and walk-me-through ask their questions with `hs_questionnaire`, a tabbed question tool that the package ships in `pi/extensions/`. It is a fork of Pi's `questionnaire` example extension, renamed so it loads next to a copy of the original. In a non-interactive session the skills ask the same questions in plain chat.

agent-topics has no Pi flavor yet. Its Claude Code flavor depends on native background subagents that the user can open and chat with; Pi has no such feature, so the port needs a Pi extension rather than a skill.

> Pi also reads `~/.agents/skills/`. Install only the Pi flavor in directories that Pi scans, so the skill names do not collide.

## For maintainers

After editing a plugin, validate before pushing:

```sh
claude plugin validate .
```

## License

MIT
