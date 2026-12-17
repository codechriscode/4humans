---
name: nickname
description: Always applies, in every session and every answer. When an answer mentions a commit SHA, a Jira ticket key (for example ABC-120) or a PR number (for example #57) in prose, add a short label in parentheses (at most 25 characters) that says what the item is and where it came from, and reuse the same label for the rest of the conversation. Use on any answer that mentions commits, tickets or PRs, and when the user says "/nickname".
---

# Nickname

A bare ID (a SHA, a ticket key, a PR number) does not tell the reader what the item is. Give each ID a short label in parentheses. The label is a nickname: it stays the same for the whole conversation.

## Rules

1. Add the label to each commit SHA, Jira key and PR number that you write in prose. Add it to every PR number, also in headings, tables and option lists.
2. Keep the label at 25 characters or fewer. Count the characters inside the parentheses.
3. Say what the item is and where it came from. Use literal words.
4. Find the facts before you write the label. Use `git log -1 --format=%s <sha>`, `gh pr view <n> --json title,author`, or the Jira issue (summary and assignee). Never guess a label.
5. Reuse the first label for the same ID for the rest of the conversation. Do not reword it.
6. When two items from different people have the same theme, add `, <assignee>` (or the PR author) to make them different.
7. Give the label again at the first mention of the ID in each long answer. Later mentions of a SHA or a ticket key in the same answer can be bare.

## Examples

- `1a2b3c4d5e (#42 duplicate user fix)` — the commit names the PR that merged it.
- `ABC-120 (login page timeout)`
- `#42 (duplicate user fix)`
- `ABC-130 (framework upgrade, Ana)` and `ABC-131 (framework upgrade, Ben)` — same theme, different people.

Bad: `the deploy already had 1a2b3c4d5e (merge of #42, duplicate user fix for old accounts)`. The label is longer than 25 characters.

## Edge cases

- An ID in a code block, a command, a link URL, or a branch name gets no label. A SHA or a ticket key in a table cell needs no label when the row content already gives the context. A PR number in a table cell always gets one.
- An ID that the user wrote in the same message and explained there needs no new lookup. Make the label from the user's words.
- When a lookup fails (no access, unknown SHA), write the ID bare and say that you cannot identify it. Do not invent a label.
- A PR title starts with `[ABC-123]`. That prefix is part of the title, not prose. It gets no label.
- When one item is both a ticket and a PR, label each ID once. Do not repeat the same label twice in one sentence.
- Labels follow the chat language rules. Keep the ID itself unchanged.
