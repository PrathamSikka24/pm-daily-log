#!/bin/bash
# log.sh — run this every evening: bash log.sh
# Creates today's log file and commits it

DATE=$(date +%Y-%m-%d)
LOGFILE="logs/$DATE.md"

if [ -f "$LOGFILE" ]; then
  echo "Log for $DATE already exists. Opening it..."
else
  cp logs/template.md "$LOGFILE"
  sed -i "s/YYYY-MM-DD/$DATE/" "$LOGFILE"
  echo "Created $LOGFILE"
fi

# Open in default editor (nano, vim, or code)
if command -v code &> /dev/null; then
  code "$LOGFILE"
elif command -v nano &> /dev/null; then
  nano "$LOGFILE"
else
  echo "Edit $LOGFILE manually, then run: git add logs/$DATE.md && git commit -m 'Log: $DATE' && git push"
  exit 0
fi

# After editing, commit
echo ""
echo "Committing log for $DATE..."
git add "logs/$DATE.md"
git commit -m "Log: $DATE"
git push

echo ""
echo "Done. Green square earned."
