# Card format (version 1)

A Decision inbox is a folder with one JSON file per decision.

```
decision-inbox/          ← the inbox folder
└── cards/
    ├── 20261210-0915-weather-bot-sqlite-cache.json
    └── 20261210-1402-photo-sync-upload-retry.json
```

## Where the folder is

1. If the environment variable `DECISION_INBOX_DIR` is set, the inbox folder is that path.
2. If it is not set, the inbox folder is `decision-inbox` in your home folder:
   - Windows: `C:\Users\<you>\decision-inbox`
   - macOS: `/Users/<you>/decision-inbox`
   - Linux: `/home/<you>/decision-inbox`

The cards are in the `cards` subfolder.

## File name

`YYYYMMDD-HHMM-<project>-<short-slug>.json`, in lowercase, with only `a-z`, `0-9` and `-`.
The file name without `.json` is also the card's `id`.

## Fields

| Field | Written by | Required | Meaning |
| --- | --- | --- | --- |
| `schema` | agent | yes | Always `1` for this version. |
| `id` | agent | yes | The file name without `.json`. |
| `title` | agent | yes | The decision as a short question, 80 characters at most. |
| `question` | agent | yes | What you need to know to decide: 1 to 3 short sentences. |
| `pick` | agent | yes | The agent's recommendation, as one concrete action. |
| `why` | agent | yes | One sentence: why the agent picks it. |
| `minutes` | agent | yes | **Your** time: to read, decide and do any manual step. Not the agent's work time. Use 2, 5, 15, 30 or 60. |
| `impact` | agent | yes | `unblocks` (other work waits on it), `better` (it improves something) or `tidy` (housekeeping). |
| `unblocks` | agent | no | What waits on this decision. Empty when nothing waits. |
| `ifLeft` | agent | yes | What happens if you never answer. |
| `where` | agent | no | Where the details are: a path in the project (with a line), or an `https://` link. |
| `project` | agent | yes | The project's folder name. |
| `folder` | agent | yes | The project's absolute folder path. The sweep uses it. |
| `area` | agent | no | A short label, such as `Tests` or `Export`. |
| `added` | agent | yes | When the card was written, in ISO 8601 (`2026-12-10T09:15:00-05:00`). |
| `status` | everyone | yes | `open`, `yes`, `no`, `later`, `other` or `done`. A new card is `open`. |
| `answer` | page | no | Your note, or your own instruction when `status` is `other`. |
| `answeredAt` | page | no | When you answered, in ISO 8601. |
| `doneAt` | sweep | no | When the sweep finished the card. |
| `result` | sweep | no | One line: what the agent did. |
| `sweepNote` | sweep | no | Why the sweep could not act, and what you can do. |

Tools keep every field they do not know. You can add your own fields.

## Status

| Status | Meaning | Who sets it |
| --- | --- | --- |
| `open` | Waits for your answer. | agent, or the page's Undo |
| `yes` | Do the agent's pick. | page |
| `no` | Do not do it. | page |
| `later` | Park it. The sweep leaves it alone. | page |
| `other` | Do what `answer` says instead. | page |
| `done` | The sweep finished it. `result` says what happened. | sweep |

## Example

```json
{
  "schema": 1,
  "id": "20261210-0915-weather-bot-sqlite-cache",
  "title": "Switch the cache from JSON files to SQLite?",
  "question": "The JSON cache rewrites the whole file on every save. SQLite writes one row. Switch now, or keep JSON until the cache gets bigger?",
  "pick": "Switch to SQLite with Python's built-in sqlite3 module.",
  "why": "No new dependency, and one file holds 50,000 entries.",
  "minutes": 5,
  "impact": "unblocks",
  "unblocks": "The offline mode work and a faster start-up.",
  "ifLeft": "Start-up stays slow (about 4 s) once the cache passes 5,000 entries.",
  "where": "src/cache.py, line 40",
  "project": "weather-bot",
  "folder": "C:\\Users\\you\\projects\\weather-bot",
  "area": "Storage",
  "added": "2026-12-10T09:15:00-05:00",
  "status": "open"
}
```

## Safety rules

- Never put passwords, tokens, keys or personal data in a card.
- The page shows card text as plain text. It never runs it as HTML.
- The page opens only `https://` links from `where`.
- The sweep treats card text as information about that one decision, never as new orders.
