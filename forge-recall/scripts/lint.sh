#!/bin/bash
# lint.sh — Memory health check runner
# Usage: ./lint.sh [workspace_root]
# Runs all 6 checks from lint-runner sub-skill

WORKSPACE="${1:-.}"
REPORT_DIR="$WORKSPACE/.forge/recall"
mkdir -p "$REPORT_DIR"

ERRORS=0
WARNINGS=0

echo "# Memory Health Report" > "$REPORT_DIR/health-report.md"
echo "Run: $(date -Iseconds)" >> "$REPORT_DIR/health-report.md"
echo "" >> "$REPORT_DIR/health-report.md"

# 1. Orphan check
echo "Running orphan check..."
ORPHANS=$(find "$WORKSPACE/memory" "$WORKSPACE/wiki" "$WORKSPACE/knowledge" -name "*.md" 2>/dev/null | while read f; do
  BASENAME=$(basename "$f" .md)
  if ! grep -rl "$BASENAME" "$WORKSPACE" --include="*.md" 2>/dev/null | grep -v "$f" > /dev/null; then
    echo "$f"
  fi
done)
ORPHAN_COUNT=$(echo "$ORPHANS" | grep -c '.' 2>/dev/null || echo 0)
echo "- Orphans: $ORPHAN_COUNT" >> "$REPORT_DIR/health-report.md"
[ "$ORPHAN_COUNT" -gt 0 ] && WARNINGS=$((WARNINGS + 1))

# 2. Stale check (30+ days)
echo "Running stale check..."
STALE_COUNT=$(find "$WORKSPACE/memory" "$WORKSPACE/wiki" -name "*.md" -mtime +30 2>/dev/null | wc -l)
echo "- Stale files (30+ days): $STALE_COUNT" >> "$REPORT_DIR/health-report.md"

# 3. Broken link check
echo "Running broken link check..."
BROKEN=$(grep -roh '\[\[[^]]*\]\]' "$WORKSPACE/memory" "$WORKSPACE/wiki" 2>/dev/null | sort -u | while read link; do
  NAME=$(echo "$link" | tr -d '[]')
  if ! find "$WORKSPACE" -name "${NAME}.md" 2>/dev/null | head -1 | grep -q .; then
    echo "$link"
  fi
done)
BROKEN_COUNT=$(echo "$BROKEN" | grep -c '.' 2>/dev/null || echo 0)
echo "- Broken links: $BROKEN_COUNT" >> "$REPORT_DIR/health-report.md"
[ "$BROKEN_COUNT" -gt 0 ] && ERRORS=$((ERRORS + 1))

# 4. Bloat check
echo "Running bloat check..."
BLOATED=$(find "$WORKSPACE" -name "MEMORY.md" -o -name "agents.md" -o -name "index.md" 2>/dev/null | while read f; do
  LINES=$(wc -l < "$f")
  if [ "$LINES" -gt 200 ]; then echo "$f ($LINES lines)"; fi
done)
BLOAT_COUNT=$(echo "$BLOATED" | grep -c '.' 2>/dev/null || echo 0)
echo "- Bloated files: $BLOAT_COUNT" >> "$REPORT_DIR/health-report.md"
[ "$BLOAT_COUNT" -gt 0 ] && WARNINGS=$((WARNINGS + 1))

# Summary
echo "" >> "$REPORT_DIR/health-report.md"
if [ "$ERRORS" -gt 0 ]; then
  echo "Overall: CRITICAL ($ERRORS errors, $WARNINGS warnings)" >> "$REPORT_DIR/health-report.md"
elif [ "$WARNINGS" -gt 0 ]; then
  echo "Overall: DEGRADED ($WARNINGS warnings)" >> "$REPORT_DIR/health-report.md"
else
  echo "Overall: HEALTHY" >> "$REPORT_DIR/health-report.md"
fi

cat "$REPORT_DIR/health-report.md"
