---
name: backlog-planner
description: Plan the user's tickets that are in progress or in review, and help with each step until those columns are empty. Makes one table by theme with the real state of each ticket and pull request, then works on the items that the user picks. Use when the user says "/backlog-planner", "plan my backlog", "clear my in review and in progress", "what is left on my board", or asks for the updated backlog table.
---

# Backlog planner

Goal: empty the user's "in progress" and "in review" columns. Done when no ticket is there, or each ticket that stays has an owner and a date.

## Rules

- **The user decides.** Ask before each merge, push, comment, review request, message and ticket change. Show the exact text first. A yes covers only the action that the question named.
- **No ticket goes back** to an earlier column, and no ready pull request (PR) goes back to draft, also when it is blocked, unless the user asks for it.
- **Explain first.** Before a decision on a PR, say in plain words what breaks and what the PR changes.
- **One recommendation.** Do not repeat the same option list in each turn.
- **Short name** after each ticket key and PR number, so that the user does not have to remember the numbers.

## Setup: find once, then save

Find these facts in the first run. Save them in a personal or private copy of this skill, not in a public one.

- The ticket tracker, the query for the two columns, and the names and order of the columns.
- The repos that hold the PRs, and the accounts that open PRs for the user (for example bots).
- Where the team asks for reviews, and who can approve.
- What a merge deploys, and how a change gets to production.
- Where local worktrees and notes of earlier work are.

## Tools

- The ticket tracker connector or CLI. Ask for few fields, because ticket rows can be large. Filter by the exact column names: a status category can also return other columns, such as QA.
- `gh search prs "<KEY>" --owner <org>`: all PRs of one ticket. A search by author misses the PRs that a bot or a coworker opened.
- `scripts/pr_state.sh <owner> <repo>:<number> ...` (read-only, needs `gh`): review, merge state, open threads, and the failed checks of the latest run of each check.
- The `agent-topics` skill, if it is installed: one agent per topic. Without it, work on one item at a time.

## Phases

1. **Inventory.** Tickets, then the PRs of each one, then the state of each PR, then worktrees and notes. For a ticket with no PR, read its description and comments.
2. **Plan.** Show one table. Columns: #, Theme, Item, Column, PR, Next step, Depends on. Keep one theme together and sort by the distance to done. Keep the same # for an item in the whole session. Then recommend where to start. Default: finish what is near done, because the list gets shorter fast. Name the high-priority tickets that wait because of this.
3. **Work.** Take one ticket, or a group with the same theme and repo. With several agents, give each PR to one agent only, and ask each one for the facts that the next run needs. A ticket agent owns its items only until the merge, and its "Current state" table stops there. After the merge, the agent of the next step (for example a release agent) owns the deploy and the checks in production.
4. **Close.** After a merge and the user's yes, move the ticket to its next column. Check if the change is in production before you say so.
5. **Update.** When an item changes, get the states again and show the full table, not only the changed row. At the end, compare the columns at the start and now, and list what depends on the user, on other people and on time.

## Caveats

Review
- A fix that skips a bad value can hide that the code picked the wrong record. Before approval, check in data which record the failing cases belong to. Green CI and approvals do not show this problem.
- A "changes requested" review stays after the fix. Compare the last commit time with the review time, then ask the reviewer again.
- A bot review that says "LGTM" can have the state COMMENTED. Count only the approvals of people.
- When a bot opened the PR for the user, the platform can accept the user's approval alone. Ask for a second person.

CI
- A check that fails on files that the PR does not touch often means that the branch base is old. Update the branch. A re-run does not help.
- Failed checks of old runs stay in the list. Read only the latest run of each check.
- Find out if a red check blocks the merge or only informs.

Tickets and release
- A workflow can refuse a direct move between two columns. Look at the available transitions, and go through the columns between them.
- A merge does not always move the ticket. Ask for the target column when the ticket has no assignee or is in an early column.
- A board filter can hide tickets, for example the ones with no assignee. Use a query when a ticket seems to be missing.
- For a "job failed" ticket, check the logs first: an automatic retry can have finished the job later.

## Improve this skill

After each run, propose the new caveats, the corrections and the lines to remove. Save them after the user approves.
