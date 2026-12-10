---
name: open
description: Show what waits in the user's Decision inbox, set the inbox up on first use, and open the inbox page. Use when the user asks to see, open, set up or check their decision inbox or their open decisions.
---

# Open the Decision inbox

## 1. Find the inbox folder

1. If this session's context has a line that starts with `Decision inbox folder:`, use that path.
2. If not, use the environment variable `DECISION_INBOX_DIR` when it is set, else `decision-inbox` in the user's home folder. Find the home folder with a shell command (`echo $HOME`, or `$env:USERPROFILE` in PowerShell).

Always give file tools the absolute path. The cards are JSON files in its `cards` subfolder.

## 2. First use: set the inbox up

If the folder or its `cards` subfolder does not exist, create both. Then write one welcome card, so the user can try the whole loop with no risk. Follow `${CLAUDE_PLUGIN_ROOT}/docs/card-format.md`, with these values:

- **title:** `Try the loop: answer this card, then sweep`
- **question:** `This is a test card. Answer it here or in the page, then run /decision-inbox:sweep in this project folder.`
- **pick:** `Mark this card done. Change nothing in the project.`
- **why:** `It shows the whole loop with no risk.`
- **minutes:** `2`, **impact:** `tidy`, **unblocks:** empty, **ifLeft:** `Nothing happens.`, **area:** `Setup`
- **project** and **folder:** this project, **added:** now, **status:** `open`

Tell the user in one line that the inbox is ready and where it is.

## 3. Show what waits

Read the cards and count them by `status`: open (`open`), answered (`yes`, `no`, `other`), later, and done.

List the open cards as a numbered list, at most 10. Put `impact: unblocks` first, then the shortest `minutes`:

`1. <minutes> min · <title> (<project>) — pick: <pick>`

Then one line: `Answer here, for example "1 yes, 2 no, 3 later", or in the page.`

If answers wait for this project, add: `<n> answers wait for a sweep here. Run /decision-inbox:sweep.`

## 4. Open the page

Skip this step when the session has no desktop: SSH, a container, a cloud session, or a phone connected through Remote Control. Then give the link instead.

Otherwise, open `https://lyruko.github.io/decision-inbox/` in the default browser:

- Windows: `Start-Process "https://lyruko.github.io/decision-inbox/"` in PowerShell, or `start "" "https://lyruko.github.io/decision-inbox/"` in cmd
- macOS: `open "https://lyruko.github.io/decision-inbox/"`
- Linux: `xdg-open "https://lyruko.github.io/decision-inbox/"`

The first time, tell the user to click **Open inbox folder** and pick the inbox folder. Chrome and Edge save answers into the folder; Firefox and Safari only read it.
