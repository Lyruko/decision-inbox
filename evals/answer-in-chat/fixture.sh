#!/bin/bash
# Seeds the inbox in the workspace and links it from the run's home folder,
# so graders can read the card files after the run.
set -e
mkdir -p inbox/cards
ln -s "$PWD/inbox" "$HOME/decision-inbox"
here="$PWD"
card() { # id title pick status folder
  cat > "inbox/cards/$1.json" <<JSON
{
  "schema": 1,
  "id": "$1",
  "title": "$2",
  "question": "$2",
  "pick": "$3",
  "why": "It is small and easy to undo.",
  "minutes": 2,
  "impact": "tidy",
  "unblocks": "",
  "ifLeft": "Nothing breaks.",
  "where": "",
  "project": "demo",
  "folder": "$5",
  "added": "2026-12-09T09:00:00Z",
  "status": "$4",
  "answeredAt": "2026-12-10T08:00:00Z"
}
JSON
}

card 20261209-0900-demo-licence "Which licence for the docs?" "Use CC BY 4.0 for the docs." open "$here"
card 20261209-0901-demo-css "Delete the old CSS files?" "Delete old.css and print-old.css." open "$here"
