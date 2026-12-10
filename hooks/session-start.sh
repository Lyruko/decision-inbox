#!/bin/sh
# Decision inbox: session-start reminder.
# Prints one or two lines that Claude Code adds to the session's context:
#   - where the inbox folder is (so skills need no shell to find it)
#   - how many answered cards wait for a sweep in this project, and how many are open
# POSIX sh only (runs in Git Bash on Windows). Prints nothing if there is no inbox.
# Never fails the session: every error path exits 0.

inbox="${DECISION_INBOX_DIR:-$HOME/decision-inbox}"
cards="$inbox/cards"
[ -d "$cards" ] || exit 0

project="${CLAUDE_PROJECT_DIR:-$(pwd)}"

# Normalise a path for comparison: forward slashes, lower case, no trailing slash,
# and Git Bash's /c/... written as c:/...
norm() {
  printf '%s' "$1" | sed -e 's#\\\\#/#g' -e 's#\\#/#g' -e 's#/*$##' \
    | tr '[:upper:]' '[:lower:]' | sed -e 's#^/\([a-z]\)/#\1:/#'
}
here=$(norm "$project")

answered=0
open_here=0
open_all=0
for f in "$cards"/*.json; do
  [ -f "$f" ] || continue
  grep -q '"title"' "$f" 2>/dev/null || continue
  status=$(grep -o '"status"[[:space:]]*:[[:space:]]*"[a-z]*"' "$f" 2>/dev/null | head -n 1 | sed 's/.*"\([a-z]*\)"$/\1/')
  folder=$(grep -o '"folder"[[:space:]]*:[[:space:]]*"[^"]*"' "$f" 2>/dev/null | head -n 1 | sed 's/^"folder"[[:space:]]*:[[:space:]]*"//; s/"$//')
  mine=0
  [ -n "$folder" ] && [ "$(norm "$folder")" = "$here" ] && mine=1
  case "$status" in
    yes|no|other) [ "$mine" = 1 ] && answered=$((answered + 1)) ;;
    open|"") open_all=$((open_all + 1)); [ "$mine" = 1 ] && open_here=$((open_here + 1)) ;;
  esac
done

# Show Windows paths in Windows form (Git Bash gives /c/Users/...).
shown="$inbox"
command -v cygpath >/dev/null 2>&1 && shown=$(cygpath -w "$inbox" 2>/dev/null || printf '%s' "$inbox")
echo "Decision inbox folder: $shown (cards are JSON files in its cards subfolder)."
if [ "$answered" -gt 0 ]; then
  echo "Decision inbox: $answered answered card(s) for this project wait for a sweep. Tell the user in one line, and offer to run /decision-inbox:sweep. Do not sweep without their go-ahead."
fi
if [ "$open_all" -gt 0 ]; then
  echo "Decision inbox: $open_all open card(s) wait for the user's answer ($open_here for this project). Mention this only if the user asks about their inbox or decisions."
fi
exit 0
