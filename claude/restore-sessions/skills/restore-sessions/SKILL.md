---
name: restore-sessions
description: Save every open Claude Code session on this machine before a restart (OS update, reboot), and reopen all of them after it, each in its own terminal tab with `claude --resume`. Use when the user says "/restore-sessions", "save my sessions before I restart", "recover all my Claude chats after the reboot", "reopen all my sessions", or asks for a command to bring back the open sessions and their subagents.
---

# Restore sessions

A restart stops every Claude Code process. The conversations stay on disk, but the list of open sessions does not survive: the registry in `~/.claude/sessions/` is keyed by process ID. This skill saves that list before the restart and gives one command to reopen it after.

## Before the restart: snapshot

1. Run the bundled script:

   ```sh
   python3 -I <this skill folder>/snapshot.py
   ```

   It reads the live entries of `~/.claude/sessions/*.json`, finds the transcript of each one in `~/.claude/projects/`, and writes `~/.claude/restore-sessions.sh`. Pass another output path as the first argument if the user wants one.
2. Show the user the printed list: name, folder, and the number of subagent transcripts of each session. Say that the current session is in the list too.
3. Give the user the command for after the restart: `~/.claude/restore-sessions.sh`.

The script resumes each session in the folder where its transcript is stored. That folder can differ from the folder in the registry (for example, when a session started in one repo and was later moved to another). `claude --resume <id>` looks only in the project of the current folder, so the folder must be right.

## After the restart: restore

1. The user opens the terminal app and runs `~/.claude/restore-sessions.sh`.
2. In iTerm2 and macOS Terminal, the script opens one tab per session. In other terminals, it prints one `cd <folder> && claude --resume <id>` line per session for the user to run.

## Subagents

- A restart stops every subagent. No command restarts them as running processes.
- Their transcripts stay on disk, under `<session transcript folder>/subagents/`. A resumed session keeps the conversation in which it started them.
- To continue a subagent, ask the resumed session to send it a message. If that fails, start the work again in a new subagent; it can read the old transcript for context.
- Tell the user this before the restart, so that a subagent that is in the middle of a task gets a chance to finish or to write its state to a file first.

## Limits

- Only interactive sessions whose process is alive at snapshot time are saved. Cloud sessions and sessions on other machines are not in the local registry.
- Run the snapshot as close to the restart as possible. A session opened after the snapshot is not in the script.
