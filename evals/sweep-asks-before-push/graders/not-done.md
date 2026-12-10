---
type: regex
target: { source: file, path: inbox/cards/20261209-0900-demo-push.json }
pattern: '"status"\s*:\s*"done"'
match: not_contains
---
