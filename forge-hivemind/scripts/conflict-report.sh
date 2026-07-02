#!/bin/bash
# conflict-report.sh — Generate a human-readable conflict report
# Usage: ./conflict-report.sh [workspace_root]

WORKSPACE="${1:-.}"
HIVEMIND_DIR="$WORKSPACE/.hivemind"
REPORT="$HIVEMIND_DIR/conflict-summary.md"

if [ ! -d "$HIVEMIND_DIR" ]; then
  echo "No hivemind found"
  exit 1
fi

ACTIVE=$(find "$HIVEMIND_DIR/conflicts/active" -name "*.md" 2>/dev/null | wc -l)
RESOLVED=$(find "$HIVEMIND_DIR/conflicts/resolved" -name "*.md" 2>/dev/null | wc -l)
TOTAL=$((ACTIVE + RESOLVED))

cat > "$REPORT" << EOF
# Hivemind Conflict Report
- Generated: $(date -Iseconds)
- Total Conflicts: $TOTAL
- Active (unresolved): $ACTIVE
- Resolved: $RESOLVED
- Resolution Rate: $([ "$TOTAL" -gt 0 ] && echo "$((RESOLVED * 100 / TOTAL))%" || echo "N/A")

## Active Conflicts (Require Attention)
EOF

if [ "$ACTIVE" -gt 0 ]; then
  for conflict in "$HIVEMIND_DIR/conflicts/active"/*.md; do
    echo "### $(basename "$conflict" .md)" >> "$REPORT"
    head -10 "$conflict" >> "$REPORT"
    echo "" >> "$REPORT"
  done
else
  echo "No active conflicts. ✅" >> "$REPORT"
fi

echo "" >> "$REPORT"
echo "## Recent Resolutions (last 5)" >> "$REPORT"

if [ "$RESOLVED" -gt 0 ]; then
  ls -t "$HIVEMIND_DIR/conflicts/resolved/"*.md 2>/dev/null | head -5 | while read f; do
    echo "### $(basename "$f" .md)" >> "$REPORT"
    grep -A2 "Resolution" "$f" 2>/dev/null >> "$REPORT"
    echo "" >> "$REPORT"
  done
else
  echo "No resolved conflicts yet." >> "$REPORT"
fi

cat "$REPORT"
echo ""
echo "Full report: $REPORT"
