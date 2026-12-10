---
name: answer
description: Record the user's answers to Decision inbox cards given in the chat, such as "1 yes, 2 no, 3 later" or "yes to the licence card". Use when the user answers inbox cards in words, including from their phone through Remote Control.
argument-hint: "[answers]"
---

# Answer Decision inbox cards in the chat

The user answers cards in words instead of in the page. This works anywhere Claude Code runs, including the Claude app on a phone connected to this computer through Remote Control.

Answers given with this command: $ARGUMENTS

## 1. Find the inbox folder

1. If this session's context has a line that starts with `Decision inbox folder:`, use that path.
2. If not, use the environment variable `DECISION_INBOX_DIR` when it is set, else `decision-inbox` in the user's home folder. Find the home folder with a shell command (`echo $HOME`, or `$env:USERPROFILE` in PowerShell).

The cards are JSON files in its `cards` subfolder. Always give file tools the absolute path.

## 2. Match each answer to one card

- Numbers refer to the last numbered list of open cards you showed in this conversation (from `/decision-inbox:open`). If you showed no list, show it first and ask the user to answer by number.
- Words such as "the licence card" match a card's `title`. If two cards could match, ask which one. Never guess.
- Only `open` and `later` cards take an answer. If a card is already answered or done, say so and leave it.

## 3. Turn the words into a status

| The user says | status | answer |
| --- | --- | --- |
| yes, ok, do it, go | `yes` | any condition they add, such as "only on Fridays" |
| no, skip, don't | `no` | their reason, if they give one |
| later, not now, park it | `later` | their note, if any |
| anything else, such as "use Postgres instead" | `other` | their words, as written |

If the meaning is not clear, ask. Do not pick a status for them.

## 4. Write the answers

For each card, read the file, set `status`, `answer` (leave it out when empty) and `answeredAt` (the current time in ISO 8601), and write the whole JSON back. Keep every other field.

Do not act on the answers here. Acting is the sweep's job.

## 5. Confirm

List each card with its new status in one line each. If any card belongs to this project folder, end with: `Run /decision-inbox:sweep to act on them now.`
