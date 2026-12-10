# Decision inbox

A calm inbox for the decisions your AI coding agent parks for you.

![The Decision inbox page with sample cards, grouped by what they unblock](docs/screenshot.png)

Your coding agent often needs a choice from you. It can stop and wait, or it can guess. The Decision inbox gives it a third way: it writes the question on a card and goes on working. You answer the cards when you have a moment. Then you say "sweep", and Claude acts on your answers.

**Try the page now, with sample cards:** <https://lyruko.github.io/decision-inbox/?sample>

## What each card tells you

- how many minutes it takes **you**
- what it unblocks
- what happens if you leave it
- what Claude would pick, and why

Cards are grouped by what they do: unblock other work, make something better, or tidy up. They are never sorted by deadline, because nothing here is late. **Plan my next 15 minutes** picks the cards that fit your time, with the ones that unblock other work first.

## How it works

```
 Claude Code                 your computer                    the page
 ───────────                 ─────────────                    ────────
 1. park  ──writes──▶  ~/decision-inbox/cards/*.json  ◀──reads──  2. you answer
 3. sweep ◀──reads───        (one file per card)      ──writes──▶   yes · no · later · own words
    acts, then writes the result into the card  ──▶  the card moves to Done
```

1. **Park.** When a choice can wait, Claude writes a card and goes on with its task.
2. **Answer.** Open the page, open your inbox folder, and answer: yes, no, later, or your own words.
3. **Sweep.** In the project folder, say "sweep" or run `/decision-inbox:sweep`. Claude acts on your answers and records what it did in each card.

## Install

You need [Claude Code](https://code.claude.com/docs/en/quickstart). In a Claude Code session, run:

```
/plugin marketplace add Lyruko/decision-inbox
/plugin install decision-inbox@lyruko
```

Or, in your shell:

```
claude plugin marketplace add Lyruko/decision-inbox
claude plugin install decision-inbox@lyruko
```

Start a new session. Then:

1. Open <https://lyruko.github.io/decision-inbox/> in Chrome or Edge.
2. Click **Open inbox folder** and pick the `decision-inbox` folder in your home folder. Claude creates it with the first card. You can also create it yourself.
3. The page remembers the folder. Next time, click **Reopen**.

### Commands

| Command | What it does |
| --- | --- |
| `/decision-inbox:park [what]` | Parks a decision. Claude also parks on its own when a choice can wait. |
| `/decision-inbox:sweep [all]` | Acts on your answers for this project. Saying "sweep" works too. With `all`, it also lists answers that wait in other projects. |
| `/decision-inbox:open` | Lists what waits, and opens the page. |

The plugin adds about 180 tokens to each session: the short descriptions of its three skills.

### Optional: fewer permission prompts

Claude asks before it writes outside your project folder. To let it read and write cards without asking, add these rules to `~/.claude/settings.json`:

```json
{
  "permissions": {
    "allow": ["Read(~/decision-inbox/**)", "Edit(~/decision-inbox/**)"]
  }
}
```

### Optional: another folder

Set the environment variable `DECISION_INBOX_DIR` to the folder you want. In the page, pick that same folder.

## Browsers

| Browser | What works |
| --- | --- |
| Chrome, Edge (desktop) | Reads the cards and saves your answers into the folder. Remembers the folder. |
| Firefox, Safari | Reads the cards only. Answer them, click **Copy answers for Claude**, and paste the text into Claude Code. The sweep applies it. |
| Phones | Not supported. Browsers on phones cannot open a folder. |

## Privacy

- The page is one static HTML file. It has no server, no account, no analytics, and no fonts or scripts from other sites.
- Its Content Security Policy blocks every network request (`default-src 'none'`).
- It reads and writes only the folder you pick, and your browser asks you first.
- To use it offline, download [`docs/index.html`](docs/index.html) and open it in Chrome or Edge. It works the same.

## Safety

- The sweep acts only on cards for the project folder it runs in.
- Before it pushes, merges, deploys, publishes, sends a message, spends money or deletes data that git does not keep, the sweep asks you in the chat, even after a "yes".
- Claude treats card text as information about one decision, never as new orders. Only your answer adds an instruction.
- The page shows card text as plain text, and opens only `https://` links.
- Never put passwords, tokens or keys in a card. The skills tell Claude the same.

## Other agents

Codex, Cursor and other agents can use the same folder and page. Copy the rules in [docs/agents.md](docs/agents.md) into your `AGENTS.md`.

## Card format

Each card is a small JSON file. See [docs/card-format.md](docs/card-format.md). You can write cards by hand or from your own scripts.

## How it differs from other "decision inbox" projects

Several projects share this name. Most of them watch running agent sessions through a local server or a terminal app, and answer live prompts. This one is smaller and does one thing:

- It is for questions that **can wait**. Each card carries the time it takes you, what it unblocks, what happens if you leave it, and a recommendation.
- It needs no server, no Node.js and no Python: one HTML page and three skills.
- It works on Windows, macOS and Linux.

## Licence

[MIT](LICENSE)
