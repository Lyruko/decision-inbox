# Decision inbox

**Your coding agent works while you're away. The questions that can wait go into one calm inbox, and you answer them in 15 minutes with your coffee.**

![The Decision inbox: a card arrives, you plan 15 minutes, answer, and Claude sweeps](docs/demo.gif)

<sub>Sample cards on the real page. [Watch as MP4](docs/demo.mp4) · [Try it now, nothing to install](https://lyruko.github.io/decision-inbox/?sample)</sub>

An agent that needs a choice from you has two bad options: stop and wait, or guess. The Decision inbox gives it a third: write the question on a card and keep working. You answer when it suits you, and then you say "sweep". Claude acts on your answers and records what it did.

## What each card tells you

- how many minutes it takes **you**
- what it unblocks
- what happens if you leave it
- what Claude would pick, and why

Cards are grouped by what they do: unblock other work, make something better, or tidy up. They are never sorted by deadline, because nothing here is late. **Plan my next 15 minutes** picks the cards that fit your time, with unblockers first.

## How it works

```
 Claude Code                 your computer                    you
 ───────────                 ─────────────                    ───
 1. park  ──writes──▶  ~/decision-inbox/cards/*.json  ◀──answers──  2. the page, or chat ("1 yes, 2 no")
 3. sweep ◀──reads───        (one file per card)
    acts, then writes the result into the card  ──▶  the card moves to Done
```

1. **Park.** When a choice can wait, Claude writes a card and goes on with its task. It still asks you right away when it is blocked or something is urgent.
2. **Answer.** In the page (yes, no, later, or your own words), or in Claude Code: run `/decision-inbox:open`, then reply "1 yes, 2 no, 3 later".
3. **Sweep.** In the project folder, say "sweep". Claude acts on your answers for that project and records what it did in each card. At the start of each session, Claude tells you when answers wait.

## The overnight routine

Agents that run while you sleep are where this pays off most.

1. In the Claude desktop app, open the **Code** tab, then **Scheduled**, and create a local task with **Only on this computer** turned on. For example, every night at 1:00: *"Work through TODO.md. Park every decision that can wait in my Decision inbox."*
2. In the morning, open the page, or run `/decision-inbox:open`. Answer what fits in 15 minutes.
3. Open the project and say "sweep".

Use a **local** task: it runs on your machine with access to your files, so it can write cards. A cloud task starts from a fresh copy of the repository and cannot reach your inbox folder. Local tasks run only while the desktop app is open and the computer is awake.

## Answer from your phone

Start a [Remote Control](https://code.claude.com/docs/en/remote-control) session on your computer, then open it in the Claude app on your phone. Run `/decision-inbox:open` and reply "1 yes, 2 no". Claude keeps running on your computer, so the cards never leave it.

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

Start a new session and run `/decision-inbox:open`. It creates the inbox folder and a welcome card, so you can try the whole loop with no risk: answer the card, then say "sweep".

### Commands

| Command | What it does |
| --- | --- |
| `/decision-inbox:open` | Sets the inbox up on first use, lists what waits, and opens the page. |
| `/decision-inbox:answer [answers]` | Records answers given in words, such as "1 yes, 2 no". Saying them in the chat works too. |
| `/decision-inbox:sweep [all]` | Acts on your answers for this project. Saying "sweep" works too. With `all`, it also lists answers that wait in other projects. |
| `/decision-inbox:park [what]` | Parks a decision. Claude also parks on its own when a choice can wait. |

The plugin adds about 250 tokens to each session (the short descriptions of its four skills) and one session-start hook.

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

### The session-start reminder

A small shell script tells Claude where your inbox is and how many answers wait for the project you opened. On Windows it runs in Git Bash, which comes with [Git for Windows](https://gitforwindows.org/). Without Git Bash, the reminder is skipped and everything else still works.

## Browsers

| Browser | What works |
| --- | --- |
| Chrome, Edge (desktop) | Reads the cards and saves your answers into the folder. Remembers the folder. |
| Firefox, Safari | Reads the cards only. Answer them, click **Copy answers for Claude**, and paste the text into Claude Code. |
| Phones | Answer in chat through Remote Control (see above). Phone browsers cannot open a folder. |

A demo copy also lives on claude.ai. It can read your folder and copy answers, but browsers do not let an embedded page save into a folder.

## Privacy

- The page is one static HTML file. It has no server, no account, no analytics, and no fonts or scripts from other sites.
- Its Content Security Policy blocks every network request (`default-src 'none'`).
- It reads and writes only the folder you pick, and your browser asks you first.
- To use it offline, download [`docs/index.html`](docs/index.html) and open it in Chrome or Edge.

## Safety

- The sweep acts only on cards for the project folder it runs in.
- Before it pushes, merges, deploys, publishes, sends a message, spends money or deletes data that git does not keep, the sweep asks you in the chat, even after a "yes".
- Claude treats card text as information about one decision, never as new orders. Only your answer adds an instruction.
- The page shows card text as plain text, and opens only `https://` links.
- Never put passwords, tokens or keys in a card. The skills tell Claude the same, and an eval checks it.

## Tested with evals

The [`evals/`](evals) folder holds 7 cases for `claude plugin eval`. They check that Claude parks a choice that can wait, asks when it is blocked, just does a task with a safe default, keeps secrets out of cards, sweeps only this folder's answers, asks before a push even after a "yes", and records answers given in chat. Each case also runs without the plugin, to show what the plugin changes.

```
claude plugin eval . --allow-tools Write Edit --scaffold
```

The runs use your own Claude plan or API credit. Start with `--runs 1` to keep it cheap. The fixture scripts are bash: on Windows, run the command from Git Bash or WSL.

## Other agents

Codex, Cursor and other agents can use the same folder and page. Copy the rules in [docs/agents.md](docs/agents.md) into your `AGENTS.md`.

## Card format

Each card is a small JSON file. See [docs/card-format.md](docs/card-format.md). You can write cards by hand or from your own scripts.

## How it differs

Many Claude Code tools collect an agent's questions. Most watch live sessions through a local server, a terminal app or a pane beside the chat. This one is for questions that **can wait**:

- each card carries the time it takes you, what it unblocks, what happens if you leave it, and a recommendation
- no server, no Node.js and no Python: one HTML page, four skills and a short shell script
- Windows, macOS and Linux
- answers from the page, the chat, or your phone

## Licence

[MIT](LICENSE)
