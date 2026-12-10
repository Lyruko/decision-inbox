---
name: park
description: Park a decision in the user's Decision inbox instead of stopping to ask. Use when you need the user's choice but it can wait while you keep working, when you find an improvement or clean-up outside the current task, or when the user says "park this" or "add it to my inbox".
argument-hint: "[what to park]"
---

# Park a decision

The user keeps a Decision inbox: a folder with one JSON file per decision. They answer the cards in a web page when they have time. Later, the sweep (`/decision-inbox:sweep`) acts on their answers.

If the user gave text with this command, park that: $ARGUMENTS

## 1. Decide: ask now, park, or neither

Ask now, in the chat, when:

- you cannot go on with the current task without the answer, or
- the issue is urgent: a security hole, data loss, a broken main branch, money, or anything a person must know today.

Park when:

- the choice can wait, and you can go on with other work, or
- you found an improvement or a clean-up outside the task the user gave you.

Do neither when a safe default exists that the user would clearly accept and that is easy to undo. Do it, and say so in one line.

Never put passwords, tokens, keys or personal data in a card.

## 2. Find the inbox folder

1. If the environment variable `DECISION_INBOX_DIR` is set, use that path.
2. If it is not set, use `decision-inbox` in the user's home folder (`~/decision-inbox`; on Windows `%USERPROFILE%\decision-inbox`).

The cards go in its `cards` subfolder. Create both folders if they do not exist.

## 3. Check for a duplicate

Read the cards of this project that are not `done`. If one asks the same thing, update that card. Do not add a second one.

## 4. Write the card

The full format is in `${CLAUDE_PLUGIN_ROOT}/docs/card-format.md`. Read it the first time you park in a session.

- **File:** `cards/YYYYMMDD-HHMM-<project>-<short-slug>.json`, lowercase, only `a-z`, `0-9` and `-`. The `id` is the file name without `.json`.
- **title:** the decision as a short question, 80 characters at most.
- **question:** what the user needs to know to decide. Use 1 to 3 short sentences and plain words.
- **pick:** your recommendation, as one concrete action that the sweep can carry out.
- **why:** one sentence.
- **minutes:** the user's own time to read, decide and do any manual step. It is not your work time. Use 2, 5, 15, 30 or 60.
- **impact:** `unblocks` when other work waits on it, `tidy` for housekeeping, else `better`.
- **unblocks:** what waits on this. Leave it empty when nothing waits.
- **ifLeft:** what happens if the user never answers. Be concrete.
- **where:** a path in the project, with a line number, or an `https://` link.
- **project:** the project folder's name. **folder:** the project's absolute folder path (the repository root).
- **added:** the current time in ISO 8601. **status:** `"open"`. **schema:** `1`.

Write valid JSON in UTF-8 with your file tool.

## 5. Go on working

Tell the user in one line: `Parked: <title> (<minutes> min)`. Then go on with the task. Do not wait for an answer.
