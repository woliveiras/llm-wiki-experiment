#!/bin/sh
# Kept as used. It lived in <RUNS>, next to the pilot20-<model>/ worktrees and the metrics files,
# so it does not run from this repository as is. The notes argument was written by the orchestrator.
# usage: commit.sh <opus|haiku> <n> <slug> <tokens> <seconds> <tooluses> [notes]
R=$(dirname "$0"); cd "$R/pilot20-$1/llm-wiki" || exit 1
git add -A
stat=$(git diff --cached --shortstat)
created=$(git diff --cached --name-status -- wiki | grep -c '^A')
updated=$(git diff --cached --name-status -- wiki | grep -c '^M')
git -c user.name="William Oliveira" commit -qm "pilot20 $1 ingest $2: $3
created $created, updated $updated (wiki/ only). $stat
metrics: $4 tokens, $5s, $6 tool uses
${7:-}"
printf '| %s | %s | %s | %s | %s | %s | %s | %s |\n' "$2" "$3" "$created" "$updated" "$4" "$5" "$6" "${7:-}" >> "../../pilot20-$1-metrics.md"
echo "$1 #$2 created=$created updated=$updated"
