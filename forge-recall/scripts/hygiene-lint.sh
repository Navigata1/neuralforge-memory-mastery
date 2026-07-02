#!/bin/bash
# hygiene-lint.sh — mechanical half of the hygiene-linter sub-skill.
# Finds contradiction CANDIDATES (same subject, multiple active units) and
# stale units (expired valid_until, uncompiled 30d+ captures). The LLM pass
# (skills/hygiene-linter.md) judges candidates; this script only surfaces them.
# Usage: ./hygiene-lint.sh [workspace_root]

WORKSPACE="${1:-.}"
REPORT_DIR="$WORKSPACE/.forge/recall"
mkdir -p "$REPORT_DIR"
OUT="$REPORT_DIR/hygiene-candidates.md"
TODAY=$(date +%s)

echo "# Hygiene Candidates — $(date -Iseconds)" > "$OUT"
echo "" >> "$OUT"

# ── PASS 1: contradiction candidates — subjects with >1 ACTIVE unit ──
echo "## Contradiction candidates (same subject, multiple active units)" >> "$OUT"
CANDIDATES=0
# collect "subject<TAB>file" for active units carrying a subject field
grep -rl "^subject:" "$WORKSPACE/memory" --include="*.md" 2>/dev/null | while read -r f; do
  grep -q "^status: *superseded\|^status: *tombstoned" "$f" && continue
  SUBJ=$(grep -m1 "^subject:" "$f" | sed 's/^subject:[[:space:]]*//' | tr -d '"')
  [ -n "$SUBJ" ] && echo -e "${SUBJ}\t${f}"
done | sort > "$REPORT_DIR/.subjects.tmp"

if [ -s "$REPORT_DIR/.subjects.tmp" ]; then
  cut -f1 "$REPORT_DIR/.subjects.tmp" | uniq -d | while read -r SUBJ; do
    echo "" >> "$OUT"
    echo "### subject: $SUBJ" >> "$OUT"
    grep -F "$SUBJ" "$REPORT_DIR/.subjects.tmp" | cut -f2 | while read -r f; do
      # skip pairs already resolved by a superseded_by link
      SUP=$(grep -m1 "^superseded_by:" "$f" | sed 's/^superseded_by:[[:space:]]*//')
      [ -n "$SUP" ] && [ "$SUP" != "null" ] && continue
      echo "- $f" >> "$OUT"
    done
  done
fi
CANDIDATES=$(grep -c "^### subject:" "$OUT" 2>/dev/null | head -1); CANDIDATES=${CANDIDATES:-0}
rm -f "$REPORT_DIR/.subjects.tmp"

# ── PASS 2: staleness — expired valid_until ──
echo "" >> "$OUT"
echo "## Expired units (valid_until in the past)" >> "$OUT"
EXPIRED=0
grep -rl "^valid_until:" "$WORKSPACE/memory" --include="*.md" 2>/dev/null | while read -r f; do
  VU=$(grep -m1 "^valid_until:" "$f" | sed 's/^valid_until:[[:space:]]*//' | tr -d '"')
  [ "$VU" = "durable" ] && continue
  VU_S=$(date -d "$VU" +%s 2>/dev/null || echo "")
  if [ -n "$VU_S" ] && [ "$VU_S" -lt "$TODAY" ]; then
    echo "- $f (expired $VU)" >> "$OUT"
  fi
done
EXPIRED=$(grep -c "(expired " "$OUT" 2>/dev/null; true)

# ── PASS 3: staleness — uncompiled captures 30d+ ──
echo "" >> "$OUT"
echo "## Uncompiled captures (30d+, never referenced by wiki)" >> "$OUT"
UNCOMPILED=0
find "$WORKSPACE/memory/logs" -name "*.md" -mtime +30 2>/dev/null | while read -r f; do
  BASE=$(basename "$f" .md)
  grep -rq "$BASE" "$WORKSPACE/memory/wiki" 2>/dev/null || echo "- $f" >> "$OUT"
done
UNCOMPILED=$(sed -n '/## Uncompiled/,$p' "$OUT" | grep -c "^- " 2>/dev/null; true)

# ── summary ──
echo "" >> "$OUT"
echo "## Summary" >> "$OUT"
echo "- Contradiction candidate subjects: $CANDIDATES (LLM pass required — skills/hygiene-linter.md)" >> "$OUT"
echo "- Expired units: $EXPIRED" >> "$OUT"
echo "- Uncompiled 30d+ captures: $UNCOMPILED" >> "$OUT"
echo "" >> "$OUT"
echo "NEXT: run skills/hygiene-linter.md over these candidates → hygiene-report.md" >> "$OUT"
echo "RULE: localized remediation only — patch units, never reorganize the store (18x rule)." >> "$OUT"

cat "$OUT"
