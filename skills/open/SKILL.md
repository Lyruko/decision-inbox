---
name: open
description: Show what waits in the user's Decision inbox and open the inbox page in their browser. Use when the user asks to see, open or check their decision inbox or their open decisions.
---

# Open the Decision inbox

## 1. Find the inbox folder

1. If the environment variable `DECISION_INBOX_DIR` is set, use that path.
2. If it is not set, use `decision-inbox` in the user's home folder (`~/decision-inbox`; on Windows `%USERPROFILE%\decision-inbox`).

The cards are JSON files in its `cards` subfolder. If the folder does not exist or has no cards, say that the inbox is empty and where it will be. Then stop.

## 2. Show what waits

Read the cards and count them by `status`: open (`open`), answered (`yes`, `no`, `other`), later and done.

List the open cards, at most 10. Put `impact: unblocks` first, then the shortest `minutes`:

`- <minutes> min · <title> (<project>)`

If answers wait, add one line: `<n> answers wait for a sweep. Run /decision-inbox:sweep in the project folder.`

## 3. Open the page

Open `https://lyruko.github.io/decision-inbox/` in the default browser:

- Windows: `Start-Process "https://lyruko.github.io/decision-inbox/"` in PowerShell, or `start "" "https://lyruko.github.io/decision-inbox/"` in cmd
- macOS: `open "https://lyruko.github.io/decision-inbox/"`
- Linux: `xdg-open "https://lyruko.github.io/decision-inbox/"`

If the command fails, or the session has no desktop (SSH, a container, a cloud session), give the user the link instead.

Then tell the user, in two lines:

- The first time, click **Open inbox folder** and pick `<the inbox folder path>`.
- Chrome and Edge save answers into the folder. Firefox and Safari only read it: the user copies the answers into Claude.
