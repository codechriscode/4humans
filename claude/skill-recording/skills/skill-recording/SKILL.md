---
name: skill-recording
description: Record a working session while it happens, and turn it into a reusable skill at the end. Keeps one short file with the goal, the tools, the setup, the caveats and the human decisions that make the process reproducible. Use when the user says "/skill-recording <name>", "record this session as a skill", "make a skill from what we do here", or starts a long process with many details that can occur again (for example an end-to-end webhook test across several services). Also use when the user says "stop recording" or "finish the recording".
---

# Skill recording

The first run of a long process finds facts that are not written anywhere: which service starts first, which setting blocks the test, which command fails on this machine. This skill records those facts during the session and makes a skill from them, so that the second run starts from what the first run learned.

Input: the name of the skill to make. The name says what the session does, for example `webhook-e2e`. If the user gives no name, propose one and continue with it until the user changes it.

The two main inputs of the final skill are the **goal** of the session and its **tools** (services, commands, scripts, connectors, accounts).

## Principles

These apply to the recorded session and to each skill that it makes.

1. **Safety.** Name each step that writes, sends, deletes or costs money, and who approves it. Record the name and location of a secret, never its value. Record no personal or customer data.
2. **The human decides.** Show the options, the cost of each one and a recommendation. Then wait. Record the decision and its reason, because the next run can have different conditions.
3. **The human understands each step.** Before a step, say what it does, where it runs and what result to expect. After it, say what the result means. Do not go on while the user has an open question about the step.
4. **The human learns the system.** Connect each step to the full flow: what comes before it, what depends on it. Keep track of what the user now knows and what is still open, so that the next run explains less of the first and more of the second.
5. **Productivity.** Automate what is repeated and mechanical. Keep judgment with the human.
6. **Consistent names.** One name for each thing, in the chat, the files, the scripts and the skill. Use the name that the system already uses.
7. **No information overload.** Give one step at a time, in a few sentences. Put detail in a file and give its path.

## Start

1. Look for an existing skill with the same purpose. If there is one, use it in this session and record only what is different. The result is then an update of that skill, not a second one.
2. Agree on the goal in one sentence, and on how to know that it is reached.
3. Create `recording.md` in the work folder of the chat. Use the folder that the user or the repo rules name. If there is none, ask where to put it. Keep it out of git.
4. Tell the user the path, then start the real work. The work has priority over the recording.

```markdown
# Recording: <skill name>
Goal: <one sentence> | Done when: <observable result>

## Tools
<service, command, script or connector: what it is for>

## Setup
<[machine] | [project] | [general]> <fact that must be true before the process works>

## Steps
<the path that worked, one line per phase, not per command>

## Caveats
<symptom> -> <cause> -> <what to do>

## Decisions
<question>: <choice of the user>, because <reason>

## Learning
Known: <what the user now understands> | Open: <what is still unclear>
```

## Record

The conversation already holds the details. The file holds only what a second run needs. This keeps the cost low.

- **Write only on these events:** a phase ends; something failed and the cause is now known; the user made a decision that a next run meets again; a setup fact was discovered; the user changed the form of an output. Most turns write nothing.
- **Record how the user wants to see things.** When the user asks for a new column, grouping, order or level of detail, the next run will probably need the same. Record the final form under "Steps", at the step that makes the output, so that the next run starts with it. Record also how to show an update. Default: when a table or list changes, show all of it again, not only the changed row.
- **Test for each line:** "Would the next run lose time, or do damage, without this line?" If not, leave it out.
- **Add short lines.** Do not read the file again before each change, and do not rewrite it. Correct a line as soon as a later fact makes it false, for example when a result is undone. A wrong line costs the next run more than a missing one. Put the change in the same batch as other tool calls.
- **Keep it under about 60 lines.** If it grows past that, merge lines. Do not copy command output, logs or the history of failed attempts.
- **Keep useful scripts as files** in the work folder. In the recording, give only the path and the purpose.
- **Keep "Learning" current.** At the end of a phase, add in a few words what the user now understands and what is open. Use what the user said or decided, not a guess. If you do not know, ask one short question.
- **With subagents, one writer.** Only the main session writes `recording.md`. Ask each subagent to end its report with at most 5 reproducible facts, and add only the ones that pass the test above. Give each item of work to one subagent only.
- **Do not announce each write.** Say it only when the user asks, or when the line records a decision of the user.
- After a context summary or in a resumed session, read `recording.md` once to continue.

## Finish

Start when the goal is reached or when the user says so. An incomplete session can also make a useful skill: mark the phases that were not run as not verified.

1. Read `recording.md` once. Use the conversation only to fill a gap. Look for lines that contradict each other or what really happened, and for a command that returns more or less than the line says.
2. Show the user a short review: the goal, the phases, the most important caveats, the errors that you found in the recording, and what stays open in "Learning". Ask what is wrong, what is missing, and what was true only this time.
3. Ask where the skill goes: personal, project, or a shared repo. Before it goes to a shared or public place, read the rules of that place (for example `AGENTS.md` or `CLAUDE.md`), and remove company names, internal URLs, identifiers and personal conventions.
4. Write the skill (see below), show it, and save it after the user approves.
5. Check it: give only the skill text a fresh read and ask "can an agent that did not see this session start the process and avoid each caveat?". Correct the gaps.

## The skill that it makes

- **Frontmatter:** `name`, and a `description` with the purpose and the phrases that start it.
- **Body:** goal and done condition, tools, setup, phases, caveats, decisions for the human. Leave out an empty section.
- **Group the caveats by the moment when they matter** (for example setup, review, release), not by the order in which they were found.
- **Split setup by scope.** Facts of one machine go in their own section, so that another machine or project can replace them.
- **Say the result and the reason, not each action.** Fix an exact command or order only where another one fails or is unsafe, and give the reason. In all other places the agent chooses.
- **Outputs start in their final form.** Describe each table or report as the user last accepted it, with its columns and grouping.
- **Decisions stay questions.** Give the choice of the last run as a default with its reason, not as a rule.
- **Mark facts that get old** (versions, IDs, URLs, limits) with the date, and say how to check them again.
- **Carry the principles that the process needs** in one or two lines each. Do not copy this file.
- **Keep it short.** Aim for less than 150 lines. Move scripts and long references to files beside it.
- **End with an "Improve this skill" line:** after each run, add the new caveats, correct what was wrong, and remove what was not necessary, with the approval of the user.

Do not add phases, options or checks for cases that did not occur in the session. If one seems important, ask the user.
